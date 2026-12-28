#!/usr/bin/env bash
# BOAZ-website 저장소 AI 하네스 드리프트 감사 스크립트(읽기 전용)
# 각 저장소의 GitHub 기본 브랜치를 조회해 지침 파일, 커밋 훅, 워크플로, 템플릿 상태를 점검한다.
#
# 사용:
#   tools/audit-harness.sh                      # 공개 표준 저장소 8개 점검
#   tools/audit-harness.sh --repo backend       # 단일 저장소만 점검
#   tools/audit-harness.sh --strict             # FAIL이 1건 이상이면 종료 코드 1
#   tools/audit-harness.sh --include-private    # 비공개 backend-docs 포함
# 종료 코드 2는 GitHub 조회 실패나 잘못된 옵션이다. 매주 실행과 실패 대응은 conventions/repos.md "주간 저장소 점검"
#
# 필요: gh, jq
set -euo pipefail

command -v gh >/dev/null || { echo "중단: gh CLI가 필요함" >&2; exit 1; }
command -v jq >/dev/null || { echo "중단: jq가 필요함" >&2; exit 1; }

ORG="BOAZ-website"
STRICT=0
INCLUDE_PRIVATE=0
SINGLE_REPO=""

while [ $# -gt 0 ]; do
  case "$1" in
    --strict) STRICT=1; shift ;;
    --include-private) INCLUDE_PRIVATE=1; shift ;;
    --repo)
      [ $# -ge 2 ] || { echo "중단: --repo 값이 필요함" >&2; exit 2; }
      SINGLE_REPO=$2
      shift 2
      ;;
    -h|--help)
      sed -n '2,12p' "$0"
      exit 0
      ;;
    *)
      echo "중단: 알 수 없는 옵션: $1" >&2
      exit 2
      ;;
  esac
done

if [ -n "$SINGLE_REPO" ]; then
  REPOS="$SINGLE_REPO"
else
  REPOS="backend frontend frontend_admin product-infra design-system engineering-playbook .github backend-load-test"
  if [ "$INCLUDE_PRIVATE" -eq 1 ]; then
    REPOS="$REPOS backend-docs"
  fi
fi

PASS_COUNT=0
WARN_COUNT=0
FAIL_COUNT=0
NOTES=""

add_note() {
  local level=$1 repo=$2 msg=$3
  NOTES="${NOTES}[${level}] ${repo}: ${msg}
"
  case "$level" in
    PASS) PASS_COUNT=$((PASS_COUNT + 1)) ;;
    WARN) WARN_COUNT=$((WARN_COUNT + 1)) ;;
    FAIL) FAIL_COUNT=$((FAIL_COUNT + 1)) ;;
  esac
}

# 파일 내용을 출력한다. 파일이 없으면(404) 1을 반환하고, 그 밖의 조회 오류는 "없음"으로 오인하지 않게 감사를 중단한다.
get_file() {
  local out
  if out=$(gh api "repos/${ORG}/$1/contents/$3?ref=$2" -H "Accept: application/vnd.github.raw" 2>&1); then
    printf '%s' "$out"
    return 0
  fi
  case "$out" in
    *"HTTP 404"*) return 1 ;;
  esac
  echo "중단: $1의 $3 조회 실패로 감사를 끝내지 못함: $out" >&2
  exit 2
}

fetch_raw() {
  local rc=0
  get_file "$@" || rc=$?
  [ "$rc" -le 1 ] || exit "$rc"
}

path_exists() {
  get_file "$@" >/dev/null
}

printf '%-22s %-5s %-11s %-11s %-25s %-15s %-10s %-10s\n' \
  "REPO" "BR" "AGENTS.md" "CLAUDE.md" "PLAYBOOK-BLK" "HOOK" "KEEPER" "TPL/OWN"
printf '%-22s %-5s %-11s %-11s %-25s %-15s %-10s %-10s\n' \
  "----------------------" "-----" "-----------" "-----------" "-------------------------" "---------------" "----------" "----------"

