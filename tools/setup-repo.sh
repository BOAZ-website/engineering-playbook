#!/usr/bin/env bash
# GitHub에서 만든 저장소를 조직 표준 환경으로 맞춤(conventions/repos.md "새 저장소 추가")
# 다시 실행하면 이미 된 것은 건너뛰고 이어서 함
#
# 사용: 저장소를 clone한 폴더 안에서
#   ../engineering-playbook/tools/setup-repo.sh
#   터미널이면 바꿀 것을 보여 준 뒤 "적용할까요? [y/N]"을 물음. 터미널이 아니면 확인만 함
#   -R 저장소 이름     생략하면 현재 폴더의 git origin에서 읽음
#   -b dev|main        기본 브랜치(기본 dev)
#   -j "<Project>"     이 저장소의 Project 기본값(AGENTS.md에 씀). 터미널에서 생략하면 목록에서 고름(Enter는 없음)
#   --apply            묻지 않고 적용
# 필요: gh(저장소 admin, workflow scope, 이슈 생성에는 project), jq, git
set -euo pipefail

ORG=BOAZ-website
REF_REPO=design-system   # 라벨 색·설명의 기준 저장소
ACTIONS_APP_ID=15368     # 필수 검사 출처(GitHub Actions)
ISSUE_PROJECT='서비스운영팀 업무'  # 파일 추가 이슈의 보드 Project 값
NO_DEFAULT='없음(판정 표로 판정)'
POLICY_NAME='docs-approve만 pull_request_target 허용'
TITLE='[Chore] 저장소 공통 환경 적용'
RRK=.github/workflows/repo-rule-keeper.yml

die() { echo "중단: $*" >&2; exit 1; }
usage() { sed -n '2,12p' "$0" | sed 's/^# \{0,1\}//'; }

REPO= BRANCH=dev BRANCH_SET= PROJECT= APPLY=0
ORIG=("$@")
while getopts "R:b:j:h-:" o; do
  case $o in
    R) REPO=$OPTARG ;; b) BRANCH=$OPTARG BRANCH_SET=1 ;; j) PROJECT=$OPTARG ;;
    h) usage; exit 0 ;;
    -) case $OPTARG in
         apply) APPLY=1 ;; help) usage; exit 0 ;;
         *) echo "알 수 없는 옵션: --$OPTARG" >&2; exit 2 ;;
       esac ;;
    *) echo "알 수 없는 옵션" >&2; exit 2 ;;
  esac
done
shift $((OPTIND - 1))
[ $# -eq 0 ] || die "알 수 없는 인자: $*"
TTY=0; if [ -t 0 ] && [ -t 1 ]; then TTY=1; fi

# 1. 확인
command -v gh >/dev/null || die "gh 필요"
[[ $(gh issue create --help 2>&1) == *--type* ]] || die "gh 2.80 이상 필요(이슈 생성에 씀). 아무것도 쓰지 않았음"
command -v jq >/dev/null || die "jq 필요"
command -v git >/dev/null || die "git 필요"
# 현재 폴더의 origin이 BOAZ-website 저장소면 그 이름
origin_name=
origin_url=$(git remote get-url origin 2>/dev/null || true)
url_re='^(https://([^/@]*@)?github\.com/|git@github\.com:|ssh://git@github\.com/)([^/]+)/([^/]+)/?$'
if [[ $origin_url =~ $url_re ]] && [ "$(tr '[:upper:]' '[:lower:]' <<<"${BASH_REMATCH[3]}")" = boaz-website ]; then
  origin_name=${BASH_REMATCH[4]%.git}
fi
if [ -z "$REPO" ]; then
  [ -n "$origin_url" ] || die "git 저장소 폴더가 아니거나 origin이 없음. clone한 폴더에서 실행하거나 -R 저장소 이름을 줌"
  [ -n "$origin_name" ] || die "origin이 $ORG 조직의 GitHub 저장소가 아님"
  REPO=$origin_name
fi
name_re='^[A-Za-z0-9._][A-Za-z0-9._-]{0,99}$'
[[ $REPO =~ $name_re && $REPO != . && $REPO != .. && $REPO != *.git ]] || die "저장소 이름 형식이 아님(영문·숫자·._-, -로 시작 불가): $REPO"
# 현재 폴더가 대상 저장소의 clone인지
LOCAL=0
[ "$(tr '[:upper:]' '[:lower:]' <<<"$origin_name")" != "$(tr '[:upper:]' '[:lower:]' <<<"$REPO")" ] || LOCAL=1
echo "대상: $ORG/$REPO"
case $BRANCH in dev|main) ;; *) die "-b는 dev 또는 main" ;; esac
SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd)

TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

# get <gh api 인자>: 결과를 R에 담음. 404면 1을 돌려주고, 그 밖의 오류는 "없음"으로 보지 않고 멈춤
# 명령 치환 안에서 부르지 않음(멈추지 않게 됨)
R=
get() {
  if R=$(gh api "$@" 2>"$TMP/err"); then return 0; fi
  grep -q 'HTTP 404' "$TMP/err" && return 1
  die "조회 실패(gh api $*): $(cat "$TMP/err")"
}
jqr() { jq -r "$@" <<<"$R"; }

# act "설명" 쓰기 명령...: "바꿀 것"에 적고 --apply일 때만 실행함
act() {
  local desc=$1
  shift
  change "$desc"
  [ "$APPLY" = 1 ] || return 0
  echo "적용: $desc"
  "$@" >/dev/null || die "적용 실패: ${desc}. 원인을 고친 뒤 같은 명령을 다시 실행"
}

CHANGE= DONE= HUMAN=
change() { CHANGE+="- $1"$'\n'; }
ok() { DONE+="- $1"$'\n'; }
human() { HUMAN+="- $1"$'\n'; }
get user || die "gh 로그인 계정을 확인하지 못함"
login=$(jqr .login)
# 워크플로 파일을 올리려면 workflow scope가 필요함. 토큰 종류에 따라 scope 머리글이 없음
scopes=$(gh api -i user 2>/dev/null | tr -d '\r' | sed -n 's/^[Xx]-[Oo][Aa]uth-[Ss]copes:[[:space:]]*//p' || true)
if [ -z "$scopes" ]; then
  human "gh 토큰의 scope를 확인할 수 없음. 워크플로 파일 쓰기 권한(workflow)이 있는지 확인"
elif ! grep -Eq '(^|, *)workflow(,|$)' <<<"$scopes"; then
  [ "$APPLY" = 0 ] || die "gh 토큰에 workflow scope가 없음. gh auth refresh -s workflow 뒤 다시 실행"
  human "적용 전에 gh auth refresh -s workflow (토큰에 workflow scope가 없음)"
fi

