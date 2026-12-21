#!/usr/bin/env bash
# =============================================================================
# Project Pulse v2 — Kubernetes Community Governance (治理文本的修订序列 + org 名册的进出)
#
# 第九个 P0。前八个 P0 的数据对象：
#   oss-scanner / osv-origins = 测量行为
#   ai-policy-registry      = 制度文本本体（横向普查）
#   vouch-registry          = 规则被编译成 CI
#   bounty-ledger           = 价格
#   release-regime          = 产权释出形式
#   llvm-discourse          = 版本化文本的修改权
#   opensec-antar           = 发现能力的制度不对称
#   camara-fund-governance  = 出资类别的席位权重
# 本模块换的层是「**罚则写进文本之后，配套的救济通道有没有跟着长**」：
#   contributing.md 的 AI Guidance 在 2026-11-16 → 12-03 → 12-14 三期增量订正，
#   最后一期加了「repeated violations may result in loss of access to the
#   Kubernetes GitHub organizations」；
#   而同一项目的 community-membership.md 只对「不活跃」给了救济路径
#   （12 个月无贡献 → DevStats 计量 → 可开 issue 恢复）——
#   **两种被移出名册的方式，只有一种写了怎么回来**。
#
# 数据源（2026-12-22 04:30-05:10 CST 实测）:
#   - https://raw.githubusercontent.com/kubernetes/community/master/...   200，无 Cloudflare
#   - https://api.github.com/repos/kubernetes/community/...              200（未认证 60/h）
#   - https://api.github.com/repos/kubernetes/org/commits?path=config/kubernetes/org.yaml
#
# 陷阱（全部实测撞过，不要再试错）:
#   * merged_by 对治理合并不答题：PR #9296/#9262 的 merged_by 都是
#     kubernetes-prow[bot]；「谁批准」要读 reviews/comments（steering 身份 lgtm）。
#   * 「罚则文本出现」≠「执行记录出现」：kubernetes/org 的 membership issue 全是
#     REQUEST: New membership，grep 不到一条「因 AI 政策被移出」的记录。
#   * 两个『移除』通道不同（inactive 走 community-membership.md 有 re-instate，
#     违规走 github-moderation.md 无救济）—— 统计移出人数必须区分通道。
#   * org 名册真源是 kubernetes/org 的 config/*/org.yaml（peribolos 声明式），
#     不是 public_members API（那只是执行结果且分页）。
#   * raw 的 master 路径仍 200（默认分支早已是 main）—— 用 API 探默认分支。
#
# 可计数指标（本模块的产出就是这几个数）:
#   ai_guidance_revisions   = contributing.md 上 AI 条款的增量次数（当前 3 期：立节/扩范围/罚则）
#   roster_move_ratio       = 近 100 次 org.yaml 提交里 remove / add（2026-12-22 = 13/70）
#   text_owner_last_change  = contributing.md 的 OWNERS 最后一次改动日（2022-11-01）
#   rule_to_remedy_gap      = 罚则条款出现日 − 最近救济条款出现日（当前不存在，判为 gap>0）
# 判据：roster_move_ratio 下降 + 修订继续 = 入口收紧；gap 归零 = 救济落地。
# =============================================================================
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PULSE_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
DATA_DIR="${PULSE_DIR}/data/kubernetes-community-governance"
TODAY=$(date +%Y-%m-%d)
TIMEOUT=25
UA="Mozilla/5.0 (X11; Linux x86_64; rv:128.0) Gecko/20100101 Firefox/128.0"
RAW="https://raw.githubusercontent.com/kubernetes/community"
GH_API="https://api.github.com"

mkdir -p "${DATA_DIR}"

log() { echo "[$(date +%H:%M:%S)] $*"; }

TOKEN=""
if command -v gh >/dev/null 2>&1; then TOKEN=$(gh auth token 2>/dev/null || true); fi

api_get() {
    local url="$1" out="$2"
    if [[ -n "${TOKEN}" ]]; then
        curl -sfL --max-time "${TIMEOUT}" -H 'Accept: application/vnd.github+json' \
            -H 'User-Agent: pulse-cron' -H "Authorization: Bearer ${TOKEN}" "$url" -o "$out"
    else
        curl -sfL --max-time "${TIMEOUT}" -H 'Accept: application/vnd.github+json' \
            -H 'User-Agent: pulse-cron' "$url" -o "$out"
    fi
}

