#!/usr/bin/env bash
# =============================================================================
# Project Pulse v2 — CAMARA Fund Governance (出资类别的席位与规则权重) Signals Sync
#
# 第八个 P0。前七个 P0 的数据对象：
#   oss-scanner / osv-origins = 测量行为
#   ai-policy-registry      = 制度文本本体
#   vouch-registry          = 规则被编译成 CI
#   bounty-ledger           = 价格
#   release-regime          = 产权释出形式
#   llvm-discourse          = 版本化文本的修改权
#   opensec-antar           = 发现能力的制度不对称（披露时序）
# 本模块换的层是「出钱与决策权之间的兑换率」——
#   不是谁写代码，也不是谁先看见缺陷，而是
#   **谁按哪一档出资，就自动获得几席、以及对宪法文本的何种否决权。**
#
# 制度结构（一手文本，全部可复核）:
#   - 技术治理：camaraproject/Governance/ProjectCharter.md
#       TSC = 12 席 Sub Project 代表（Maintainers 排序复选选出）+ 3 席 EUC 代表
#             + GSMA/TMForum 各 1 非投票席。**出资不产生技术席位。**
#       修订：Charter 修改需 TSC 2/3 且经 LF Projects 批准。
#   - 出资治理：CAMARA Fund Participation Agreement and Funding Charter.pdf（Exhibit B/C）
#         Premier 成员 $50,000/年 → 可指派 1 名董事 + 任何委员会 1 名投票代表（§2.b / §4.a.i）
#         General 成员 $2,500–$25,000/年（按合并员工数分档）→ 每 10 家共 1 席，上限 3 席
#         Charter 修改：Governing Board 2/3 且 2/3 法定人数，经 LF 批准（§13.a）
#         G&A 抽成：首 $1M 的 9%，超出部分 6%（§11.b）
#
# 本模块的产出是三个可计数的数（不是「今天有几条新闻」）:
#   seat_price      = 获得 1 个指派席位所需年费（Premier 档；对照 General 档的「凑十家换一席」）
#   participants    = Participating 组织数（GitHub 名册 PARTICIPANTS.MD 的去重组织数）
#   board_roster    = 董事会成员名单（网页不可直连时以 vouch 网页快照为准，见下）
#
# 陷阱（全部实测撞过，不要再试错）:
#   * camaraproject.org 整站（含 /wp-json/、/feed/、/rss.xml、/sitemap.xml）一律返回
#     **HTTP 200 + 3,038 B 的 "Client Challenge" 页** —— 200 不代表拿到了东西。
#   * r.jina.ai 直取 camaraproject.org 当前是 **403 / 134 B**；只在与网页同步时
#     走 web_extract 通道，本脚本不做网页轮询。
#   * 真入口是 GitHub：raw.githubusercontent.com（无挑战、无 UA 限制）+ api.github.com。
#   * CODEOWNERS 存在不等于有治理：GOVERNANCE.MD 在多数仓是 1 行指针，
#     MAINTAINERS.MD 是未填的 §name§ 模板。判「治理是否落地」必须看枚举出的文件本身。
# =============================================================================
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PULSE_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
DATA_DIR="${PULSE_DIR}/data/camara-fund-governance"
TODAY=$(date +%Y-%m-%d)
TIMEOUT=30
UA="Mozilla/5.0 (X11; Linux x86_64; rv:128.0) Gecko/20100101 Firefox/128.0"
GH_RAW="https://raw.githubusercontent.com/camaraproject"
GH_API="https://api.github.com"
GH_TOKEN="${GH_TOKEN:-$(gh auth token 2>/dev/null || true)}"

MAINTAINED=(
  "Governance/main/PARTICIPANTS.MD"
  "Governance/main/ProjectCharter.md"
  "Governance/main/ProjectStructureAndRoles.md"
)
# 二进制（PDF）：Funding Charter 是唯一写明「哪一档出多少钱换几席」的文本
FUND_CHARTER="Governance/main/CAMARA%20Fund%20Participation%20Agreement%20and%20Funding%20Charter.pdf"

mkdir -p "${DATA_DIR}"

log() { echo "[$(date +%H:%M:%S)] $*"; }

retry() {
    local cmd="$*"
    local a=0
    while [[ $a -lt 3 ]]; do
        if eval "$cmd" 2>/dev/null; then return 0; fi
        a=$((a+1)); sleep $((a*a))
    done
    return 1
}