for repo in $REPOS; do
  # 저장소가 없으면(404) FAIL로 남기고 다음 저장소를 점검한다. 그 밖의 조회 오류는 설정 이상과 섞이지 않게 감사를 중단한다.
  if ! br=$(gh api "repos/${ORG}/${repo}" -q '.default_branch' 2>&1) || [ -z "$br" ]; then
    case "$br" in
      *"HTTP 404"*)
        printf '%-22s %-5s %s\n' "$repo" "-" "저장소 없음"
        add_note FAIL "$repo" "저장소를 찾을 수 없음(삭제, 이름 변경, 비공개 전환 여부와 점검 대상 목록 확인)"
        continue
        ;;
    esac
    echo "중단: ${repo}의 기본 브랜치 조회 실패로 감사를 끝내지 못함: ${br}" >&2
    exit 2
  fi

  # 1. AGENTS.md
  agents_raw=$(fetch_raw "$repo" "$br" "AGENTS.md")
  if [ -z "$agents_raw" ]; then
    agents_col="FAIL(없음)"
    add_note FAIL "$repo" "AGENTS.md 없음"
  else
    agents_lines=$(printf '%s\n' "$agents_raw" | wc -l | tr -d ' ')
    if [ "$agents_lines" -gt 200 ]; then
      agents_col="WARN(${agents_lines}L)"
      add_note WARN "$repo" "AGENTS.md가 200줄 초과(${agents_lines}줄)"
    else
      agents_col="PASS(${agents_lines}L)"
      PASS_COUNT=$((PASS_COUNT + 1))
    fi
  fi

  # 2. CLAUDE.md (@AGENTS.md shim)
  claude_raw=$(fetch_raw "$repo" "$br" "CLAUDE.md")
  if [ -z "$claude_raw" ]; then
    claude_col="FAIL(없음)"
    add_note FAIL "$repo" "CLAUDE.md 없음(@AGENTS.md 심 필요)"
  else
    claude_trimmed=$(printf '%s' "$claude_raw" | tr -d '\r' | sed -e '/^[[:space:]]*$/d')
    if [ "$claude_trimmed" = "@AGENTS.md" ]; then
      claude_col="PASS(심)"
      PASS_COUNT=$((PASS_COUNT + 1))
    else
      claude_lines=$(printf '%s\n' "$claude_raw" | wc -l | tr -d ' ')
      claude_col="FAIL(${claude_lines}L)"
      add_note FAIL "$repo" "CLAUDE.md가 '@AGENTS.md' 1줄 심이 아님(${claude_lines}줄)"
    fi
  fi

  # 3. playbook-block markers
  block_src="$agents_raw"
  [ -z "$block_src" ] && block_src="$claude_raw"
  blocks=$(printf '%s\n' "$block_src" | sed -nE 's/.*<!-- playbook-block:start ([^ ]+) -->.*/\1/p' | tr '\n' ',' | sed 's/,$//')
  # 시작·끝 표식이 순서대로 짝을 이룬 블록만 센다. 짝이 어긋나면 0
  block_cnt=$(printf '%s\n' "$block_src" | awk '
    /<!-- playbook-block:start / { if (open) bad = 1; open = 1 }
    /<!-- playbook-block:end -->/ { if (!open) bad = 1; else n++; open = 0 }
    END { print (bad || open) ? 0 : n + 0 }')
  if [ "$block_cnt" -ge 2 ]; then
    blk_col="$blocks"
    PASS_COUNT=$((PASS_COUNT + 1))
  else
    blk_col="FAIL(${block_cnt}개)"
    add_note FAIL "$repo" "완성된 playbook-block이 2개 미만이거나 시작·끝 표식이 짝이 맞지 않음(${block_cnt}개)"
  fi

  # 4. Commit hook (.githooks/commit-msg or lefthook.yml)
  hook_path=".githooks/commit-msg"
  hook_raw=$(fetch_raw "$repo" "$br" "$hook_path")
  # .github의 훅은 다른 저장소에 복사하는 견본을 실행하므로, 훅이 있으면 내용은 견본에서 확인한다
  if [ "$repo" = ".github" ] && [ -n "$hook_raw" ]; then
    hook_path="templates/githooks/commit-msg"
    hook_raw=$(fetch_raw "$repo" "$br" "$hook_path")
  fi
  lefthook_raw=$(fetch_raw "$repo" "$br" "lefthook.yml")
  [ -n "$lefthook_raw" ] || lefthook_raw=$(fetch_raw "$repo" "$br" "lefthook.yaml")
  if [ -n "$hook_raw" ]; then
    if printf '%s\n' "$hook_raw" | grep -qE '건너뛸 수 있습니다|--no-verify 지양'; then
      hook_col="FAIL(우회허용)"
      add_note FAIL "$repo" "${hook_path}에 --no-verify 허용/지양 문구 잔존"
    elif ! printf '%s\n' "$hook_raw" | grep -qiE 'Co-Authored-By|AI 생성 표기|AI 표기'; then
      hook_col="WARN(AI미검사)"
      add_note WARN "$repo" "${hook_path}에 AI 표기 차단 검사 없음"
    else
      hook_col="PASS(.githooks)"
      PASS_COUNT=$((PASS_COUNT + 1))
    fi
  elif [ -n "$lefthook_raw" ]; then
    if printf '%s\n' "$lefthook_raw" | grep -E '^commit-msg:' >/dev/null; then
      hook_col="WARN(lefthook)"
      add_note WARN "$repo" "lefthook commit-msg 있음. 부르는 검사 스크립트의 AI 표기 검사와 안내 문구는 직접 확인 필요"
    else
      hook_col="FAIL(없음)"
      add_note FAIL "$repo" "lefthook 설정에 commit-msg 없음"
    fi
  else
    hook_col="FAIL(없음)"
    add_note FAIL "$repo" "커밋 훅(.githooks/commit-msg 또는 lefthook.yml) 없음"
  fi

  # 5. repo-rule-keeper workflow (조직 .github는 repo-rule-keeper-run.yml 우선)
  keeper_raw=$(fetch_raw "$repo" "$br" ".github/workflows/repo-rule-keeper-run.yml")
  [ -z "$keeper_raw" ] && keeper_raw=$(fetch_raw "$repo" "$br" ".github/workflows/repo-rule-keeper.yml")
  if [ -z "$keeper_raw" ]; then
    keeper_col="FAIL(없음)"
    add_note FAIL "$repo" "repo-rule-keeper 워크플로 없음"
  elif printf '%s\n' "$keeper_raw" | grep -E '^[[:space:]]*uses:[[:space:]]*BOAZ-website/\.github/\.github/workflows/repo-rule-keeper(-private)?\.yml@v1[[:space:]]*(#.*)?$' >/dev/null; then
    keeper_col="PASS(@v1)"
    PASS_COUNT=$((PASS_COUNT + 1))
  elif printf '%s\n' "$keeper_raw" | grep -E '^[[:space:]]*uses:[[:space:]]*\./\.github/workflows/repo-rule-keeper\.yml[[:space:]]*(#.*)?$' >/dev/null; then
    keeper_col="PASS(로컬)"
    PASS_COUNT=$((PASS_COUNT + 1))
  else
    keeper_col="WARN(구버전)"
    add_note WARN "$repo" "repo-rule-keeper가 @v1을 부르지 않음"
  fi

  # 6. CODEOWNERS & PR template
  has_co=0
  has_pr=0
  path_exists "$repo" "$br" ".github/CODEOWNERS" && has_co=1
  if path_exists "$repo" "$br" ".github/PULL_REQUEST_TEMPLATE.md" || path_exists "$repo" "$br" ".github/pull_request_template.md"; then
    has_pr=1
  fi
  if [ "$has_co" -eq 1 ] && [ "$has_pr" -eq 1 ]; then
    tpl_col="PASS(2/2)"
    PASS_COUNT=$((PASS_COUNT + 1))
  else
    tpl_col="FAIL($((has_co + has_pr))/2)"
    [ "$has_co" -eq 0 ] && add_note FAIL "$repo" ".github/CODEOWNERS 없음"
    [ "$has_pr" -eq 0 ] && add_note FAIL "$repo" ".github/PULL_REQUEST_TEMPLATE.md 없음"
  fi

  printf '%-22s %-5s %-11s %-11s %-25s %-15s %-10s %-10s\n' \
    "$repo" "$br" "$agents_col" "$claude_col" "$blk_col" "$hook_col" "$keeper_col" "$tpl_col"
done

echo ""
echo "요약: PASS=${PASS_COUNT} WARN=${WARN_COUNT} FAIL=${FAIL_COUNT}"
if [ -n "$NOTES" ]; then
  echo ""
  echo "상세 항목:"
  printf '%s' "$NOTES"
fi

if [ "$STRICT" -eq 1 ] && [ "$FAIL_COUNT" -gt 0 ]; then
  exit 1
fi
exit 0
