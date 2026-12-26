#!/usr/bin/env bash
# engineering-playbook 공식 저장소 main 동기화·무결성 확인 스크립트
# 모든 BOAZ-website 저장소의 AGENTS.md 공통 블록에서 호출한다.
#
# 사용:
#   ../engineering-playbook/tools/verify-playbook.sh
#   tools/verify-playbook.sh [playbook_경로]
#
# 종료 코드:
#   0: 공식 origin/main과 일치하고 수정·숨김 파일이 없음 ("확인 완료: <SHA>" 출력)
#   1: 검증 실패 (원인을 stderr에 출력하고 즉시 중단)
set -euo pipefail

SCRIPT_DIR=$(CDPATH= cd "$(dirname "$0")" && pwd)
P=${1:-$(CDPATH= cd "$SCRIPT_DIR/.." && pwd)}

fail() {
  echo "중단: $1" >&2
  exit 1
}

[ -d "$P" ] || fail "폴더가 없음: $P"

cdup=$(git -C "$P" rev-parse --show-cdup 2>/dev/null) || fail "git 저장소를 읽지 못함: $P"
[ -z "$cdup" ] || fail "${P}가 저장소 최상위 폴더가 아님"

url=$(git -C "$P" remote get-url origin 2>/dev/null) || fail "origin을 읽지 못함"
u=${url%/}
u=${u%.git}
case "$u" in
  https://github.com/BOAZ-website/engineering-playbook|\
  git@github.com:BOAZ-website/engineering-playbook|\
  ssh://git@github.com/BOAZ-website/engineering-playbook) ;;
  *)
    fail "origin이 공식 저장소가 아님(허용: https://github.com/BOAZ-website/engineering-playbook, git@github.com:BOAZ-website/engineering-playbook, ssh://git@github.com/BOAZ-website/engineering-playbook)"
    ;;
esac

check_clean_and_visible() {
  local st lf rc
  st=$(git -C "$P" status --porcelain -uno) || fail "작업 트리 상태를 읽지 못함"
  [ -z "$st" ] || fail "수정한 파일이 있음"

  lf=$(git -C "$P" ls-files -v) || fail "파일 목록을 읽지 못함"
  rc=0
  printf '%s\n' "$lf" | LC_ALL=C grep '^[a-zS] ' >/dev/null || rc=$?
  [ "$rc" -ne 0 ] || fail "변경을 숨기는 표시(assume-unchanged·skip-worktree)가 있음"
  [ "$rc" -eq 1 ] || fail "숨김 표시 검사 실패(grep 종료 코드 $rc)"
}

check_clean_and_visible

git -C "$P" fetch -q origin +refs/heads/main:refs/remotes/origin/main || fail "origin/main 받기 실패"
want=$(git -C "$P" rev-parse --verify refs/remotes/origin/main) || fail "origin/main 커밋을 읽지 못함"
git -C "$P" switch -q main || fail "main 브랜치로 전환하지 못함"
git -C "$P" merge -q --ff-only "$want" || fail "main을 공식 origin/main으로 맞추지 못함"
head=$(git -C "$P" rev-parse --verify HEAD) || fail "HEAD를 읽지 못함"
[ "$head" = "$want" ] || fail "HEAD가 공식 origin/main과 다름"

check_clean_and_visible

echo "확인 완료: $want"