raw_get() {
    local url="$1" out="$2"
    curl -sfL --max-time "${TIMEOUT}" -A "${UA}" "$url" -o "$out"
}

# 挑战页嗅探（本仓目前不撞，留作通用防线）
looks_like_challenge() {
    local f="$1"
    [[ -f "$f" ]] || return 0
    grep -qiE 'Client Challenge|Just a moment|Attention Required|cf-browser-verification' "$f"
}

do_sync() {
    local fail=0

    # ---------- 1. 四份治理文本（raw 通道） ----------
    local docs=(
        "contributing.md:contributors/guide/contributing.md"
        "pull-requests.md:contributors/guide/pull-requests.md"
        "community-membership.md:community-membership.md"
        "github-moderation.md:github-management/github-moderation.md"
        "communication-moderation.md:communication/moderation.md"
        "guide-OWNERS:contributors/guide/OWNERS"
    )
    local pair name path out
    for pair in "${docs[@]}"; do
        name="${pair%%:*}"; path="${pair##*:}"
        out="${DATA_DIR}/${name%.md}-${TODAY}.md"
        if [[ -f "$out" ]]; then log "(cached) $(basename "$out")"; continue; fi
        log "Fetching raw ${path} ..."
        if raw_get "${RAW}/master/${path}" "$out"; then
            if [[ -s "$out" ]] && ! looks_like_challenge "$out"; then
                log "  Saved $(basename "$out") ($(wc -c < "$out") bytes)"
            else
                log "  BAD payload"; rm -f "$out"; fail=1
            fi
        else
            log "  FAILED"; rm -f "$out"; fail=1
        fi
    done
    # latest 指针：六份文本各一条（文件名 = <stem>-YYYY-MM-DD.md，stem 不含扩展名）
    ln -sf "$(basename "$(ls -1 "${DATA_DIR}"/contributing-[0-9]*.md 2>/dev/null | tail -1)")" "${DATA_DIR}/contributing-latest.md" 2>/dev/null || true
    ln -sf "$(basename "$(ls -1 "${DATA_DIR}"/community-membership-[0-9]*.md 2>/dev/null | tail -1)")" "${DATA_DIR}/community-membership-latest.md" 2>/dev/null || true
    ln -sf "$(basename "$(ls -1 "${DATA_DIR}"/github-moderation-[0-9]*.md 2>/dev/null | tail -1)")" "${DATA_DIR}/github-moderation-latest.md" 2>/dev/null || true
    ln -sf "$(basename "$(ls -1 "${DATA_DIR}"/pull-requests-[0-9]*.md 2>/dev/null | tail -1)")" "${DATA_DIR}/pull-requests-latest.md" 2>/dev/null || true
    ln -sf "$(basename "$(ls -1 "${DATA_DIR}"/communication-moderation-[0-9]*.md 2>/dev/null | tail -1)")" "${DATA_DIR}/communication-moderation-latest.md" 2>/dev/null || true
    ln -sf "$(basename "$(ls -1 "${DATA_DIR}"/guide-OWNERS-[0-9]*.md 2>/dev/null | tail -1)")" "${DATA_DIR}/guide-OWNERS-latest.md" 2>/dev/null || true

    # ---------- 2. 治理文本的提交史（AI Guidance 三期订正） ----------
    local ch="${DATA_DIR}/commits-contributing-${TODAY}.json"
    if [[ -f "$ch" ]]; then log "(cached) $(basename "$ch")"; else
        log "Fetching commits for contributors/guide/contributing.md ..."
        if api_get "${GH_API}/repos/kubernetes/community/commits?path=contributors/guide/contributing.md&per_page=100" "$ch"; then
            log "  Saved $(basename "$ch") ($(wc -c < "$ch") bytes)"
        else
            log "  FAILED"; rm -f "$ch"; fail=1
        fi
    fi
    ln -sf "$(basename "$ch")" "${DATA_DIR}/commits-contributing-latest.json" 2>/dev/null || true

    # ---------- 3. 三份关键 PR（立节 / 扩范围 / 罚则） ----------
    local pr
    for pr in 9262 9296; do
        local pf="${DATA_DIR}/pr-${pr}-${TODAY}.json"
        if [[ -f "$pf" ]]; then log "(cached) $(basename "$pf")"; continue; fi
        log "Fetching PR #${pr} ..."
        if api_get "${GH_API}/repos/kubernetes/community/pulls/${pr}" "$pf"; then
            log "  Saved $(basename "$pf") ($(wc -c < "$pf") bytes)"
        else
            log "  FAILED"; rm -f "$pf"; fail=1
        fi
    done

    # ---------- 4. org 名册的进出（peribolos 声明式配置） ----------
    local oc="${DATA_DIR}/commits-org-${TODAY}.json"
    if [[ -f "$oc" ]]; then log "(cached) $(basename "$oc")"; else
        log "Fetching kubernetes/org roster commits ..."
        if api_get "${GH_API}/repos/kubernetes/org/commits?path=config/kubernetes/org.yaml&per_page=100" "$oc"; then
            log "  Saved $(basename "$oc") ($(wc -c < "$oc") bytes)"
        else
            log "  FAILED"; rm -f "$oc"; fail=1
        fi
    fi
    ln -sf "$(basename "$oc")" "${DATA_DIR}/commits-org-latest.json" 2>/dev/null || true
    [[ -f "${DATA_DIR}/org-roster-${TODAY}.yaml" ]] && ln -sf "$(basename "${DATA_DIR}/org-roster-${TODAY}.yaml")" "${DATA_DIR}/org-roster-latest.yaml" 2>/dev/null || true

    local oy="${DATA_DIR}/org-roster-${TODAY}.yaml"
    if [[ -f "$oy" ]]; then log "(cached) $(basename "$oy")"; else
        log "Fetching org.yaml via contents API ..."
        local wrap="${DATA_DIR}/org-yaml-wrap-${TODAY}.json"
        if api_get "${GH_API}/repos/kubernetes/org/contents/config/kubernetes/org.yaml" "$wrap"; then
            python3 - "$wrap" "$oy" <<'PY'
import base64, json, sys
d = json.load(open(sys.argv[1]))
open(sys.argv[2], "w", encoding="utf-8").write(base64.b64decode(d["content"]).decode("utf-8", "replace"))
PY
            if [[ -s "$oy" ]]; then log "  Saved $(basename "$oy") ($(wc -c < "$oy") bytes)"; else log "  BAD payload"; fail=1; fi
        else
            log "  FAILED"; fail=1
        fi
    fi

    return "$fail"
}