# 挑战页伪装成 200 —— 必须按正文嗅探，不能只看状态码（沿用 opensec-antar 判据）
looks_like_challenge() {
    local f="$1"
    [[ -f "$f" ]] || return 0
    grep -qiE 'Client Challenge|Just a moment|Attention Required|cf-browser-verification' "$f"
}

curl_auth() {
    if [[ -n "$GH_TOKEN" ]]; then
        echo "-H 'Authorization: Bearer ${GH_TOKEN}'"
    fi
}

# ---------------------------------------------------------------------------
# 1. 名册：PARTICIPANTS.MD → 组织数 + 逐档人名
# ---------------------------------------------------------------------------
do_participants() {
    local f="${DATA_DIR}/participants-${TODAY}.md"
    log "Fetching PARTICIPANTS.MD ..."
    if [[ -f "$f" ]]; then
        log "  (cached) $(basename "$f")"
    elif retry "curl -sSL --max-time ${TIMEOUT} -A '${UA}' '${GH_RAW}/${MAINTAINED[0]}' -o '${f}'"; then
        log "  Saved $(basename "$f") ($(wc -c < "$f") bytes)"
    else
        log "  FAILED"; rm -f "$f"; return 1
    fi
    ln -sf "$(basename "$f")" "${DATA_DIR}/participants-latest.md"

    python3 - "$f" <<'PY'
import re, sys
rows = []
for line in open(sys.argv[1], encoding="utf-8", errors="replace").read().split("\n")[2:]:
    p = [c.strip().replace("\u00ad", "") for c in line.split("|")]
    if len(p) > 2 and p[1]:
        rows.append((p[1], p[2]))
orgs = {r[0] for r in rows}
google = sorted({r for r in rows if re.match(r"^google", r[0], re.I)})
print("OK  persons=%d  orgs=%d  google_rows=%d" % (len(rows), len(orgs), len(google)))
PY
}

# ---------------------------------------------------------------------------
# 2. 治理文本：Technical Charter 的席位构造与修订门槛
# ---------------------------------------------------------------------------
do_charter() {
    local f="${DATA_DIR}/technical-charter-${TODAY}.md"
    log "Fetching ProjectCharter.md ..."
    if [[ -f "$f" ]]; then
        log "  (cached) $(basename "$f")"
    elif retry "curl -sSL --max-time ${TIMEOUT} -A '${UA}' '${GH_RAW}/${MAINTAINED[1]}' -o '${f}'"; then
        if grep -q 'Technical Steering Committee' "$f" && ! looks_like_challenge "$f"; then
            log "  Saved $(basename "$f") ($(wc -c < "$f") bytes)"
        else
            log "  BAD payload (no TSC section)"; rm -f "$f"; return 1
        fi
    else
        log "  FAILED"; rm -f "$f"; return 1
    fi
    ln -sf "$(basename "$f")" "${DATA_DIR}/technical-charter-latest.md"

    python3 - "$f" <<'PY'
import re, sys
x = open(sys.argv[1], encoding="utf-8", errors="replace").read()
def find(pat):
    m = re.search(pat, x, re.S | re.I)
    return m.group(0) if m else ""
seat = find(r"12 representatives of Sub Projects.*?TMForum")
amend = find(r"This Charter may be amended by[^\n.]*\.")
vote_words = ("funding", "premier", "membership fee", "dues")
# 技术文本里是否出现「出钱换席位」的表述 —— 有=技术治理被出资污染，无=两个圈层分离
leak = [w for w in vote_words if re.search(w, x, re.I)]
print("OK  tsc_seats=%s  amend_rule=%s  funding_leak=%s" % (
    "12+3+2nv" if "12 representatives" in seat else "UNPARSED",
    (amend[:70].replace("\n", " ") or "MISSING"),
    ",".join(leak) if leak else "none",
))
PY
}