get "repos/$ORG/$REPO" || die "저장소가 없거나 볼 권한이 없음: $ORG/${REPO}. GitHub에서 먼저 만든 뒤 실행"
repo_json=$R
[ "$(jqr '.name|ascii_downcase')" = "$(tr '[:upper:]' '[:lower:]' <<<"$REPO")" ] || die "이름이 바뀐 저장소임. 현재 이름: $(jqr .name)"
REPO=$(jqr .name)
[ "$(jqr .permissions.admin)" = true ] || die "${login} 계정에 $ORG/$REPO admin 권한이 없음"
VIS=private; [ "$(jqr .private)" = true ] || VIS=public
def=$(jqr .default_branch)

# master 팀을 볼 수 없으면 권한 부여와 CODEOWNERS가 동작하지 않으므로 쓰기 전에 멈춤
get "orgs/$ORG/teams/master" || die "$ORG 조직의 master 팀을 볼 수 없음(조직 구성원·read:org 확인). 아무것도 쓰지 않았음"

EMPTY=0 commits=0
if ! commits=$(gh api "repos/$ORG/$REPO/commits?per_page=2" -q length 2>"$TMP/err"); then
  grep -q 'HTTP 409' "$TMP/err" || die "커밋 조회 실패: $(cat "$TMP/err")"
  EMPTY=1 commits=0
fi
HAS_DEV=0
if [ "$EMPTY" = 0 ] && get "repos/$ORG/$REPO/git/ref/heads/dev"; then HAS_DEV=1; fi

# 갓 만든 저장소(기본 main, repo-rule-keeper 호출 파일 없음)만 dev를 기본 브랜치로 바꿈
NEED_DEV=0
if [ "$def" != "$BRANCH" ]; then
  stop="$ORG/${REPO}의 기본 브랜치가 ${def}임(-b ${BRANCH}). 바꾸지 않고 멈춤. 지금 기본 브랜치를 그대로 쓰려면 -b ${def} 옵션으로 다시 실행"
  case $def in dev|main) ;; *) die "$ORG/${REPO}의 기본 브랜치가 ${def}임. dev나 main만 지원함. GitHub에서 기본 브랜치를 바꾼 뒤 다시 실행" ;; esac
  { [ "$def" = main ] && [ "$BRANCH" = dev ]; } || die "$stop"
  # 이미 쓰던 저장소의 기본 브랜치를 실수로 바꾸지 않게 -b dev를 직접 줘야 바꿈
  [ "$commits" -le 1 ] || [ -n "$BRANCH_SET" ] || die "커밋이 여러 개인 저장소의 기본 브랜치가 main임. dev를 만들어 기본 브랜치로 바꾸려면 -b dev, main을 그대로 쓰려면 -b main 옵션으로 다시 실행"
  if [ "$EMPTY" = 0 ]; then
    if get "repos/$ORG/$REPO/contents/$RRK?ref=main"; then die "$stop"; fi
    if [ "$HAS_DEV" = 1 ] && get "repos/$ORG/$REPO/contents/$RRK?ref=dev"; then die "$stop"; fi
  fi
  NEED_DEV=1
fi
# 파일을 읽을 브랜치(dev를 아직 안 만들었으면 지금의 기본 브랜치)
TREE_REF=$BRANCH
[ "$BRANCH" != dev ] || [ "$HAS_DEV" = 1 ] || TREE_REF=$def

mode='확인만(쓰지 않음)'; [ "$APPLY" = 0 ] || mode=적용
echo "$VIS 저장소, 기본 브랜치 ${BRANCH}, 방식: $mode"

open_pr= pr_sha= other_prs=0
if get --paginate "repos/$ORG/$REPO/pulls?state=open&per_page=100"; then
  other_prs=$(jqr 'map(select(.head.ref|test("^chore/[0-9]+-setup-harness$")|not))|length')
  open_pr=$(jqr --arg r "$ORG/$REPO" 'map(select((.head.ref|test("^chore/[0-9]+-setup-harness$")) and .head.repo.full_name==$r))[0].html_url // empty')
  pr_sha=$(jqr --arg u "$open_pr" 'map(select(.html_url==$u))[0].head.sha // empty')
  pr_base=$(jqr --arg u "$open_pr" 'map(select(.html_url==$u))[0].base.ref // empty')
  [ -z "$open_pr" ] || [ "$pr_base" = "$BRANCH" ] || die "열린 설정 PR의 대상 브랜치가 ${pr_base}임(이번 설정은 ${BRANCH}): ${open_pr}. PR의 대상 브랜치를 바꾸거나 PR을 닫은 뒤 다시 실행"
fi

# 2. 파일 확인(쓰기 전에 함). 조직 .github 저장소 v1의 견본 중 빠진 것만 PR로 넣음
paths='["README.md"]'
# 파일을 판정한 커밋. PR 커밋의 부모도 이 커밋이어야 함
BASE_SHA= hook_mode=
if [ "$EMPTY" = 0 ]; then
  get "repos/$ORG/$REPO/git/ref/heads/$TREE_REF" || die "브랜치를 찾지 못함: $TREE_REF"
  BASE_SHA=$(jqr .object.sha)
  get "repos/$ORG/$REPO/git/commits/$BASE_SHA" || die "커밋을 읽지 못함: $BASE_SHA"
  get "repos/$ORG/$REPO/git/trees/$(jqr .tree.sha)?recursive=1" || die "파일 목록을 읽지 못함: $TREE_REF"
  [ "$(jqr .truncated)" = false ] || die "파일 목록이 잘려 와 빠진 파일을 판단할 수 없음"
  paths=$(jqr -c '[.tree[] | select(.type!="tree") | .path]')
  hook_mode=$(jqr '[.tree[] | select(.path==".githooks/commit-msg") | .mode][0] // empty')
