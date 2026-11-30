#!/usr/bin/env bash
# =============================================================================
# Project Pulse v2 — OpenSec / Antara Disclosure Timing (披露时序) Signals Sync
#
# 第七个 P0。前六个 P0 的数据对象：
#   oss-scanner / osv-origins = 测量行为
#   ai-policy-registry      = 制度文本本体
#   vouch-registry          = 规则被编译成 CI
#   bounty-ledger           = 价格
#   release-regime          = 产权释出形式
#   llvm-discourse          = 版本化文本的修改权
# 本模块换的层是「发现能力的制度不对称」——
#   不是谁拥有代码，而是谁拥有先看见缺陷的能力，
#   以及这个「先看见」有没有被写进任何官方时间线。
#
# 数据源（2026-12-01 实测）:
#   - https://opensec.in/blog/feed.xml   200 / 1,454 B / 2 items  ← 唯一可匿名直连入口
#   - https://cveawg.mitre.org/api/cve/<CVE>  200 / 9,415 B      ← CVE Services API
#
# 陷阱（全部实测撞过，不要再试错）:
#   * /rss.xml /index.xml /feed.xml(根) /blog/rss.xml 全 404；
#     且 /rss.xml 的 404 页有 32,029 B —— 靠「字节数像正常页」判存活会全错。
#   * /、/blog、/disclosures、/changelog、/feed 对普通 UA 一律 403。
#   * /disclosures 与 /blog 是 JS 渲染 + Cloudflare 挑战，
#     只能用 https://r.jina.ai/https://opensec.in/disclosures 直读（200 / 22 KB）。
#     disclosures 单页只回 50 条 GHSA 链接，无 JSON API —— 只做定向取，不做增量。
#   * sitemap.xml 200 / 17 URL，但一条 /blog/* 都没有。
#
# 可计数指标（本模块的产出就是这两个数）:
#   disclosure_lag = blog.pubDate   − cve.datePublished   （发现方叙述比公告晚几天）
#   reserve_lag    = cve.datePublished − cve.dateReserved （CNA 从预留到发布几天）
# 判据：两数同降 = 披露制度收紧；任一上升 = 能力不对称扩大。
# =============================================================================
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PULSE_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
DATA_DIR="${PULSE_DIR}/data/opensec-antar"
TODAY=$(date +%Y-%m-%d)
TIMEOUT=25
UA="Mozilla/5.0 (X11; Linux x86_64; rv:128.0) Gecko/20100101 Firefox/128.0"
BLOG_FEED="https://opensec.in/blog/feed.xml"
CVE_API="https://cveawg.mitre.org/api/cve"
DISCLOSURES_PROXY="https://r.jina.ai/https://opensec.in/disclosures"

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

# Cloudflare 挑战页伪装成 200 —— 必须按正文嗅探，不能只看状态码。
looks_like_challenge() {
    local f="$1"
    [[ -f "$f" ]] || return 0
    grep -qiE 'Client Challenge|Just a moment|Attention Required|cf-browser-verification' "$f"
}

# 从 feed 里抽 (pubDate, link, title) 三元组
feed_items() {
    local f="$1"
    python3 - "$f" <<'PY'
import re, sys
x = open(sys.argv[1], encoding="utf-8", errors="replace").read()
for b in re.findall(r"<item>(.*?)</item>", x, re.S):
    def g(tag):
        m = re.search(rf"<{tag}[^>]*>(.*?)</{tag}>", b, re.S)
        return re.sub(r"<!\[CDATA\[|\]\]>", "", m.group(1)).strip() if m else ""
    print("%s\t%s\t%s" % (g("pubDate"), g("link"), g("title")))
PY
}

# 从博文正文里抽 CVE 编号（正文经 r.jina.ai 取，直连是 403）
post_cves() {
    local url="$1"
    local out="$2"
    if [[ -f "$out" ]]; then log "  (cached) $(basename "$out")"; return 0; fi
    if retry "curl -s -L --max-time 40 'https://r.jina.ai/${url}' -o '$out'"; then
        if [[ -s "$out" ]] && ! looks_like_challenge "$out"; then
            log "  Saved $(basename "$out") ($(wc -c < "$out") bytes)"
            return 0
        fi
        log "  BAD payload (challenge/empty)"
        rm -f "$out"
        return 1
    fi
    log "  FAILED"
    rm -f "$out"
    return 1
}

do_sync() {
    local fail=0
    local feed="${DATA_DIR}/blog-feed-${TODAY}.xml"

    log "Fetching ${BLOG_FEED} ..."
    if [[ -f "$feed" ]]; then
        log "  (cached) $(basename "$feed")"
    elif retry "curl -s -L --max-time ${TIMEOUT} -A '${UA}' '${BLOG_FEED}' -o '${feed}'"; then
        if grep -q '<rss' "$feed" && ! looks_like_challenge "$feed"; then
            log "  Saved $(basename "$feed") ($(wc -c < "$feed") bytes, $(grep -c '<item>' "$feed" || true) items)"
        else
            log "  BAD payload (no <rss> / challenge page)"
            rm -f "$feed"
            fail=1
        fi
    else
        log "  FAILED"
        rm -f "$feed"
        fail=1
    fi
    [[ -f "$feed" ]] && ln -sf "$(basename "$feed")" "${DATA_DIR}/blog-feed-latest.xml"

    # 逐篇博文抓 CVE（只抓今天的 feed 里的，历史靠已有缓存）
    if [[ -f "$feed" ]]; then
        while IFS=$'\t' read -r _pd link _title; do
            [[ -n "$link" ]] || continue
            local slug
            slug=$(basename "$link")
            local pf="${DATA_DIR}/post-${slug}.txt"
            post_cves "$link" "$pf" || fail=1
        done < <(feed_items "$feed")
    fi

    # 对已知 CVE 取 CVE Services 记录
    local cves
    cves=$(grep -ohE 'CVE-[0-9]{4}-[0-9]{4,}' "${DATA_DIR}"/post-*.txt 2>/dev/null | sort -u || true)
    if [[ -n "$cves" ]]; then
        while read -r cve; do
            [[ -n "$cve" ]] || continue
            local jf="${DATA_DIR}/cve-${cve}.json"
            if [[ -f "$jf" ]]; then log "  (cached) ${cve}"; continue; fi
            log "Fetching ${CVE_API}/${cve} ..."
            if retry "curl -s -L --max-time ${TIMEOUT} '${CVE_API}/${cve}' -o '${jf}'"; then
                if grep -q '"cveMetadata"' "$jf"; then
                    log "  Saved $(basename "$jf") ($(wc -c < "$jf") bytes)"
                else
                    log "  BAD payload (no cveMetadata)"
                    rm -f "$jf"; fail=1
                fi
            else
                log "  FAILED"; rm -f "$jf"; fail=1
            fi
        done <<< "$cves"
    fi

    return "$fail"
}