# ---------------------------------------------------------------------------
# 3. 出资契约：Premier 档的席位兑换率（PDF 由 read_file 抽文本后落盘）
# ---------------------------------------------------------------------------
do_funding() {
    local pdf="${DATA_DIR}/camara-fund-charter-${TODAY}.pdf"
    local txt="${DATA_DIR}/camara-fund-charter-${TODAY}.txt"
    if [[ ! -f "$pdf" ]]; then
        log "Fetching CAMARA Fund Participation Agreement + Funding Charter (PDF) ..."
        if ! retry "curl -sSL --max-time ${TIMEOUT} -A '${UA}' '${GH_RAW}/${FUND_CHARTER}' -o '${pdf}'"; then
            log "  FAILED"; return 1
        fi
        if ! file "$pdf" | grep -qi pdf; then
            log "  BAD payload (not a PDF)"; rm -f "$pdf"; return 1
        fi
        log "  Saved $(basename "$pdf") ($(wc -c < "$pdf") bytes)"
        log "  NOTE: 文本抽取须由 read_file 完成 → ${txt}（本机无 pdftotext/pypdf）"
        return 0
    fi
    log "  (cached) $(basename "$pdf")"
    [[ -f "$txt" ]] && ln -sf "$(basename "$txt")" "${DATA_DIR}/fund-charter-latest.txt"
}

# ---------------------------------------------------------------------------
# --verify：三个可计数指标，缺一个即非 0 退出（不许静默失败）
# ---------------------------------------------------------------------------
do_verify() {
    local fail=0

    printf '  %-18s ' "participants"
    python3 - "${DATA_DIR}/participants-latest.md" <<'PY' || fail=1
import re, sys
try:
    lines = open(sys.argv[1], encoding="utf-8", errors="replace").read().split("\n")[2:]
except FileNotFoundError:
    print("MISSING"); sys.exit(1)
rows = []
for line in lines:
    p = [c.strip().replace("\u00ad", "") for c in line.split("|")]
    if len(p) > 2 and p[1]:
        rows.append(p[1])
if not rows:
    print("EMPTY"); sys.exit(1)
print("OK  persons=%d  orgs=%d" % (len(rows), len(set(rows))))
PY

    printf '  %-18s ' "technical-charter"
    python3 - "${DATA_DIR}/technical-charter-latest.md" <<'PY' || fail=1
import re, sys
try:
    x = open(sys.argv[1], encoding="utf-8", errors="replace").read()
except FileNotFoundError:
    print("MISSING"); sys.exit(1)
m = re.search(r"12 representatives of Sub Projects", x)
a = re.search(r"This Charter may be amended by ([^.\n]*)", x, re.S)
leak = [w for w in ("premier", "membership fee", "funding") if re.search(w, x, re.I)]
print("OK  tsc=%s  amend=%s  funding_leak=%s" % (
    "12+3+2nv" if m else "UNPARSED",
    (a.group(1)[:48].replace("\n", " ") if a else "MISSING"),
    ",".join(leak) if leak else "none",
))
PY

    printf '  %-18s ' "fund-charter"
    python3 - "${DATA_DIR}/fund-charter-latest.txt" <<'PY' || fail=1
import re, sys
try:
    x = open(sys.argv[1], encoding="utf-8", errors="replace").read()
except FileNotFoundError:
    print("MISSING (PDF 未抽文本)"); sys.exit(1)
premier = re.search(r"Premier Member[:\s]*\$\s*([\d,]+)", x)
seat = re.search(r"Premier Members? will be entitled to appoint a representative", x)
gen = re.findall(r"one representative to the Governing Board for every ten General Members[^.]*", x)
if not premier:
    print("BAD no premier fee"); sys.exit(1)
print("OK  premier=$%s/yr  auto_seat=%s  general_rule=%s" % (
    premier.group(1),
    "yes" if seat else "NOT-FOUND",
    (gen[0][:44] if gen else "MISSING"),
))
PY

    return "$fail"
}

do_status() {
    echo ""
    echo "=== CAMARA Fund Governance Cache ==="
    echo ""
    find "${DATA_DIR}" -maxdepth 1 -type f ! -name '*-latest.*' -printf "%T@ %f\n" 2>/dev/null \
        | sort -rn | head -12 \
        | while read -r _ts fname; do
            printf "  %-52s %9d bytes\n" "$fname" "$(wc -c < "${DATA_DIR}/${fname}")"
        done
    echo ""
    [[ -f "${DATA_DIR}/participants-latest.md" ]] && do_verify
    echo ""
}

main() {
    case "${1:-}" in
        --sync)
            local fail=0
            do_participants || fail=1
            do_charter || fail=1
            do_funding || fail=1
            return "$fail" ;;
        --verify)  do_verify ;;
        --status)  do_status ;;
        *) echo "Usage: $0 {--sync|--verify|--status}"; exit 1 ;;
    esac
}

main "$@"