fi
# found <경로>...: 처음으로 있는 경로를 실제 이름으로 출력(대소문자를 가리지 않음). 앞에 적은 위치가 우선
found() {
  local p a
  for p in "$@"; do
    a=$(jq -r --arg p "$p" 'map(select(ascii_downcase == ($p|ascii_downcase)))[0] // empty' <<<"$paths")
    [ -z "$a" ] || { echo "$a"; return 0; }
  done
  return 1
}
has() { found "$@" >/dev/null; }
# tpl <.github 저장소의 견본 경로> <출력 파일>
tpl() {
  gh api -H 'Accept: application/vnd.github.raw+json' "repos/$ORG/.github/contents/$1?ref=v1" >"$2" 2>"$TMP/err" || die "견본 조회 실패: $1 ($(cat "$TMP/err"))"
  [ -s "$2" ] || die "견본이 비어 있음: $1"
}
tpl templates/AGENTS.md "$TMP/t.agents"
tpl templates/CLAUDE.md "$TMP/t.claude"
tpl templates/PULL_REQUEST_TEMPLATE.md "$TMP/t.pr"
# 채울 자리는 견본에 있는 문구와 같은 것만 찾음(채운 뒤의 `<그룹>` 같은 표현은 제외)
placeholders=$(cat "$TMP/t.agents" "$TMP/t.pr" | jq -Rs '[scan("<(?!!)[^<>\n]*[가-힣][^<>\n]*>")] + ["저장소별 항목으로 바꿈"] | unique')
blanks() { # blanks <저장소 경로> <내용 파일>
  local line
  while IFS= read -r line; do
    human "채울 곳: $1 $line"
  done < <(jq -Rr --argjson p "$placeholders" '. as $l | select(any($p[]; . as $x | $l | contains($x))) | "\(input_line_number)행: \($l)"' "$2")
}
# 이미 있는 파일 확인. 표준과 다르면 사람이 할 일에 적고 1을 돌려줌
check_existing() {
  get -H 'Accept: application/vnd.github.raw+json' "repos/$ORG/$REPO/contents/$1?ref=$BASE_SHA" || return 0
  printf '%s\n' "$R" >"$TMP/cur"
  blanks "$1" "$TMP/cur"
  case $(tr '[:upper:]' '[:lower:]' <<<"$1") in
    agents.md)
      [ "$REPO" = engineering-playbook ] && return 0
      [ "$(grep -c '^<!-- playbook-block:start ' "$TMP/cur")" = 2 ] && [ "$(grep -c '^<!-- playbook-block:end -->' "$TMP/cur")" = 2 ] && return 0
      human "AGENTS.md에 공통 블록 표식 2쌍이 없음. 조직 .github 저장소 templates/AGENTS.md의 블록을 넣음" ;;
    claude.md)
      [ "$(tr -d '\r' <"$TMP/cur" | sed '/^[[:space:]]*$/d')" = "$(tr -d '\r' <"$TMP/t.claude" | sed '/^[[:space:]]*$/d')" ] && return 0
      human "CLAUDE.md가 견본(@AGENTS.md)과 다름. 내용을 AGENTS.md로 옮기고 견본대로 맞춤" ;;
    *codeowners)
      grep -Eq "^/?\.github/workflows/[[:space:]].*@$ORG/master" "$TMP/cur" && return 0
      human "$1에 워크플로의 master 팀 줄이 없음. .github/workflows/의 code owner가 의도한 팀인지 확인(뒤 줄이 우선하므로 견본 줄을 그대로 덧붙이면 소유자가 바뀜)" ;;
    *) return 0 ;;
  esac
  return 1
}

