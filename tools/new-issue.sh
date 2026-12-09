#!/usr/bin/env bash
# 개발 작업 GitHub 이슈 생성(conventions/issue-pr.md "이슈")
# 필수 값 6개(Assignee, 작업 종류 라벨, Type, Priority, 보드 편입, Project)를 한 번에 지정함
# 값이 하나라도 빠지거나 틀리면 이슈를 만들지 않고 멈춤
#
# 사용:
#   tools/new-issue.sh -R backend -t "[Feat] 출결 조회 API" -T Feature -P High \
#     -j "관리자 페이지 개발" -b body.md [-a 로그인]
#   -R 저장소 이름(BOAZ-website 조직 안)   -t 제목([Type] 내용)
#   -T (생략 가능) 제목 접두어로 정함. 주면 접두어와 맞아야 함                    -P Urgent|High|Medium|Low(Notion 긴급·높음·중간·낮음)
#   -j 보드 Project 값                      -b 본문 파일(이슈 템플릿 형식)
#   -a 담당자(기본: 실행한 사람)
#   -r 이슈 번호: 이전 실행이 이슈 생성 뒤 실패했을 때 새로 만들지 않고 그 이슈에 다시 지정함(재개). 빈 값만 채우지 않고 입력한 값으로 담당자·라벨·Type·보드·Project·Priority를 모두 다시 지정하므로, 처음 실행과 같은 인자를 그대로 씀
#   [Incident] 제목은 engineering-playbook 이슈 전용(장애 주관 이슈, process/incident.md "장애 이슈")
#     예: tools/new-issue.sh -R engineering-playbook -t "[Incident] 2026-12-01 키" -P Urgent -j "SRE & 장애 대응" -b .github/ISSUE_TEMPLATE/incident.md   # 주관 이슈
#   -b 파일이 ---로 시작하면 front matter(첫 --- ~ 두 번째 ---)를 떼고 본문만 보냄
#   -p 상위 이슈(같은 저장소는 번호, 다른 저장소는 저장소#번호). PR 여러 개로 나뉘면 하위 이슈로 만듦(PR 단위는 issue-pr.md "PR 단위 판단")
# 필요: gh(project 권한: gh auth refresh -s project), jq
set -euo pipefail
command -v jq >/dev/null || { echo "중단: jq 필요" >&2; exit 1; }
[[ $(gh issue create --help 2>&1) == *--type* ]] || { echo "중단: gh 2.80 이상 필요(issue create --type)" >&2; exit 1; }

ORG=BOAZ-website
BOARD_NUMBER=1
ASSIGNEE=@me
REPO= TITLE= TYPE= PRIORITY= PROJECT= BODY= PARENT= RESUME=

while getopts "R:t:T:P:j:b:a:p:r:" o; do
  case $o in
    R) REPO=$OPTARG ;; t) TITLE=$OPTARG ;; T) TYPE=$OPTARG ;; P) PRIORITY=$OPTARG ;;
    j) PROJECT=$OPTARG ;; b) BODY=$OPTARG ;; a) ASSIGNEE=$OPTARG ;; p) PARENT=$OPTARG ;; r) RESUME=$OPTARG ;;
    *) echo "알 수 없는 옵션" >&2; exit 2 ;;
  esac
done

die() { echo "중단: $*" >&2; exit 1; }
for v in REPO TITLE PRIORITY PROJECT; do [ -n "${!v}" ] || die "$v 값이 없음"; done
if [ -z "$RESUME" ]; then [ -n "$BODY" ] || die "BODY 값이 없음"; [ -f "$BODY" ] || die "본문 파일 없음: $BODY"; fi