do_verify() {
    local fail=0

    printf '  %-16s ' "blog-feed"
    local feed="${DATA_DIR}/blog-feed-latest.xml"
    if [[ ! -f "$feed" ]]; then
        echo "MISSING"; fail=1
    else
        python3 - "$feed" <<'PY' || fail=1
import re, sys, email.utils, datetime
x = open(sys.argv[1], encoding="utf-8", errors="replace").read()
items = re.findall(r"<item>(.*?)</item>", x, re.S)
if not items:
    print("EMPTY feed"); sys.exit(1)
def pd(b):
    m = re.search(r"<pubDate>(.*?)</pubDate>", b, re.S)
    if not m: return None
    d = email.utils.parsedate_to_datetime(m.group(1).strip())
    return d.astimezone(datetime.timezone.utc)
dates = [d for d in (pd(b) for b in items) if d]
newest = max(dates) if dates else None
placeholder = all(d.hour == 0 and d.minute == 0 and d.second == 0 for d in dates) if dates else True
print("OK  items=%d  newest=%s  pubDate=%s" % (
    len(items),
    newest.date().isoformat() if newest else "?",
    "PLACEHOLDER(00:00:00)" if placeholder else "real",
))
PY
    fi

    for jf in "${DATA_DIR}"/cve-CVE-*.json; do
        [[ -f "$jf" ]] || continue
        printf '  %-16s ' "$(basename "$jf" .json)"
        python3 - "$jf" <<'PY' || fail=1
import json, sys, datetime
d = json.load(open(sys.argv[1]))
m = d.get("cveMetadata", {})
need = ("dateReserved", "datePublished", "dateUpdated")
miss = [k for k in need if not m.get(k)]
if miss:
    print("BAD missing %s" % ",".join(miss)); sys.exit(1)
def p(s):
    return datetime.datetime.fromisoformat(s.replace("Z", "+00:00"))
res, pub, upd = p(m["dateReserved"]), p(m["datePublished"]), p(m["dateUpdated"])
cna = d.get("containers", {}).get("cna", {})
refs = cna.get("references", []) or []
seat = [x for x in refs if "git.kernel.org/stable/c/" in (x.get("url") or "")]
score = ""
for mt in (cna.get("metrics") or []):
    for k, v in mt.items():
        if isinstance(v, dict) and v.get("baseScore"):
            score = "%s %s" % (v.get("baseScore"), v.get("baseSeverity", ""))
print("OK  cna=%-6s %s  reserve→publish=%dd  updated+%dd  stable_refs=%d" % (
    m.get("assignerShortName", "?"), score,
    (pub - res).days, (upd - pub).days, len(seat)))
PY
    done

    return "$fail"
}

do_status() {
    echo ""
    echo "=== OpenSec / Antara Disclosure Timing Cache ==="
    echo ""
    local n
    n=$(find "${DATA_DIR}" -maxdepth 1 -type f 2>/dev/null | wc -l)
    echo "  Files: ${n}"
    echo ""
    find "${DATA_DIR}" -maxdepth 1 -type f ! -name '*-latest.xml' -printf "%T@ %f\n" 2>/dev/null \
        | sort -rn | head -12 \
        | while read -r _ts fname; do
            printf "  %-46s %8d bytes\n" "$fname" "$(wc -c < "${DATA_DIR}/${fname}")"
        done
    echo ""
    [[ -f "${DATA_DIR}/blog-feed-latest.xml" ]] && do_verify
    echo ""
}

# 定向：需要一条披露账本的快照时才调用（Cloudflare + JS 渲染，只能走代理）
do_disclosures() {
    local out="${DATA_DIR}/disclosures-${TODAY}.txt"
    if [[ -f "$out" ]]; then log "(cached) $(basename "$out")"; return 0; fi
    log "Fetching disclosures via r.jina.ai ..."
    if retry "curl -s -L --max-time 60 '${DISCLOSURES_PROXY}' -o '$out'"; then
        if [[ -s "$out" ]] && ! looks_like_challenge "$out"; then
            log "  Saved $(basename "$out") ($(wc -c < "$out") bytes, $(grep -c 'security/advisories/GHSA' "$out" || true) GHSA links)"
            return 0
        fi
        log "  BAD payload"; rm -f "$out"; return 1
    fi
    log "  FAILED"; rm -f "$out"; return 1
}

main() {
    case "${1:-}" in
        --sync)        do_sync ;;
        --verify)      do_verify ;;
        --status)      do_status ;;
        --disclosures) do_disclosures ;;
        *) echo "Usage: $0 {--sync|--verify|--status|--disclosures}"; exit 1 ;;
    esac
}

main "$@"