do_verify() {
    local fail=0

    # --- 1. 治理文本：AI Guidance 段落是否还在 ---
    printf '  %-26s ' "contributing.md"
    local c="${DATA_DIR}/contributing-latest.md"
    if [[ ! -f "$c" ]]; then echo "MISSING"; fail=1; else
        if grep -q '^## AI Guidance' "$c" && grep -q 'loss of access to the Kubernetes GitHub organizations' "$c"; then
            echo "OK  $(wc -c < "$c") bytes  AI_Guidance=1  penalty_clause=1"
        else
            echo "BAD  AI Guidance section or penalty clause missing"; fail=1
        fi
    fi

    printf '  %-26s ' "community-membership.md"
    local m="${DATA_DIR}/community-membership-latest.md"
    if [[ ! -f "$m" ]]; then echo "MISSING"; fail=1; else
        if grep -q 'Inactive members' "$m"; then
            echo "OK  $(wc -c < "$m") bytes  inactive_section=1  reinstate=$(grep -c 're-instated' "$m" || true)"
        else
            echo "BAD  Inactive members section missing"; fail=1
        fi
    fi

    printf '  %-26s ' "github-moderation.md"
    local g="${DATA_DIR}/github-moderation-latest.md"
    if [[ ! -f "$g" ]]; then echo "MISSING"; fail=1; else
        if grep -q 'Account banning' "$g"; then
            echo "OK  $(wc -c < "$g") bytes  ban_clause=1"
        else
            echo "BAD  Account banning clause missing"; fail=1
        fi
    fi

    # --- 2. 三期订正序列 ---
    printf '  %-26s ' "ai-guidance-revisions"
    local ch="${DATA_DIR}/commits-contributing-latest.json"
    if [[ ! -f "$ch" ]]; then echo "MISSING"; fail=1; else
        python3 - "$ch" <<'PY' || fail=1
import json, sys
d = json.load(open(sys.argv[1]))
if not isinstance(d, list) or not d:
    print("BAD  no commits"); sys.exit(1)
hits = []
for c in d:
    msg = c["commit"]["message"].split("\n")[0].lower()
    if "ai" in msg:
        hits.append("%s %s %s" % (c["sha"][:8], c["commit"]["author"]["date"][:10],
                                  (c.get("author") or {}).get("login") or "?"))
newest = d[0]["commit"]["author"]["date"][:10]
print("OK  commits=%d  newest=%s  ai_revisions=%d  [%s]" % (
    len(d), newest, len(hits), " | ".join(hits[:4])))
PY
    fi

    # --- 3. 名册进出比 ---
    printf '  %-26s ' "roster-move-ratio"
    local oc="${DATA_DIR}/commits-org-latest.json"
    if [[ ! -f "$oc" ]]; then echo "MISSING"; fail=1; else
        python3 - "$oc" <<'PY' || fail=1
import json, sys
d = json.load(open(sys.argv[1]))
if not isinstance(d, list) or not d:
    print("BAD  no commits"); sys.exit(1)
add = rem = 0
for c in d:
    m = c["commit"]["message"].split("\n")[0].lower()
    if m.startswith("add ") or " add " in m: add += 1
    if m.startswith("remove ") or " remove " in m or m.startswith('revert "remove'): rem += 1
ratio = (rem / add) if add else 0
print("OK  commits=%d  add=%d  remove=%d  ratio=%.2f  span=%s→%s" % (
    len(d), add, rem, ratio,
    d[-1]["commit"]["author"]["date"][:10], d[0]["commit"]["author"]["date"][:10]))
PY
    fi

    # --- 4. 名册规模 ---
    printf '  %-26s ' "org-roster"
    local oy="${DATA_DIR}/org-roster-latest.yaml"
    if [[ ! -f "$oy" ]]; then echo "MISSING"; fail=1; else
        python3 - "$oy" <<'PY' || fail=1
import re, sys
x = open(sys.argv[1], encoding="utf-8", errors="replace").read()
mem = x.split("members:\n", 1)[1].split("\n", 1)[0] if "members:\n" in x else ""
lines = [l for l in x.split("\n") if re.match(r"^- \S", l)]
adm = re.search(r"admins:\n((?:- \S.*\n)+)", x)
print("OK  bytes=%d  member_lines=%d  admin_lines=%d" % (
    len(x), len(lines), len(adm.group(1).splitlines()) if adm else 0))
PY
    fi

    # --- 5. 罚则 PR ---
    printf '  %-26s ' "penalty-pr-9296"
    local p=""
    for f in "${DATA_DIR}"/pr-9296-*.json; do [[ -f "$f" ]] && p="$f"; done
    if [[ -z "$p" ]]; then echo "MISSING"; fail=1; else
        python3 - "$p" <<'PY' || fail=1
import json, sys
d = json.load(open(sys.argv[1]))
mb = (d.get("merged_by") or {}).get("login")
print("OK  user=%s merged_at=%s merged_by=%s" % (
    (d.get("user") or {}).get("login"), (d.get("merged_at") or "?")[:10], mb))
PY
    fi

    return "$fail"
}

do_status() {
    echo ""
    echo "=== Kubernetes Community Governance Cache ==="
    echo ""
    local n
    n=$(find "${DATA_DIR}" -maxdepth 1 -type f 2>/dev/null | wc -l)
    echo "  Files: ${n}"
    echo ""
    find "${DATA_DIR}" -maxdepth 1 -type f ! -name '*-latest.*' -printf "%T@ %f\n" 2>/dev/null \
        | sort -rn | head -12 \
        | while read -r _ts fname; do
            printf "  %-46s %8d bytes\n" "$fname" "$(wc -c < "${DATA_DIR}/${fname}")"
        done
    echo ""
    do_verify || true
    echo ""
}

main() {
    case "${1:-}" in
        --sync)   do_sync ;;
        --verify) do_verify ;;
        --status) do_status ;;
        *) echo "Usage: $0 {--sync|--verify|--status}"; exit 1 ;;
    esac
}

main "$@"