MISSING=0
: >"$TMP/add.tsv"
: >"$TMP/files.txt"
# add <저장소 경로> <.github 저장소의 견본 경로> <mode>
add() {
  local out=$TMP/tpl.$MISSING
  tpl "$2" "$out"
  if [ "$VIS" = private ] && [ "$1" = "$RRK" ]; then
    sed 's|/repo-rule-keeper\.yml@v1|/repo-rule-keeper-private.yml@v1|' "$out" >"$out.p" && mv "$out.p" "$out"
    grep -q 'repo-rule-keeper-private\.yml@v1' "$out" || die "비공개용 호출로 바꾸지 못함. 견본 확인: $2"
  fi
  printf '%s\t%s\t%s\n' "$1" "$3" "$out" >>"$TMP/add.tsv"
  echo "$1" >>"$TMP/files.txt"
  MISSING=$((MISSING + 1))
}
# want <저장소 경로> <견본 경로> [mode] [같은 역할의 다른 위치...]
want() {
  local dest=$1 src=$2 mode=${3:-100644} cur
  shift $(($# < 3 ? $# : 3))
  if cur=$(found "$dest" "$@"); then
    if check_existing "$cur"; then ok "파일 있음: $cur"; fi
  else
    add "$dest" "$src" "$mode"
  fi
}

want AGENTS.md templates/AGENTS.md
want CLAUDE.md templates/CLAUDE.md
if has lefthook.yml lefthook.yaml .lefthook.yml .lefthook.yaml; then
  human "lefthook 저장소: .githooks는 넣지 않음. commit-msg 설정이 있는지 확인(conventions/repos.md \"새 저장소 추가\")"
else
  want .githooks/commit-msg templates/githooks/commit-msg 100755
  [ "$hook_mode" != 100644 ] || human ".githooks/commit-msg에 실행 권한이 없어 훅이 실행되지 않음. git update-index --chmod=+x .githooks/commit-msg 뒤 커밋"
fi
# PR 템플릿이 있는지는 harness-sync.js와 같은 기준(루트·.github·docs, 확장자 무관, 폴더 포함)으로 판정함
pr_tpl=$(jq -r 'map(select(test("^(\\.github/|docs/)?pull_request_template(\\.[a-z]+$|/.|$)"; "i")))[0] // empty' <<<"$paths")
if [ -n "$pr_tpl" ]; then
  if check_existing "$pr_tpl"; then ok "파일 있음: $pr_tpl"; fi
else
  add .github/PULL_REQUEST_TEMPLATE.md templates/PULL_REQUEST_TEMPLATE.md 100644
fi
want .github/CODEOWNERS templates/CODEOWNERS 100644 CODEOWNERS docs/CODEOWNERS
want "$RRK" workflow-templates/repo-rule-keeper.yml
want .github/workflows/repo-rule-keeper-issue.yml workflow-templates/repo-rule-keeper-issue.yml
[ "$VIS" != public ] || want .github/workflows/docs-approve.yml workflow-templates/docs-approve.yml

# 3. 이 저장소의 Project 기본값을 정하고 AGENTS.md에서 아는 빈칸을 채움
# 보드의 Project 값 목록(project scope 필요)
board_projects() {
  gh api graphql -f query='query{organization(login:"BOAZ-website"){projectV2(number:1){field(name:"Project"){... on ProjectV2SingleSelectField{options{name}}}}}}' \
    --jq '.data.organization.projectV2.field.options[].name' 2>"$TMP/err"
}
# 파일 PR의 이슈를 만들 수 있는지 쓰기 전에 확인함. 적용 중이면 멈춤
if [ "$MISSING" -gt 0 ] && [ -z "$open_pr" ]; then
  problem=
  if ! projects=$(board_projects); then
    problem="보드의 Project 값을 읽지 못함(gh auth refresh -s project): $(cat "$TMP/err")"
  elif ! grep -Fxq -- "$ISSUE_PROJECT" <<<"$projects"; then
    problem="보드의 Project 값에 '${ISSUE_PROJECT}'가 없음(파일 PR의 이슈에 씀)"
  elif [ -n "$PROJECT" ] && [ "$PROJECT" != "$NO_DEFAULT" ] && ! grep -Fxq -- "$PROJECT" <<<"$projects"; then
    problem="-j 값 '${PROJECT}'가 보드의 Project 목록에 없음"
  fi
  if [ -n "$problem" ]; then
    [ "$APPLY" = 0 ] || die "${problem}. 아무것도 쓰지 않았음"
    human "$problem"
  fi
fi

PICKED=
pick_project() {
  local projects n
  projects=$(board_projects) || die "보드의 Project 값을 읽지 못함(gh auth refresh -s project): $(cat "$TMP/err")"
  echo "이 저장소의 Project 기본값을 고름(AGENTS.md에 적음. Enter는 ${NO_DEFAULT}):"
  awk '{printf "  %d) %s\n", NR, $0}' <<<"$projects"
  printf '번호: '
  read -r n || n=
  if [ -z "$n" ]; then
    PROJECT=$NO_DEFAULT
  else
    [[ $n =~ ^[1-9][0-9]*$ ]] && PROJECT=$(sed -n "${n}p" <<<"$projects")
    [ -n "$PROJECT" ] || die "목록에 없는 번호. 아무것도 쓰지 않았음"
  fi
  PICKED=1
}
if [ -z "$PROJECT" ] && [ -z "$open_pr" ] && grep -qx AGENTS.md "$TMP/files.txt"; then
  if [ "$TTY" = 1 ]; then pick_project; fi
fi
[ -n "$PROJECT" ] || PROJECT=$NO_DEFAULT

# 견본 AGENTS.md의 빈칸 중 아는 값을 채움. 공통 블록은 Project 기본값 줄만 바뀌어 harness-sync.js 비교를 통과함
fill_agents() {
  local hook='`commit-msg`' drop='//'
  if has lefthook.yml lefthook.yaml .lefthook.yml .lefthook.yaml; then
    hook='lefthook `commit-msg`' drop='- 커밋 훅(lefthook을 쓰면 이 줄을 지운다'
  fi
  jq -Rsj --arg br "\`$BRANCH\`" --arg hook "$hook" --arg project "$PROJECT" --arg drop "$drop" '
    def sub_text($a; $b): split($a) | join($b);
    sub_text("`<dev 또는 main>`"; $br)
    | sub_text("<`commit-msg` 또는 lefthook `commit-msg`>"; $hook)
    | sub_text("`<저장소 Project 기본값 또는 없음(판정 표로 판정)>`"; $project)
    | split("\n") | map(select(startswith($drop) | not)) | join("\n")' "$1" >"$1.filled"
  mv "$1.filled" "$1"
}
# 파일 추가 PR이 열려 있으면 견본이 아니라 PR 브랜치의 파일로 빠진 것과 채울 곳을 찾음
pr_paths='[]' ABSENT=
if [ -n "$open_pr" ] && [ "$MISSING" -gt 0 ]; then
  get "repos/$ORG/$REPO/git/commits/$pr_sha" || die "PR 커밋을 읽지 못함: $pr_sha"
  get "repos/$ORG/$REPO/git/trees/$(jqr .tree.sha)?recursive=1" || die "PR의 파일 목록을 읽지 못함"
  pr_paths=$(jqr -c '[.tree[] | select(.type!="tree") | .path | ascii_downcase]')
fi
: >"$TMP/tree.jsonl"
while IFS=$'\t' read -r dest mode out; do
  if [ -n "$open_pr" ]; then
    if jq -e --arg p "$dest" 'index($p|ascii_downcase)' <<<"$pr_paths" >/dev/null; then
      get -H 'Accept: application/vnd.github.raw+json' "repos/$ORG/$REPO/contents/$dest?ref=$pr_sha" || die "PR의 파일을 읽지 못함: $dest"
      printf '%s\n' "$R" >"$TMP/cur"
      blanks "$dest" "$TMP/cur"
    else
      ABSENT+=" $dest"
    fi
    continue
  fi
  if [ "$dest" = AGENTS.md ]; then
    fill_agents "$out"
    human "AGENTS.md의 Project 기본값: ${PROJECT}. 다르면 PR에서 고침(줄 앞부분은 바꾸지 않음)"
  fi
  jq -n --arg p "$dest" --arg m "$mode" --rawfile c "$out" '{path: $p, mode: $m, type: "blob", content: $c}' >>"$TMP/tree.jsonl"
  blanks "$dest" "$out"
done <"$TMP/add.tsv"

# 4. 첫 커밋, 기본 브랜치, 설정
create_readme() {
  gh api -X PUT "repos/$ORG/$REPO/contents/README.md" -f message='chore: 저장소 초기화' \
    -f content="$(jq -rn --arg s "# $REPO" '($s + "\n") | @base64')" -q .commit.sha >"$TMP/readme.sha"
}
create_dev() {
  local sha= i
  if [ "$HAS_DEV" = 0 ]; then
    # 첫 커밋 직후에는 브랜치가 잠시 조회되지 않을 수 있음
    for i in 1 2 3 4 5; do
      sha=$(gh api "repos/$ORG/$REPO/git/ref/heads/$def" -q .object.sha 2>"$TMP/err") && break
      sha=
      grep -Eq 'HTTP (404|409)' "$TMP/err" || die "조회 실패: $(cat "$TMP/err")"
      sleep 2
    done
    [ -n "$sha" ] || die "첫 브랜치를 찾지 못함: ${def}. 잠시 뒤 같은 명령을 다시 실행"
    # act 안에서는 set -e가 적용되지 않아 앞 호출의 실패를 직접 돌려줌
    gh api -X POST "repos/$ORG/$REPO/git/refs" -f ref=refs/heads/dev -f sha="$sha" || return 1
  fi
  gh api -X PATCH "repos/$ORG/$REPO" -f default_branch=dev
}
ok "저장소 있음($VIS)"
[ "$EMPTY" = 0 ] || act "커밋이 없어 README.md 첫 커밋 생성" create_readme
# 이 실행에서 만든 첫 커밋이 파일 PR의 부모임
[ ! -s "$TMP/readme.sha" ] || BASE_SHA=$(cat "$TMP/readme.sha")
if [ "$NEED_DEV" = 0 ]; then
  ok "기본 브랜치 $BRANCH"
elif [ "$HAS_DEV" = 1 ]; then
  act "기본 브랜치를 dev로 바꿈" create_dev
else
  act "dev 브랜치를 만들고 기본 브랜치로 지정" create_dev
fi

if jq -e '.allow_merge_commit==true and .allow_squash_merge==false and .allow_rebase_merge==false and .delete_branch_on_merge==true' <<<"$repo_json" >/dev/null; then
  ok "머지 방식(merge commit만), 머지 후 브랜치 삭제"
else
  warn=
  if [ "$commits" -gt 1 ] && jq -e '.allow_squash_merge or .allow_rebase_merge' <<<"$repo_json" >/dev/null; then
    warn=" - 주의: 이미 쓰던 저장소라, 바꾸면 squash·rebase 머지를 쓸 수 없음"
  fi
  act "머지 방식을 merge commit만 허용, 머지 후 브랜치 자동 삭제${warn}" \
    gh api -X PATCH "repos/$ORG/$REPO" -F allow_merge_commit=true -F allow_squash_merge=false -F allow_rebase_merge=false -F delete_branch_on_merge=true
fi

perm='{}'
if get "repos/$ORG/$REPO/actions/permissions/workflow"; then perm=$R; fi
if jq -e '.default_workflow_permissions=="read" and .can_approve_pull_request_reviews==false' <<<"$perm" >/dev/null; then
  ok "Actions 기본 권한 읽기 전용, Actions의 PR 승인 끔"
else
  warn=
  if [ "$commits" -gt 1 ]; then
    if jq -e '.default_workflow_permissions=="write"' <<<"$perm" >/dev/null; then
      warn+=" - 주의: 이미 쓰던 저장소라, permissions를 적지 않은 워크플로는 쓰기가 실패할 수 있음"
    fi
    if jq -e '.can_approve_pull_request_reviews==true' <<<"$perm" >/dev/null; then
      warn+=" - 주의: 기본 토큰으로 PR을 만들거나 승인하는 워크플로는 실패함"
    fi
  fi
  act "Actions 기본 권한 읽기 전용, Actions의 PR 승인 끔${warn}" \
    gh api -X PUT "repos/$ORG/$REPO/actions/permissions/workflow" -f default_workflow_permissions=read -F can_approve_pull_request_reviews=false
fi

if get -H 'Accept: application/vnd.github.v3.repository+json' "orgs/$ORG/teams/master/repos/$ORG/$REPO" && [ "$(jqr .permissions.push)" = true ]; then
  ok "master 팀 push 이상"
else
  act "master 팀에 push 권한" gh api -X PUT "orgs/$ORG/teams/master/repos/$ORG/$REPO" -f permission=push
fi

# 5. 라벨
get --paginate "repos/$ORG/$REF_REPO/labels?per_page=100" || die "기준 라벨을 읽지 못함: $REF_REPO"
want_labels=$(jq -c '["⭐️ FEAT","🐛 FIX","🚑 HOTFIX","✏️ DOCS","🛠️ REFACTOR","🧁 STYLE","🔎 TEST","🚀 RELEASE","🧹 CHORE","🧩 HARNESS"] as $names
  | [ .[] | select(.name as $n | $names | index($n)) | {name, color, description} ]
  | if length == ($names|length) then . else error("기준 저장소에 없는 라벨이 있음") end' <<<"$R")
have_labels='[]'
if get --paginate "repos/$ORG/$REPO/labels?per_page=100"; then have_labels=$R; fi

label_count=0
while IFS= read -r l; do
  name=$(jq -r .name <<<"$l")
  state=$(jq -r --argjson w "$l" 'def k: [(.color|ascii_downcase), (.description//"")];
    [.[] | select((.name|ascii_downcase) == ($w.name|ascii_downcase))] | if length==0 then "none" elif (.[0]|k) == ($w|k) then "same" else "diff" end' <<<"$have_labels")
  case $state in
    same) label_count=$((label_count + 1)) ;;
    diff) human "라벨 ${name}의 색이나 설명이 기준(${REF_REPO})과 다름. 덮어쓰지 않으므로 확인" ;;
    none) act "라벨 생성: $name" gh api -X POST "repos/$ORG/$REPO/labels" \
            -f name="$name" -f color="$(jq -r .color <<<"$l")" -f description="$(jq -r .description <<<"$l")" ;;
  esac
done < <(jq -c '.[]' <<<"$want_labels")
[ "$label_count" -eq 0 ] || ok "라벨 ${label_count}개가 기준과 같음"

default_names='["bug","documentation","duplicate","enhancement","good first issue","help wanted","invalid","question","wontfix"]'
defaults=$(jq -r --argjson d "$default_names" '.[] | select(.name as $n | $d | index($n)) | .name' <<<"$have_labels")
[ -n "$defaults" ] || ok "GitHub 기본 라벨 없음"
while IFS= read -r name; do
  [ -n "$name" ] || continue
  get -X GET "repos/$ORG/$REPO/issues" -f labels="$name" -f state=all -f per_page=1 || die "라벨 사용 여부를 조회하지 못함: $name"
  if [ "$(jqr length)" = 0 ]; then
    act "GitHub 기본 라벨 삭제: $name" gh api -X DELETE "repos/$ORG/$REPO/labels/$(jq -rn --arg n "$name" '$n|@uri')"
  else
    human "GitHub 기본 라벨 ${name}은 이슈·PR에 쓰여 남김. 작업 종류 라벨로 바꾼 뒤 삭제"
  fi
done <<<"$defaults"

# 6. 보안
if get "repos/$ORG/$REPO/vulnerability-alerts"; then
  ok "Dependabot 알림"
else
  act "Dependabot 알림 켬" gh api -X PUT "repos/$ORG/$REPO/vulnerability-alerts"
fi
if get "repos/$ORG/$REPO/automated-security-fixes" && [ "$(jqr .enabled)" = true ]; then
  ok "Dependabot 보안 업데이트"
else
  act "Dependabot 보안 업데이트 켬" gh api -X PUT "repos/$ORG/$REPO/automated-security-fixes"
fi
if [ "$VIS" = public ]; then
  if jq -e '.security_and_analysis | .secret_scanning.status=="enabled" and .secret_scanning_push_protection.status=="enabled"' <<<"$repo_json" >/dev/null; then
    ok "secret scanning, push protection"
  else
    act "secret scanning, push protection 켬" gh api -X PATCH "repos/$ORG/$REPO" \
      -f 'security_and_analysis[secret_scanning][status]=enabled' -f 'security_and_analysis[secret_scanning_push_protection][status]=enabled'
  fi
  if get "repos/$ORG/$REPO/code-scanning/default-setup" && [ "$(jqr .state)" = configured ]; then
    ok "CodeQL 기본 설정"
  else
    change "CodeQL 기본 설정 켬"
    # 분석할 코드가 없으면 거절될 수 있어 실패해도 이어서 진행함
    if [ "$APPLY" = 1 ]; then
      echo "적용: CodeQL 기본 설정 켬"
      gh api -X PATCH "repos/$ORG/$REPO/code-scanning/default-setup" -f state=configured >/dev/null ||
        human "CodeQL 기본 설정을 켜지 못함. 코드를 넣은 뒤 다시 실행"
    fi
  fi
else
  ok "비공개: secret scanning·push protection·CodeQL은 대상 아님"
fi

# 7. Actions 정책(공개 저장소만)
if [ "$VIS" = public ]; then
  policy=$(jq -n --arg n "$POLICY_NAME" '{name: $n, enforcement: "active",
    conditions: {workflow_path: {include: [".github/workflows/docs-approve.yml"], exclude: []}},
    rules: [{type: "restrict_action_events", parameters: {allowed_events: ["pull_request_target"]}}]}')
  policies='[]'
  if get "repos/$ORG/$REPO/actions/policies"; then policies=$(jqr '.policies // []'); fi
  pid=$(jq -r --arg n "$POLICY_NAME" 'map(select(.name==$n))[0].id // empty' <<<"$policies")
  if [ -n "$pid" ]; then
    get "repos/$ORG/$REPO/actions/policies/$pid" || die "Actions 정책을 읽지 못함: $pid"
    if jq -e --argjson w "$policy" '[.enforcement,.conditions,.rules] == ($w|[.enforcement,.conditions,.rules])' <<<"$R" >/dev/null; then
      ok "Actions 정책: $POLICY_NAME"
    else
      human "Actions 정책 '${POLICY_NAME}'의 값이 표준과 다름. 고치지 않으므로 Settings > Actions > Policies에서 확인"
    fi
  elif [ "$(jq length <<<"$policies")" = 0 ]; then
    printf '%s\n' "$policy" >"$TMP/policy.json"
    act "Actions 정책 생성: $POLICY_NAME" gh api -X POST "repos/$ORG/$REPO/actions/policies" --input "$TMP/policy.json"
  else
    human "다른 이름의 Actions 정책이 있어 만들지 않음. docs-approve.yml이 pull_request_target으로 실행되는지 확인"
  fi
fi

# 다시 실행할 명령에 붙일 수 있게 따옴표를 씌움
quote() {
  if [[ $1 =~ ^[A-Za-z0-9_./=,-]+$ ]]; then printf '%s' "$1"; else printf "'%s'" "$(sed "s/'/'\\\\''/g" <<<"$1")"; fi
}
PR_URL=$open_pr
# 만든 이슈의 빈 값을 다시 지정하는 명령(그대로 실행할 수 있게 모든 값을 넣음)
resume_cmd() {
  printf "%s -R %s -t '%s' -P Medium -j '%s' -r %s" "$(quote "$SCRIPT_DIR/new-issue.sh")" "$REPO" "$TITLE" "$ISSUE_PROJECT" "$1"
}
issue_num() { grep -oE "github\.com/$ORG/$REPO/issues/[0-9]+" <<<"$1" | tail -n1 | sed 's|.*/||' || true; }

open_files_pr() {
  local num url head head_sha base_tree tree commit body
  get "repos/$ORG/$REPO/git/ref/heads/$BRANCH" || die "브랜치를 찾지 못함: $BRANCH"
  [ "$(jqr .object.sha)" = "$BASE_SHA" ] || die "${BRANCH} 브랜치가 파일을 확인한 뒤 바뀜. 같은 명령을 다시 실행"
  num=
  get --paginate "repos/$ORG/$REPO/issues?state=open&per_page=100" || die "이슈 목록을 읽지 못함"
  num=$(jqr --arg t "$TITLE" 'map(select(.title==$t and .pull_request==null))[0].number // empty')
  if [ -z "$num" ]; then
    { printf '### ✨ 작업 내용\n\n조직 .github 저장소 v1 견본에서 빠진 하네스 파일을 넣음\n\n'
      printf '### ✅ 작업 상세 내용(check-list)\n\n- [ ] 빠진 파일 추가\n- [ ] 저장소별 자리 표시를 채움\n\n### 📎 참고\n\n'
      sed 's/^/- /' "$TMP/files.txt"; } >"$TMP/issue.md"
    if ! url=$("$SCRIPT_DIR/new-issue.sh" -R "$REPO" -t "$TITLE" -P Medium -j "$ISSUE_PROJECT" -b "$TMP/issue.md"); then
      num=$(issue_num "$url")
      [ -z "$num" ] || die "이슈 #${num}는 만들었으나 값 지정에 실패함. $(resume_cmd "$num") 실행 뒤 같은 명령을 다시 실행"
      die "이슈 생성 실패. 원인을 고친 뒤 같은 명령을 다시 실행"
    fi
    num=$(issue_num "$url")
    [ -n "$num" ] || die "만든 이슈 번호를 알 수 없음"
  else
    echo "열린 이슈를 이어서 씀: #${num}. 보드·Priority가 비었으면 $(resume_cmd "$num")"
  fi

  head=chore/$num-setup-harness
  get "repos/$ORG/$REPO/git/commits/$BASE_SHA" || die "커밋을 읽지 못함: $BASE_SHA"
  base_tree=$(jqr .tree.sha)
  jq -s --arg b "$base_tree" '{base_tree: $b, tree: .}' "$TMP/tree.jsonl" >"$TMP/body.json"
  # 트리는 내용이 같으면 SHA가 같음. 남은 브랜치와 지금 계획을 비교하는 데도 씀
  tree=$(gh api -X POST "repos/$ORG/$REPO/git/trees" --input "$TMP/body.json" -q .sha)
  if get "repos/$ORG/$REPO/git/ref/heads/$head"; then
    head_sha=$(jqr .object.sha)
    get "repos/$ORG/$REPO/git/commits/$head_sha" || die "커밋을 읽지 못함: $head_sha"
    [ "$(jqr '[.parents[].sha]|join(" ")') $(jqr .tree.sha)" = "$BASE_SHA $tree" ] ||
      die "PR 없이 남은 ${head} 브랜치의 내용이 지금 계획과 다름. 브랜치를 확인해 지운 뒤 다시 실행(앞 실행에서 Project 기본값을 골랐으면 같은 -j 값을 줌)"
  else
    commit=$(gh api -X POST "repos/$ORG/$REPO/git/commits" -f message="chore: 저장소 공통 하네스 파일 추가 (#$num)" \
      -f tree="$tree" -f "parents[]=$BASE_SHA" -q .sha)
    gh api -X POST "repos/$ORG/$REPO/git/refs" -f ref="refs/heads/$head" -f sha="$commit" >/dev/null
  fi

  body=$TMP/pr.md
  {
    printf '## 💡 개요\n\n* Issue Number: Closes #%s\n\n## 🪐 주요 변경 사항\n' "$num"
    sed 's/^/- /' "$TMP/files.txt"
    printf '\n## ✅ 상세 내용\n- 조직 .github 저장소 v1 견본에서 빠진 파일만 추가함. 있던 파일은 고치지 않음\n\n## 🔍 확인\n\n'
    printf -- '- [ ] Closes 1개로 이슈를 연결했다\n- [ ] Assignee(작성자)와 Reviewer(작성자가 아닌 사람)를 지정했다\n'
    printf -- '- [ ] 연결된 이슈의 체크리스트를 모두 체크했다(일부만 처리했다면 남은 일을 하위 이슈로 나눴다)\n\n'
    printf '## 🧩 저장소별 확인\n\n- 해당 없음\n'
  } >"$body"
  PR_URL=$(gh pr create -R "$ORG/$REPO" --base "$BRANCH" --head "$head" --title "$TITLE" --body-file "$body" --assignee @me)
  echo "PR: $PR_URL"
}

if [ "$MISSING" -gt 0 ]; then
  files=$(paste -sd ' ' "$TMP/files.txt")
  if [ -n "$open_pr" ]; then
    ok "파일 추가 PR이 열려 있음: $open_pr"
    [ -z "$ABSENT" ] || human "PR에 없는 파일은 머지 뒤 실행에서 추가:$ABSENT"
  else
    change "빠진 파일 ${MISSING}개를 이슈·PR로 추가: $files"
    if [ "$APPLY" = 1 ]; then
      echo "적용: 이슈와 PR 생성"
      open_files_pr
    fi
  fi
fi

# 8. 룰셋(공개 저장소만). 호출 파일은 PR에 담긴 것으로 실행되므로 파일 PR을 올린 직후에 만듦
# ruleset <이름> <대상 ref> <브랜치> <repo-rule-keeper 검사 이름> <브랜치에 호출 파일이 있으면 1>
ruleset() {
  local name=$1 ref=$2 br=$3 rrk=$4 present=$5 want_json id out warn=
  want_json=$(jq -n --arg n "$name" --arg ref "$ref" --arg rrk "$rrk" --argjson app "$ACTIONS_APP_ID" '{
    name: $n, target: "branch", enforcement: "active", bypass_actors: [],
    conditions: {ref_name: {include: [$ref], exclude: []}},
    rules: [{type: "deletion"}, {type: "non_fast_forward"},
      {type: "pull_request", parameters: {required_approving_review_count: 1, dismiss_stale_reviews_on_push: true,
        require_code_owner_review: true, require_last_push_approval: false, required_review_thread_resolution: true,
        require_extra_approval_for_unattributed_changes: true, allowed_merge_methods: ["merge"]}},
      {type: "required_status_checks", parameters: {strict_required_status_checks_policy: false, do_not_enforce_on_create: false,
        required_status_checks: [{context: $rrk, integration_id: $app}]}}]}')
  id=$(jq -r --arg n "$name" 'map(select(.name==$n and .source_type=="Repository"))[0].id // empty' <<<"$rulesets")
  if [ -n "$id" ]; then
    get "repos/$ORG/$REPO/rulesets/$id" || die "룰셋을 읽지 못함: $id"
    # 표준과 다른 점만 적고 고치지 않음. 표준에 없는 추가 필수 검사는 참고로만 적음
    out=$(jq -r --argjson w "$want_json" '
      def flat: {enforcement, include: (.conditions.ref_name.include|sort), exclude: (.conditions.ref_name.exclude // []),
          bypass: ((.bypass_actors // [])|length)}
        + (reduce .rules[] as $r ({}; .["rule." + $r.type] = true
            | if $r.type == "pull_request" then . + ($r.parameters | {required_approving_review_count, dismiss_stale_reviews_on_push,
                require_code_owner_review, require_last_push_approval, required_review_thread_resolution,
                require_extra_approval_for_unattributed_changes, allowed_merge_methods})
              elif $r.type == "required_status_checks" then .strict = $r.parameters.strict_required_status_checks_policy
                | .do_not_enforce_on_create = ($r.parameters.do_not_enforce_on_create // false)
              else . end));
      def checks: [.rules[] | select(.type=="required_status_checks") | .parameters.required_status_checks[] | {context, integration_id}];
      (flat) as $h | ($w|flat) as $e
      | ( (($h + $e)|keys[]) as $k | select($h[$k] != $e[$k]) | "diff\t\($k): 표준 \($e[$k]|tojson), 실제 \($h[$k]|tojson)" ),
        ( (($w|checks) - checks)[] | "diff\t필수 검사 없음(또는 출처 다름): \(.context)" ),
        ( (checks|map(.context)) - ($w|checks|map(.context)) | select(length>0) | "extra\t\(join(", "))" )' <<<"$R")
    if grep -q '^diff' <<<"$out"; then
      human "룰셋 '${name}': 표준과 다름(고치지 않음). $(sed -n 's/^diff	//p' <<<"$out" | paste -sd ';' -)"
    else
      ok "룰셋 '${name}'$(sed -n 's/^extra	\(.*\)/(추가 필수 검사: \1)/p' <<<"$out")"
    fi
  elif [ -n "$other_rulesets" ]; then
    human "룰셋 '${name}': 다른 이름의 브랜치 룰셋이 있어 만들지 않음(${other_rulesets}). 그 룰셋이 ${br}을 표준대로 보호하는지 확인"
  else
    # 이미 쓰던 저장소는 호출 파일이 없는 PR이 필수 검사에 막히므로 함께 알림
    if [ "$present" != 1 ] && { [ "$commits" -gt 1 ] || [ "$other_prs" -gt 0 ]; }; then
      warn=" - 주의: ${br}에 호출 파일이 없는 기존 저장소라, 만들면 진행 중인 PR이 호출 파일을 받기 전까지 막힘"
    fi
    printf '%s\n' "$want_json" >"$TMP/ruleset.json"
    act "룰셋 생성: ${name}(필수 검사: $(jq -r '[.rules[]|.parameters.required_status_checks//empty|.[].context]|join(", ")' <<<"$want_json"))${warn}" \
      gh api -X POST "repos/$ORG/$REPO/rulesets" --input "$TMP/ruleset.json"
  fi
}

if [ "$VIS" = public ]; then
  rulesets='[]'
  if get "repos/$ORG/$REPO/rulesets?per_page=100&includes_parents=false"; then rulesets=$R; fi
  other_rulesets=$(jq -r '[.[] | select(.source_type=="Repository" and (.target // "branch")=="branch" and .name!="dev 보호" and .name!="main 보호") | .name] | join(", ")' <<<"$rulesets")
  present=0; if has "$RRK"; then present=1; fi
  if [ "$BRANCH" = dev ]; then
    ruleset 'dev 보호' '~DEFAULT_BRANCH' dev repo-rule-keeper "$present"
    present=0; if get "repos/$ORG/$REPO/contents/$RRK?ref=main"; then present=1; fi
    ruleset 'main 보호' refs/heads/main main 'repo-rule-keeper (main)' "$present"
  else
    ruleset 'main 보호' '~DEFAULT_BRANCH' main repo-rule-keeper "$present"
  fi
else
  human "비공개 저장소는 무료 요금제라 룰셋을 만들 수 없음(conventions/repos.md \"룰셋 표준\")"
fi

# 9. 현재 폴더의 커밋 훅
if has lefthook.yml lefthook.yaml .lefthook.yml .lefthook.yaml; then
  human "lefthook 저장소: core.hooksPath를 바꾸지 않음. 패키지를 설치하면 훅이 켜짐"
elif [ "$LOCAL" = 0 ]; then
  human "clone한 폴더에서 git config core.hooksPath .githooks 실행"
else
  hooks=$(git config --get core.hooksPath || true)
  case $hooks in
    .githooks) ok "현재 폴더의 core.hooksPath=.githooks" ;;
    '') act "현재 폴더에 git config core.hooksPath .githooks" git config core.hooksPath .githooks ;;
    *) human "core.hooksPath가 이미 ${hooks}임. 바꾸지 않으므로 .githooks/commit-msg가 실행되는지 확인" ;;
  esac
fi

# 10. 사람이 할 일. OPT는 해당할 때만 하는 일
OPT=
opt() { OPT+="- $1"$'\n'; }
apps='ganadi-harnessbot(하네스 동기화)'
# 비공개 저장소는 승인을 강제하는 룰셋이 없어 승인 봇을 두지 않음(conventions/repos.md "룰셋 표준")
[ "$VIS" != public ] || apps="$apps, doguri-approvebot(문서 PR 봇 승인)"
human "기수 팀 권한 부여(리뷰어에게 쓰기 권한이 있어야 승인으로 인정됨)"
human "조직 Owner: 앱 설치 대상에 저장소 추가 - $apps"
if [ "$VIS" = public ]; then
  human "doguri-approvebot 신뢰 정책(앱 하나에 최대 10개이니 남은 수를 앱 설정에서 확인): 저장소 $ORG/$REPO, 워크플로 .github/workflows/docs-approve.yml, 브랜치 $BRANCH, 이벤트 pull_request_target, 추가 조건 job_workflow_ref = $ORG/.github/.github/workflows/docs-approve.yml@refs/tags/v1"
  human "앱 설치와 정책 등록 전에는 봇 승인 대상 PR의 docs-approve 실행이 실패함(필수 검사는 아님). 정책 자리가 없으면 머지하기 전에 PR에서 docs-approve.yml을 삭제"
fi
human "PR 머지 뒤 저장소 목록에 추가: playbook .github/workflows/harness-sync.yml의 options와 matrix 두 곳, tools/audit-harness.sh 점검 대상, conventions/repos.md 표, conventions/git.md 표, conventions/issue-pr.md Project 기본값 표, 조직 .github README 현황 표, 워크스페이스 루트 CLAUDE.md 저장소 표"

if [ "$VIS" = public ] && ! has LICENSE; then opt "LICENSE 추가(conventions/repos.md 라이선스 표)"; fi
opt ".gitignore에 .env, *.pem, *.tfstate, 서비스 계정 키 JSON 패턴이 있는지 확인"
has .github/dependabot.yml || opt ".github/dependabot.yml 추가(conventions/repos.md \"Dependabot 버전 업데이트 설정\"). Gradle이면 gradle-dependency-submission.yml도 추가"
jq -e 'any(.[]; .name == "📦 DEPENDENCIES")' <<<"$have_labels" >/dev/null || opt "Dependabot을 쓰면 📦 DEPENDENCIES 라벨 생성(conventions/issue-pr.md \"라벨\")"
if [ "$VIS" = public ]; then
  opt "Dependabot 버전 업데이트를 쓰면 dependa-approvebot 설치, Dependabot 시크릿 APPROVE_BOT_PRIVATE_KEY 등록, dependabot-approve.yml, 업데이트 종류 라벨 3개"
  opt "CodeRabbit을 쓰면 조직 Owner가 앱 coderabbitai 설치 대상에 저장소 추가"
  opt "CI를 만든 뒤 룰셋 필수 검사에 추가(Settings > Rulesets)"
  opt "코드가 들어간 뒤 CodeQL 기본 설정 확인"
  opt "코드 저장소면 조직 .github 저장소 .github/scripts/docs-approve.js의 HOTFIX_REPOS에 추가"
fi
has .coderabbit.yaml .coderabbit.yml || opt "CodeRabbit이 읽을 playbook 문서 지정(.coderabbit.yaml, conventions/ai-usage.md)"
opt "기존 이슈가 있으면 조직 Project에 넣고 Project 값 지정"
opt "AWS 배포가 필요하면 배포 롤 신뢰 조건 설정(org/aws-access.md)"

# 11. 결과
change_title='바꿀 것'; [ "$APPLY" = 0 ] || change_title='바꾼 것(실패 안내가 있는 항목 제외)'
printf '\n== %s ==\n%s' "$change_title" "${CHANGE:-- 없음$'\n'}"
printf '\n== 이미 됨 ==\n%s' "${DONE:-- 없음$'\n'}"
printf '\n== 사람이 할 일 ==\n%s' "$HUMAN"
printf '\n== 해당할 때만 ==\n%s' "$OPT"

if [ "$APPLY" = 0 ] && [ "$TTY" = 1 ] && [ -n "$CHANGE" ]; then
  printf '\n적용할까요? [y/N] '
  read -r answer || answer=
  case $answer in
    y|Y)
      rm -rf "$TMP"
      exec "$BASH" "$0" --apply ${PICKED:+-j "$PROJECT"} ${ORIG[@]+"${ORIG[@]}"} ;;
  esac
  echo "적용하지 않음(아무것도 쓰지 않음)"
  exit 0
fi

cmd=$(quote "$0")
for a in ${ORIG[@]+"${ORIG[@]}"}; do
  [ "$a" = --apply ] || cmd+=" $(quote "$a")"
done
audit="$(quote "$(dirname "$0")/audit-harness.sh") --repo $REPO"
N=0
step() { N=$((N + 1)); echo "$N. $1"; }
printf '\n== 지금 할 일 ==\n'
[ "$APPLY" = 1 ] || [ -z "$CHANGE" ] || step "적용: $cmd --apply"
if [ "$MISSING" -gt 0 ]; then
  step "기수 팀 권한 부여(리뷰어에게 쓰기 권한이 있어야 승인으로 인정됨)"
  step "PR 브랜치에서 AGENTS.md 등 남은 빈칸 채우기: ${PR_URL:-(적용하면 PR이 생김)}"
  step "조직 Owner에게 앱 설치와 신뢰 정책 요청(머지 전에 남은 정책 수 확인)"
  step "이슈 체크리스트 체크 → 리뷰어 지정(master 팀원) → PR 본문 체크(PR을 고쳐야 검사가 다시 실행됨) → 승인 뒤 머지"
  step "PR 머지 뒤 저장소 목록에 추가(먼저 추가하면 동기화 봇이 같은 파일의 PR을 올려 충돌함)"
  step "로컬 폴더 최신화(git fetch, git switch $BRANCH)하고 점검: $audit"
else
  step "점검: $audit"
fi