# 제목 접두어 → 작업 종류 라벨(conventions/issue-pr.md "라벨")
prefix=$(printf '%s' "$TITLE" | sed -nE 's/^\[([A-Za-z]+)\].*/\1/p' | tr '[:upper:]' '[:lower:]')
case $prefix in
  feat) LABEL='⭐️ FEAT' ;; fix) LABEL='🐛 FIX' ;; hotfix) LABEL='🚑 HOTFIX' ;; docs) LABEL='✏️ DOCS' ;;
  refactor) LABEL='🛠️ REFACTOR' ;; style) LABEL='🧁 STYLE' ;; test) LABEL='🔎 TEST' ;;
  release) LABEL='🚀 RELEASE' ;; chore) LABEL='🧹 CHORE' ;;
  incident) [ "$REPO" = engineering-playbook ] || die "[Incident]는 engineering-playbook에만 만듦(process/incident.md)"
            LABEL='🚨 INCIDENT' ;;
  *) die "제목은 [Feat]·[Fix]·[Hotfix]·[Docs]·[Refactor]·[Style]·[Test]·[Release]·[Chore]·[Incident] 중 하나로 시작" ;;
esac
# Type은 제목 접두어로 정함(conventions/issue-pr.md "분류 기준"). -T를 주면 접두어와 맞는지만 확인함
case $prefix in feat) WANT=Feature ;; fix|hotfix) WANT=Bug ;; incident) WANT=Incident ;; *) WANT=Task ;; esac
[ -z "$TYPE" ] && TYPE=$WANT
[ "$TYPE" = "$WANT" ] || die "Type이 제목 접두어와 다름: [$prefix]는 $WANT(입력 $TYPE)"

# 보드·필드 ID를 이름으로 찾음. 값이 틀리면 생성 전에 멈춤
meta=$(gh api graphql -f query='query($o:String!,$n:Int!){organization(login:$o){
  projectV2(number:$n){id title field(name:"Project"){... on ProjectV2SingleSelectField{id options{id name}}}}
  issueFields(first:20){nodes{... on IssueFieldSingleSelect{id name options{id name}}}}}}' \
  -f o=$ORG -F n=$BOARD_NUMBER)
board_id=$(jq -r '.data.organization.projectV2.id' <<<"$meta")
board_title=$(jq -r '.data.organization.projectV2.title' <<<"$meta")
proj_field=$(jq -r '.data.organization.projectV2.field.id' <<<"$meta")
proj_opt=$(jq -r --arg v "$PROJECT" '.data.organization.projectV2.field.options[]|select(.name==$v).id' <<<"$meta")
pri_field=$(jq -r '.data.organization.issueFields.nodes[]|select(.name=="Priority").id' <<<"$meta")
pri_opt=$(jq -r --arg v "$PRIORITY" '.data.organization.issueFields.nodes[]|select(.name=="Priority").options[]|select(.name==$v).id' <<<"$meta")
[ -n "$proj_opt" ] || die "Project 값이 보드에 없음: $PROJECT (옵션: $(jq -r '[.data.organization.projectV2.field.options[].name]|join(", ")' <<<"$meta"))"
[ -n "$pri_opt" ] || die "Priority는 Urgent, High, Medium, Low 중 하나"
parent_id=
if [ -n "$PARENT" ]; then
  p_repo=$REPO p_num=$PARENT
  case $PARENT in *#*) p_repo=${PARENT%#*}; p_num=${PARENT#*#} ;; esac
  parent_id=$(gh api "repos/$ORG/$p_repo/issues/$p_num" -q 'select(.pull_request==null)|.node_id // empty' 2>/dev/null) || parent_id=
  [[ $parent_id == I_* ]] || die "상위 이슈 없음: $p_repo#$p_num"
fi

if [ -n "$RESUME" ]; then
  num=$RESUME; url="https://github.com/$ORG/$REPO/issues/$num"
  gh issue edit "$num" -R "$ORG/$REPO" --add-assignee "$ASSIGNEE" --add-label "$LABEL" >/dev/null || die "$url 담당자·라벨 지정 실패"
  type_id=$(gh api graphql -f query='query($o:String!){organization(login:$o){issueTypes(first:50){nodes{id name}}}}' -f o=$ORG \
    -q ".data.organization.issueTypes.nodes[]|select(.name==\"$TYPE\").id")
  [ -n "$type_id" ] || die "Type을 조직에서 찾지 못함: $TYPE"
