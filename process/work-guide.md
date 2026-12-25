> 담당 역할: PM | Product Engineer
> 최종 검토일: 2026-12-25
> 적용 범위: BOAZ-website 조직의 모든 저장소
> 상태: 확정

# 작업 한 건 따라가기

이슈를 받아 PR을 머지하고 정리할 때까지의 한 사이클을 순서대로 따라가는 신입용 안내서. 이 문서는 규칙 본문을 다시 적지 않고 명령과 확인 방법을 모음. 규칙이 필요하면 "원문은 …"의 링크를 따라감. 모르는 용어는 [conventions/glossary.md](../conventions/glossary.md)

## 0. 읽는 법과 저장소별 기본값

각 절은 상황, 명령, 확인, 막힐 때 순서로 구성됨

- 명령은 bash(macOS·Linux 터미널, Git Bash)에서 씀
- `\`로 줄을 잇는 여러 줄 명령은 bash·Git Bash 전용이며 PowerShell에서는 동작하지 않음
- Windows는 Git Bash(Git for Windows에 포함)를 씀
- 한 줄 명령의 PowerShell 대응은 [conventions/git.md](../conventions/git.md) "브랜치 흐름"을 참고함

예시의 `dev`는 저장소 기본 브랜치로 바꿔 읽음. 기본 브랜치가 `main`인 저장소는 `dev`를 `main`으로 바꿈

| 저장소 | 기본 브랜치 | 커밋 형식 | 커밋 훅 설치 |
|---|---|---|---|
| backend | `dev` | `type: 설명 (#번호)` | `git config core.hooksPath .githooks` |
| product-infra | `dev` | `type: 설명 (#번호)` | `git config core.hooksPath .githooks` |
| design-system | `dev` | `type: 설명 (#번호)` | `git config core.hooksPath .githooks` |
| backend-docs | `main` | `type: 설명 (#번호)` | `git config core.hooksPath .githooks` |
| frontend | `dev` | `type: 설명 (#번호)` | lefthook. `pnpm install` 때 설치됨 |
| frontend_admin | `dev` | `type: 설명 (#번호)` | lefthook. `npm ci` 때 설치됨 |
| engineering-playbook | `main` | `type: 설명 (#번호)` | `git config core.hooksPath .githooks` |
| frontend_recruiting_admin | `main` | 규약 없음 | 훅 없음 |

- 훅 설치는 클론한 뒤 한 번만 함. 설치하지 않으면 커밋 메시지 검사가 동작하지 않고 PR 단계에서야 실수를 알게 됨
- frontend는 `pre-commit` 훅이 `pnpm format`을 실행하고 결과를 자동으로 스테이징함
  - 작업자가 고치지 않은 파일의 포맷 변경이 커밋에 섞일 수 있으므로 커밋 뒤 `git show --stat`으로 파일 목록을 확인함
- 허용 type 목록과 저장소별 PR 확인 항목의 원문은 [conventions/repos.md](../conventions/repos.md) "브랜치·커밋·PR 확인"
- 처음 작업하기 전에 engineering-playbook을 최신으로 받음. 원문은 각 저장소 `AGENTS.md`의 "필수: engineering-playbook 먼저 받기"

## 1. 이슈 받기

상황: 스프린트에서 작업을 배정받았거나, 직접 할 일을 만들어야 함

1. 팀 Notion의 Ticket을 확인함(Epic, Sprint 연결 여부). 원문은 [process/dev-cycle.md](dev-cycle.md)
2. GitHub 조직 Project 보드 "BOAZ-website project"에서 내 이슈를 찾음. 이슈가 없으면 만듦
3. 이슈를 만들 때는 `gh issue create`가 아니라 `tools/new-issue.sh`를 씀. 필수 값 6개(Assignee, 라벨, Type, Priority, 보드 편입, Project)를 한 번에 지정함

```bash
# engineering-playbook 폴더에서 실행
tools/new-issue.sh -R backend -t "[Feat] 출결 조회 API" -P High \
  -j "관리자 페이지 개발" -b body.md
# 이미 만든 이슈의 빈 값 채우기: 처음과 같은 인자에 -r <번호>를 붙임
```

확인
- 이슈 사이드바에서 Assignee, Labels, Type, Fields(Priority), Projects가 모두 채워져 있음
- 이슈 본문 체크리스트에 머지 전에 확인할 수 있는 완료 조건만 있음

막힐 때
- 보드에 넣을 권한이 없으면 PM에게 알림
- 작업이 PR 여러 개로 나뉠 것 같으면 `-p 상위번호`로 하위 이슈를 만듦
  - PR을 하위 이슈마다 올릴지 하나로 묶을지는 [conventions/issue-pr.md](../conventions/issue-pr.md) "PR 단위 판단" 표로 정함
  - 처음부터 작은 작업이면 하위 이슈 없이 체크리스트로 적음

원문은 [conventions/issue-pr.md](../conventions/issue-pr.md) "이슈", "분류 방식", "분류 기준"

## 2. 브랜치 만들기와 첫 push

상황: 이슈를 정했고 작업을 시작함. 이슈 번호는 12, 작업 내용은 로그인 API라고 가정함

```bash
# 저장소 폴더에서. dev 대신 저장소 기본 브랜치를 씀
git status --short --branch          # 변경이 없는지 확인
git fetch origin +refs/heads/dev:refs/remotes/origin/dev && git switch --no-track -c feat/12-login-api origin/dev
git push -u origin feat/12-login-api   # 첫 push. 이후에는 git push만 씀
```

- 브랜치 이름: `type/이슈번호-영어-소문자-설명`. type은 이슈 제목의 `[Type]`과 같게 소문자로 씀(feat, fix, docs, refactor, style, test, chore)
- `type/#12-설명`도 허용되지만 새 브랜치는 `#` 없는 형식을 씀. `#`가 든 이름은 작은따옴표로 감쌈
- `git pull`은 쓰지 않음. 개인 설정에 따라 rebase되거나 멈춤

확인
- `git branch -vv`에서 현재 브랜치의 업스트림이 `origin/feat/12-login-api`임(`origin/dev`가 아님)
- 기능 작업 브랜치를 최신 `origin/dev`에서 시작했는지: `git log --oneline -3`이 `origin/dev`의 최신 커밋을 포함함

막힐 때

| 증상 | 원인과 조치 |
|---|---|
| `fatal: ... is not a commit` | 받기(`fetch`)가 실패함. 네트워크와 로그인 상태를 확인한 뒤 명령을 다시 실행 |
| `git push`가 "no upstream branch"로 실패 | 첫 push를 `-u origin <브랜치>`로 하지 않음. 위 명령으로 다시 push |
| `dev`로 push하려 함 | `--no-track` 없이 만들어 업스트림이 `origin/dev`임. `git push -u origin feat/12-login-api`를 실행해 업스트림을 바꿈 |
| 번호 없는 브랜치를 만들었음 | `git branch -m feat/12-login-api`로 이름을 바꾸고 첫 push 전이면 그대로 진행 |

원문은 [conventions/git.md](../conventions/git.md) "브랜치", "브랜치 흐름"

## 3. 커밋 나누기와 메시지

상황: 변경이 쌓였고 커밋으로 남김. 커밋 1건에 변경 1가지만 담음

```bash
git status --short                 # 바뀐 파일 확인
git add -p                         # 덩어리(hunk)별로 골라 담기. y 담기, n 건너뛰기, s 더 쪼개기
git diff --staged                  # 담긴 내용 확인
git commit -m "feat: 로그인 API 구현 (#12)"
git show --stat                    # 방금 커밋의 파일 목록 확인
```

메시지 예(형식은 0절 표를 따름)

| 구분 | 메시지 | 이유 |
|---|---|---|
| 좋음 | `feat: 로그인 API 구현 (#12)` | type, 한국어 설명, 이슈 번호 순서 |
| 좋음 | `fix: 토큰 만료 시 401 응답 누락 수정 (#12)` | 무엇을 고쳤는지 보임 |
| 좋음 | `docs: git 규칙의 브랜치 설명 정리 (#155)` | 문서 변경 |
| 나쁨 | `update` · `수정` · `Update README.md` | type과 번호가 없고 내용을 알 수 없음 |
| 나쁨 | `feat: 로그인 구현하고 포맷도 정리하고 의존성도 올림 (#12)` | 변경 3가지가 한 커밋에 섞임 |
| 나쁨 | `hotfix: 로그인 오류 수정 (#12)` | `hotfix`는 커밋 type이 아님. `fix`로 씀(PR 제목만 `[Hotfix]`) |
| 나쁨 | `Feat: 로그인 (12)` | type은 소문자, 번호는 `(#12)` 형식 |

- 포맷 변경과 파일 이동은 기능 변경과 같은 커밋·PR에 섞지 않음
- 이미 올린 커밋 메시지는 고치지 않음. 강제 push가 필요하기 때문임. 다음 커밋부터 바로잡음

확인
- `git log --oneline origin/dev..HEAD`가 내 커밋 목록만 보여 주고 각 줄이 `type: 설명 (#번호)` 형식임

막힐 때
- 커밋 메시지 훅 실패: 9절
- 새 파일은 `git add -p`에 나타나지 않으므로 먼저 `git add <파일>`(또는 `git add -N <파일>`)로 추가함
- 한 파일에 서로 다른 변경이 섞였으면 `git add -p`에서 `s`로 덩어리를 더 쪼갬

원문은 [conventions/git.md](../conventions/git.md) "커밋"

## 4. dev 반영과 충돌 해결

상황: 작업 중 `dev`에 새 변경이 들어갔거나 PR에 "충돌이 있음"이 표시됨. 충돌이 없어도 PR을 올리기 전에 한 번 반영함

```bash
git status --short                   # 커밋하지 않은 변경이 있으면 먼저 커밋
git fetch origin +refs/heads/dev:refs/remotes/origin/dev && git merge --ff origin/dev
```

- 머지만 사용함. rebase와 강제 push(`push --force`)는 쓰지 않음
- 충돌이 없으면 fast-forward되거나 머지 커밋이 자동으로 만들어짐. 커밋 제목은 git 기본값(`Merge remote-tracking branch 'origin/dev' into feat/12-login-api`)을 그대로 둠. 번호를 붙이지 않아도 됨
- 반영 뒤 `git push`

충돌이 났을 때

1. `git status`에서 `both modified:` 로 표시된 파일을 확인함
2. 파일을 열어 충돌 표식을 찾음

```text
<<<<<<< HEAD
내 브랜치의 내용
=======
dev에서 들어온 내용
>>>>>>> origin/dev
```

3. 두 내용을 읽고 남길 최종 내용으로 고침. 한쪽만 고르거나 둘을 합침. `<<<<<<<`, `=======`, `>>>>>>>` 줄은 모두 지움
4. 표식이 남지 않았는지 확인함: `git grep -n -E '^(<<<<<<<|=======|>>>>>>>)'`
5. 빌드와 테스트를 다시 실행함. 명령은 저장소 README에 있음. PR 전 필수 명령은 "읽는 법과 저장소별 기본값" 절 링크의 저장소별 확인 항목에 있음
6. 충돌 파일을 담고 머지를 마무리한 뒤 push함

```bash
git add <충돌을 해결한 파일>
git commit                           # 기본 머지 메시지를 그대로 저장
git push
```

확인
- `git status`가 `nothing to commit, working tree clean`이고 PR 화면에서 충돌 안내가 사라짐

막힐 때
- 머지 도중에 되돌리고 싶으면 `git merge --abort`. 머지를 시작하기 전 상태로 돌아감
- 다른 사람이 쓴 코드의 충돌이라 어느 쪽이 맞는지 모르겠으면 그 코드를 쓴 사람(`git log -- <파일>`로 확인)이나 리뷰어에게 물음. 모르는 채로 한쪽을 지우지 않음
- `schema.d.ts`, 잠금 파일 같은 자동 생성 파일은 직접 합치지 않고 최신 `dev`의 파일을 받은 뒤 생성 명령을 다시 실행함

원문은 [conventions/git.md](../conventions/git.md) "브랜치 흐름"

## 5. PR 올리기

상황: 작업이 끝났고 `dev` 반영과 로컬 확인(빌드·테스트)이 끝남

1. 브랜치를 push함(`git push`)
2. GitHub에서 PR을 만듦. 대상은 저장소 기본 브랜치(기능 PR은 `main`으로 보내지 않음)
3. 제목을 `[Type] 내용`으로 씀. 예: `[Feat] 로그인 API 구현`
4. 템플릿 칸을 채움(아래 표)
5. 오른쪽 사이드바에서 Assignees(나)와 Reviewers(내가 아닌 사람)를 지정함
6. 리뷰어를 지정한 바로 뒤에 그 리뷰어에게 팀 소통 채널(카카오톡)로 리뷰를 요청함
   - 봇이 승인한 짧은 문서 PR은 5번의 리뷰어 지정과 이 요청을 하지 않아도 됨([conventions/code-review.md](../conventions/code-review.md) "봇 승인 대상 PR")
   - 검사 결과를 기다리지 않음
   - 메시지에 PR 링크와 한 줄 요약을 적고, 급하면 기한을 적음(hotfix는 당일)
   - GitHub 알림만으로 끝내지 않음
7. PR 화면 검사 목록에서 `repo-rule-keeper` 상태가 성공인지 확인함. 실패를 고치는 동안에도 리뷰는 진행될 수 있음

템플릿 칸별 쓰는 법

| 칸 | 쓰는 법 | 예 |
|---|---|---|
| 개요 | `Closes #번호`를 1개만. 같은 저장소 이슈 | `* Issue Number: Closes #12` |
| 주요 변경 사항 | 무엇이 바뀌었는지 한두 줄씩 | `- 로그인 API 추가` |
| 상세 내용 | 문제, 해결 방식, 확인 방법. 테스트가 없는 저장소와, 테스트가 있어도 화면 변경처럼 테스트가 닿지 않는 변경은 수동 확인 절차와 결과(`conventions/code-review.md` "변경 종류별 테스트 기준") | `- 확인: 로컬에서 로그인 후 토큰 발급 확인` |
| 확인 | 항목을 모두 체크함. 해당 없는 항목은 확인했으면 체크하고, 끝내지 못한 일은 하위 이슈로 나눈 뒤 체크함. 사유와 후속 이슈 번호는 항목 뒤에 `→ 해당 없음(사유: …)`, `→ 후속 #번호(사유: …)`, `→ #번호에서 처리` 중 맞는 꼴로 적음(`conventions/issue-pr.md` "체크리스트 완료와 머지·종료") | |
| 저장소별 확인 | 저장소 고유 항목을 체크 | backend: 엔티티 변경 시 마이그레이션 파일 |
| 참고 | 리뷰어가 알아야 할 것. 없으면 칸을 삭제 | `앞 PR #11 위에 쌓음`, `함께 넣은 수정: README 오탈자` |

초안 PR
- 작업 중에 방향을 확인하고 싶으면 PR을 만들 때 Create draft pull request를 선택함. 초안은 머지할 수 없고 리뷰 의무가 없음
- 준비되면 PR 화면의 Ready for review를 눌러 일반 PR로 바꾸고 리뷰어를 지정함. 원문은 [conventions/code-review.md](../conventions/code-review.md) "초안 PR"

확인
- 검사 목록에 `repo-rule-keeper`가 성공이고 저장소 CI가 통과함
- PR 크기가 400줄 안팎임. 넘으면 본문에 이유를 적음(권장 기준)

막힐 때
- 검사 실패: 6절
- PR을 올렸는데 이슈가 없었음: 이슈를 먼저 만들고 PR 본문의 `Closes`를 고침
  - 이슈 없는 작은 문서 수정(오탈자·링크·표기)은 따로 이슈·PR을 만들지 않고 관련 작업의 마지막 PR에 넣음
  - 본문 참고 칸에 `함께 넣은 수정: <내용>`을 적음

원문은 [conventions/issue-pr.md](../conventions/issue-pr.md) "PR", "템플릿"

## 6. 검사 실패 대응

상황: PR 검사 목록에 빨간 X가 있음

1. PR 화면 검사 목록에서 실패한 규칙별 상태를 확인함(`repo-rule-keeper / 제목` 등. 비공개 저장소는 `repo-rule-keeper` 상태 설명)
2. [process/repo-rule-keeper.md](repo-rule-keeper.md) 4절 표에서 같은 문구를 찾아 "고치는 법"을 따름
3. 고치면 자동으로 재검사됨. 안 되면 Actions의 실행에서 Re-run all jobs

확인
- `repo-rule-keeper` 커밋 상태가 성공임
  - 연결 이슈 항목을 체크해 성공이 돼도 이전 실행의 "규칙 검사" 잡은 빨간 X로 남을 수 있음. 재검사가 최종 상태와 규칙별 상태(`repo-rule-keeper / 체크리스트`, 기본 브랜치가 `dev`인 저장소의 `main` 대상은 `repo-rule-keeper (main) / 체크리스트`, 공개 저장소)를 다시 씀. 규칙별 상태는 기록 실패 시 이전 값이 남을 수 있어 최종 상태로 판단함
  - 머지는 잡 표시가 아니라 상태로 판정함(같은 문서 6절)

막힐 때
- 저장소 CI(빌드·lint·테스트) 실패는 Actions 로그를 열어 첫 오류 줄을 확인하고 로컬에서 같은 명령으로 재현함
- 검사 자체가 오작동해 보이면 PM에게 알림. 우회는 `master` 팀만 하며 평소에는 쓰지 않음

## 7. 리뷰 받기

상황: 리뷰어를 지정했고 응답을 기다리거나 응답을 받음

- 리뷰어의 첫 응답은 평일 기준 2일 이내(hotfix는 당일)
  - 기한을 넘기면 PM에게 알려 리뷰어를 다시 지정함. 이때 카카오톡 리뷰 요청을 보냈는지 확인함
  - 셀프 머지는 하지 않음
- Re-request review를 할 때도 카카오톡으로 다시 알림
- 코멘트의 `[필수]`는 머지 전에 반영하고 `[제안]`은 작성자가 판단함. 머리말이 없으면 `[제안]`임

Request changes를 받았을 때

1. 코멘트마다 코드를 고치거나, 고치지 않으면 `반영 안 함: <이유>` 답글을 남김. `[필수]`는 반드시 고침
2. 반영한 커밋을 push함. 아직 승인 전이므로 나눠서 올려도 됨
3. 해결한 대화는 Resolve conversation을 눌러 해결 처리함
4. 사이드바 Reviewers 옆의 Re-request review(원형 화살표)를 눌러 재검토를 요청함
5. 재요청 뒤 평일 2일 안에 응답이 없으면(장애 hotfix는 즉시) PM에게 알림
   - PM이 대체 리뷰어를 정함
   - 대체 리뷰어가 `[필수]` 반영을 확인해 승인하면 PM 또는 `master` 팀원이 기존 Request changes를 해제(dismiss)함
   - 원문은 [conventions/code-review.md](../conventions/code-review.md) "Request changes 해제"

CodeRabbit(자동 AI 리뷰) 코멘트
- 사람 승인 수에 들어가지 않으며, 사람 승인 1명이 따로 필요함
- 코멘트가 맞으면 반영하고, 맞지 않으면 `반영 안 함: <이유>` 답글을 남긴 뒤 대화를 해결 처리함. 반영 기준과 리뷰 종류 선택 등 리뷰 규칙의 원문은 [conventions/code-review.md](../conventions/code-review.md) "리뷰어 가이드"

승인을 받은 뒤 새 커밋을 올릴 때
- 새 커밋을 push하면 받아 둔 승인이 무효화됨. 승인 뒤에는 필요한 수정을 한 번에 모아 올림
- 올린 뒤 리뷰어에게 Re-request review로 재승인을 요청함
- `dev` 반영 머지 커밋도 새 커밋이므로 같음

확인
- 모든 대화가 해결됨, 승인 1건 이상이 현재 커밋에 붙어 있음

막힐 때
- 리뷰어가 답이 없음: 기한(평일 2일)이 지난 뒤 PM에게 알림
- 의견이 갈림: 근거를 적고 PM에게 판단을 요청함

원문은 [conventions/code-review.md](../conventions/code-review.md) "응답 기준", "리뷰어 가이드"

## 8. 머지와 정리

상황: 승인과 검사가 끝남. 머지는 작성자가 함

머지 전 체크리스트
- [ ] 승인 1건 이상이 현재 커밋에 붙어 있음(짧은 문서 PR의 봇 승인과 backend-docs 예외는 [conventions/code-review.md](../conventions/code-review.md) "봇 승인 대상 PR")
- [ ] `repo-rule-keeper`와 저장소 CI가 성공임
- [ ] 모든 대화가 해결됨
- [ ] PR 본문 체크리스트가 모두 체크됨
- [ ] 초안 상태가 아님

1. Merge pull request 버튼을 누름. 머지 방식은 merge commit뿐임(squash·rebase는 꺼져 있음)
2. 원격 브랜치는 머지할 때 자동 삭제됨. 삭제되지 않았으면 PR 화면의 Delete branch를 누름
3. 로컬을 정리함

```bash
git switch dev \
  && git fetch --prune origin \
  && git merge --ff-only origin/dev \
  && git branch -d feat/12-login-api
# 기본 브랜치로 이동(main 저장소는 main) → 원격 정보 갱신·지워진 브랜치 정리 → 로컬 dev를 최신으로 → 머지된 로컬 브랜치 삭제
# 한 단계라도 실패하면 뒤 단계는 실행되지 않음. 실패한 단계의 오류부터 해결함
```

4. `Closes`로 연결한 이슈가 자동으로 닫혔는지 이슈 화면에서 확인함. 닫히지 않았으면 이슈 본문 체크리스트와 `Closes` 줄을 확인함
5. 팀 Notion Ticket의 상태를 바꿈
   - 엔지니어링 Ticket: 운영 배포가 남았으면 `개발 완료`, 배포가 필요 없으면 `작업 완료`
   - 디자인 & FE Ticket: `완료`이며 운영 배포까지 끝나면 `배포 완료`
   - 이슈가 닫히고 남은 하위 이슈가 없는지 확인한 뒤 바꿈
   - 원문은 [process/dev-cycle.md](dev-cycle.md)의 "티켓 생성과 배정" 절 "생성부터 종료까지 흐름"

확인
- `git branch -a`에 머지한 브랜치가 없음
- 이슈가 닫혔고 Notion Ticket에 이슈·PR 번호가 적혀 있음

막힐 때
- `git branch -d`가 "not fully merged"라며 거부: 대상 브랜치에 없는 커밋이 로컬에 남았다는 뜻임. PR이 머지됐어도 마지막 push 뒤 로컬에서 만든 커밋은 대상 브랜치에 없음
  - `git log --oneline origin/dev..feat/12-login-api`로 남은 커밋을 확인함
  - 출력이 비어 있으면 `git branch -D feat/12-login-api`로 지워도 됨
  - 출력에 커밋이 있으면 지우지 않음
  - 필요한 변경이면 새 이슈를 만들고 최신 `dev`에서 새 브랜치를 만들어 `git cherry-pick <해시>`로 옮김
  - 필요 없는 변경임을 확인한 뒤에만 `-D`로 지움
- 쌓아 올린 PR과 hotfix·릴리스 PR은 `Closes`가 동작하지 않을 수 있음. 10절과 [process/release.md](release.md)를 봄

원문은 [conventions/code-review.md](../conventions/code-review.md) "규칙", [conventions/issue-pr.md](../conventions/issue-pr.md) "체크리스트 완료와 머지·종료"

## 9. 실수 복구

복구하기 전에 `git status --short --branch`와 `git log --oneline -5`로 현재 상태를 확인함. 아직 push하지 않은 변경은 아래 방법으로 옮길 수 있음

### 잘못된 브랜치에서 커밋함

상황: 새 브랜치를 만들지 않고 다른 작업 브랜치에서 커밋함(push 전)

1. `git status --short`의 출력이 비어 있는지 확인함. 비어 있지 않으면 먼저 커밋하거나 `git stash`함(`reset --hard`는 커밋하지 않은 변경을 지움)
2. `git log --oneline`으로 옮길 내 커밋 해시를 확인함. 잘못된 브랜치에는 머지되지 않은 남의 커밋이 있을 수 있으므로 내 커밋만 고름
3. 최신 `origin/dev`에서 새 브랜치를 만들고 내 커밋만 옮김. `&&`로 이어 한 단계라도 실패하면 멈추게 함

```bash
git fetch origin +refs/heads/dev:refs/remotes/origin/dev \
  && git switch --no-track -c feat/12-login-api origin/dev \
  && git cherry-pick <내 커밋 해시들>
```

4. 새 브랜치에 내 커밋이 모두 옮겨졌는지 확인한 뒤에만 잘못된 브랜치를 원격 상태로 되돌림

```bash
git switch 잘못된브랜치 && git reset --hard origin/잘못된브랜치
```

- `git switch -c`가 "already exists"로 실패하면 그 이름의 브랜치가 이미 있다는 뜻임. 기존 브랜치는 건드리지 않고 다른 이름(예: `feat/12-login-api-2`)으로 다시 실행함
- 잘못된 브랜치를 한 번도 push하지 않았다면 `origin/잘못된브랜치`가 없음. `git log --oneline`에서 내 첫 커밋 바로 아래 해시를 찾아 `origin/잘못된브랜치` 대신 씀
- 옮긴 작업이 앞 작업(머지되지 않은 커밋)에 실제로 의존하면 `origin/dev`가 아니라 앞 브랜치 위에 쌓음(이 문서 10절 "앞 PR 위에 쌓아야 할 때")
- 커밋하지 않은 변경만 있다면 `git stash`, 올바른 브랜치로 이동, `git stash pop` 순서로 옮김

### 로컬 main·dev에 커밋함

상황: 로컬 `dev`에서 작업하고 커밋함. `dev`에는 직접 push할 수 없으므로 push는 거부됨

1. `git status --short`의 출력이 비어 있는지 확인함. 비어 있지 않으면 먼저 커밋하거나 `git stash`함
2. 아래 명령을 한 번에 실행함. 한 단계라도 실패하면 리셋과 push는 실행되지 않음

```bash
git switch -c feat/12-login-api \
  && git fetch origin +refs/heads/dev:refs/remotes/origin/dev \
  && git log --oneline origin/dev..feat/12-login-api \
  && git switch dev \
  && git reset --hard origin/dev \
  && git switch feat/12-login-api \
  && git push -u origin feat/12-login-api
# 현재 커밋을 새 브랜치로 → 원격 dev 갱신 → 옮길 내 커밋 목록 출력 → 로컬 dev로 이동 → 원격과 같게 되돌림 → 새 브랜치로 이동해 push
```

- `git switch -c`가 "already exists"로 실패하면 다른 이름으로 다시 실행함
- 로컬 `main`에 커밋했다면 위 명령의 `dev`를 모두 `main`으로 바꿈

### push가 룰셋에 거부됨

- `main`·`dev` 직접 push는 룰셋이 거부함(`GH013`, "Repository rule violations"). 관리자도 같음
- 위 "로컬 main·dev에 커밋함"의 방법으로 작업 브랜치에 옮긴 뒤 PR을 올림
- 룰셋 우회는 `master` 팀만 PR 머지 때 하며 평소 쓰지 않음. 원문은 [conventions/repos.md](../conventions/repos.md) "룰셋 표준"
- 시크릿이 든 커밋이 push protection에 막혔으면 그 커밋을 지우고 다시 만듦. 이미 push됐다면 [process/incident.md](incident.md) "시크릿 유출"을 따름

### 머지된 PR을 되돌림

상황: 머지한 변경이 문제를 일으켜 취소함. 기록을 지우지 않고 되돌리는 커밋을 새로 만듦. 머지는 merge commit이므로 `-m 1`로 기준 부모를 지정함

1. 이슈를 만듦(제목 예: `[Fix] 로그인 변경 되돌리기`). 되돌리기도 PR 하나 = 이슈 하나임
2. 되돌릴 PR 화면에서 두 가지를 확인함
   - 머지 대상 브랜치: PR 제목 아래 "merged ... into `dev`" 또는 "into `main`"
   - 머지 커밋 해시: 같은 화면의 "merged commit"
3. 경우에 맞는 명령으로 브랜치를 만들고 되돌림

| 경우 | 시작 브랜치 | PR 대상 |
|---|---|---|
| `dev`에 머지된 PR(운영 반영 전이거나, 다음 릴리스로 되돌려도 되는 경우) | 최신 `origin/dev`에서 `fix/*` | `dev` |
| `main`에 머지된 hotfix를 되돌리거나, 운영에서 지금 바로 되돌려야 하는 경우 | 최신 `origin/main`에서 `hotfix/*` | `main`. 머지 뒤 역머지 |

`dev`에서 되돌림

```bash
git fetch origin +refs/heads/dev:refs/remotes/origin/dev \
  && git switch --no-track -c fix/130-revert-login origin/dev \
  && git revert -m 1 <머지커밋해시>
# 커밋 메시지 편집기가 열리면 type: 설명 (#번호) 형식으로 고침
git push -u origin fix/130-revert-login
```

운영(`main`)에서 바로 되돌림

```bash
git fetch origin +refs/heads/main:refs/remotes/origin/main \
  && git switch --no-track -c hotfix/130-revert-login origin/main \
  && git revert -m 1 <머지커밋해시>
git push -u origin hotfix/130-revert-login
```

- 운영에서 되돌렸다면 [process/release.md](release.md) "hotfix"의 역머지 PR까지 올려 `dev`에도 되돌림이 들어가게 함. 역머지하지 않으면 다음 릴리스에서 되돌린 변경이 운영에 다시 나감
- `git revert`가 "empty" 또는 충돌로 멈추면 시작 브랜치가 맞는지 다시 확인함. 되돌릴 변경이 그 브랜치에 없으면 비어 있음. `git revert --abort`로 취소하고 2단계부터 다시 함

4. PR 제목은 대상 브랜치에 따라 씀
   - `dev` 대상: `[Fix] 로그인 변경 되돌리기`. 단순 정리면 `[Chore]`
   - 운영 `main` 대상(`hotfix/*`): `[Hotfix]`
   - 본문에 되돌리는 PR 번호와 이유를 적고 `Closes #130`으로 새 이슈를 연결함
5. 원래 이슈는 이미 닫혔으므로 다시 열어 두지 않고, 다시 작업할 때 새 이슈를 만듦
6. `main`에 머지하면 운영 배포 승인을 다시 거침([process/release.md](release.md) "운영 배포 승인")

- 되돌린 변경을 나중에 다시 넣을 때는 되돌리기 커밋을 다시 되돌리거나 새 브랜치에서 처음부터 다시 만듦. 되돌리기 PR 브랜치에서 그대로 이어 작업하면 변경이 반영되지 않은 것처럼 보임

### 커밋 메시지 훅 실패

| 증상 | 조치 |
|---|---|
| 이슈 번호가 없다는 오류 | 메시지 끝에 `(#번호)`를 붙여 다시 커밋 |
| type이 허용 목록에 없다는 오류 | 허용 type 목록(0절의 `conventions/repos.md` 링크)을 확인해 바꿈. `hotfix:`는 `fix:`로 씀 |
| 훅이 아예 실행되지 않음 | 0절의 훅 설치 명령을 실행함. 설치했는데 안 되면 `git config core.hooksPath`가 `.githooks`인지 확인 |
| 커밋이 만들어지지 않음 | 훅이 실패하면 커밋이 생성되지 않고 변경은 담긴 채로 남음. 메시지만 고쳐 `git commit`을 다시 실행 |
| `--no-verify`로 우회하고 싶음 | 우회하지 않음. 훅이 막는 것은 PR 단계에서도 막힘 |

## 10. 앞 PR 위에 쌓아야 할 때

상황: 내 앞 PR이 아직 머지되지 않았는데, 그 변경에 기대는 다음 작업을 시작해야 하고 앞 PR 머지를 기다릴 수 없음

- 기본은 앞 PR이 머지되길 기다린 뒤 기본 브랜치에서 브랜치를 만드는 것임. 기다릴 수 없을 때만 쌓음
- 쌓는 방법: 앞 PR 브랜치에서 새 브랜치를 만들고, PR 대상을 앞 PR 브랜치로 지정함. 본문 참고 칸에 `앞 PR #번호 위에 쌓음`을 적음
- 앞 PR 머지 전에는 대상 브랜치 검사가 실패함. 정상이며 리뷰는 이 상태로 받아도 됨
- 앞 PR이 머지되면 대상이 기본 브랜치로 바뀌는지 확인함
  - 필수 CI가 돌지 않았으면 PR을 닫았다 다시 엶
  - CI 실행 여부와 관계없이, 대상 변경으로 취소된 승인은 리뷰어에게 재요청함
  - 빈 커밋을 push하지 않음
- 앞 PR을 머지하지 않고 닫을 때는 앞 PR 브랜치를 지우기 전에 이 PR의 대상을 기본 브랜치로 바꿈

원문은 [process/repo-rule-keeper.md](repo-rule-keeper.md) 3절 "앞 PR 위에 쌓아 올린 PR", 결정 기록은 [decisions/0011-stacked-pr-allowed-with-procedure.md](../decisions/0011-stacked-pr-allowed-with-procedure.md)