else
  body_tmp=$(mktemp); trap 'rm -f "$body_tmp"' EXIT
  # front matter 구분선은 CRLF 줄 끝도 인정함
  first=$(head -n1 "$BODY"); if [ "${first%$'\r'}" = '---' ]; then awk 'c>=2{print;next} /^---\r?$/{c++}' "$BODY" >"$body_tmp"; else cat "$BODY" >"$body_tmp"; fi
  url=$(gh issue create -R "$ORG/$REPO" --title "$TITLE" --body-file "$body_tmp" \
    --assignee "$ASSIGNEE" --label "$LABEL" --type "$TYPE" --project "$board_title")
  num=${url##*/}
  echo "생성: $url"
fi

# 생성 뒤 필드 지정. 실패하면 같은 명령에 -r 이슈번호를 붙여 다시 실행(새 이슈를 만들지 않고, 입력한 값으로 다시 지정함)
fail() { die "$url $1. 복구: 같은 명령에 -r $num 을 붙여 다시 실행"; }
issue_id=$(gh api "repos/$ORG/$REPO/issues/$num" -q .node_id) || fail "이슈 조회 실패"
if [ -n "${type_id:-}" ]; then
  gh api graphql -f query='mutation($i:ID!,$t:ID!){updateIssue(input:{id:$i,issueTypeId:$t}){clientMutationId}}' -f i="$issue_id" -f t="$type_id" >/dev/null || fail "Type 지정 실패"
fi
# 생성(--type)·재개 모두 실제 Type을 다시 조회해 확인(권한이 부족하면 오류 없이 Type이 빠질 수 있음)
got_type=$(gh api graphql -f query='query($o:String!,$r:String!,$n:Int!){repository(owner:$o,name:$r){issue(number:$n){issueType{name}}}}' \
  -f o=$ORG -f r="$REPO" -F n="$num" -q '.data.repository.issue.issueType.name // empty') || fail "Type 조회 실패"
[ "$got_type" = "$TYPE" ] || fail "Type 확인 실패(기대 $TYPE, 실제 ${got_type:-없음})"
item_id=$(gh api graphql -f query='mutation($p:ID!,$c:ID!){addProjectV2ItemById(input:{projectId:$p,contentId:$c}){item{id}}}' \
  -f p="$board_id" -f c="$issue_id" -q .data.addProjectV2ItemById.item.id) || fail "보드 편입 실패"
gh api graphql -f query='mutation($p:ID!,$i:ID!,$f:ID!,$o:String!){updateProjectV2ItemFieldValue(input:{projectId:$p,itemId:$i,fieldId:$f,value:{singleSelectOptionId:$o}}){clientMutationId}}' \
  -f p="$board_id" -f i="$item_id" -f f="$proj_field" -f o="$proj_opt" >/dev/null || fail "Project 지정 실패"
gh api graphql -f query='mutation($i:ID!,$f:ID!,$o:ID!){setIssueFieldValue(input:{issueId:$i,issueFields:[{fieldId:$f,singleSelectOptionId:$o}]}){clientMutationId}}' \
  -f i="$issue_id" -f f="$pri_field" -f o="$pri_opt" >/dev/null || fail "Priority 지정 실패"
if [ -n "$parent_id" ]; then
  linked=$(gh api graphql -f query='query($c:ID!){node(id:$c){... on Issue{parent{id}}}}' -f c="$issue_id" -q '.data.node.parent.id // empty')
  if [ "$linked" != "$parent_id" ]; then
    gh api graphql -f query='mutation($p:ID!,$c:ID!){addSubIssue(input:{issueId:$p,subIssueId:$c}){clientMutationId}}' \
      -f p="$parent_id" -f c="$issue_id" >/dev/null || fail "상위 이슈 $PARENT 연결 실패"
  fi
fi

echo "$url"
echo "다음: Notion 티켓을 만들고 Epic·Sprint와 이 이슈 링크를 적음(Project는 같은 이름의 Projects DB 행을 연결(관계 전환 전에는 기존 선택 속성에 같은 이름을 적음)하고 우선순위는 이슈 값을 그대로 복사하며, 다르면 스프린트 시작 때 PM이 이슈 값으로 고침)"
