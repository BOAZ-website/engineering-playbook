> 담당 역할: PM | Product Engineer
> 최종 검토일: 2027-01-01
> 적용 범위: BOAZ-website 조직의 모든 저장소
> 상태: 확정

# 작업 한 건 따라가기

이슈를 받아 PR을 머지하고 정리할 때까지의 한 사이클을 순서대로 따라가는 신입용 안내서입니다. 규칙 본문을 다시 적지 않고 실제 명령과 확인 방법만 모았습니다. 규칙 원문이 필요하면 각 절 끝의 링크를 따라가면 됩니다. 모르는 용어는 [conventions/glossary.md](../conventions/glossary.md)에서 찾습니다.

## 0. 읽는 법과 저장소별 기본값

각 절은 상황 → 순서·명령 → 확인 → 막힐 때 순서로 구성했습니다.

- 이 문서의 명령은 bash(macOS·Linux 터미널, Git Bash) 기준입니다.
- `\`로 줄을 잇는 여러 줄 명령은 bash와 Git Bash 전용이라 PowerShell에서는 동작하지 않습니다. Windows에서는 Git for Windows에 포함된 Git Bash를 사용합니다.
- 한 줄 명령의 PowerShell 대응은 [conventions/git.md](../conventions/git.md) "브랜치 흐름"을 참고합니다.

본문 예시의 `dev`는 각 저장소의 기본 브랜치로 바꿔 읽습니다. 기본 브랜치가 `main`인 저장소라면 `dev` 대신 `main`을 씁니다.

| 저장소 | 기본 브랜치 | 커밋 형식 | 커밋 훅 설치 |
|---|---|---|---|
| backend | `dev` | `type: 설명 (#번호)` | `git config core.hooksPath .githooks` |
| product-infra | `main` | `type: 설명 (#번호)` | `git config core.hooksPath .githooks` |
| design-system | `dev` | `type: 설명 (#번호)` | `git config core.hooksPath .githooks` |
| backend-docs | `main` | `type: 설명 (#번호)` | `git config core.hooksPath .githooks` |
| frontend | `dev` | `type: 설명 (#번호)` | lefthook(`pnpm install` 때 자동 설치) |
| frontend_admin | `dev` | `type: 설명 (#번호)` | lefthook(`npm ci` 때 자동 설치) |
| engineering-playbook | `main` | `type: 설명 (#번호)` | `git config core.hooksPath .githooks` |
| frontend_recruiting_admin | `main` | 규약 없음 | 훅 없음 |

- 커밋 훅은 클론한 뒤 한 번만 설치하면 됩니다. 설치하지 않으면 로컬에서 커밋 메시지 검사가 돌지 않아 PR 단계에서야 실수를 알게 됩니다.
- `frontend`의 `pre-commit` 훅은 `pnpm format`을 실행해 결과를 자동으로 스테이징합니다. 내가 고치지 않은 파일의 포맷 변경이 섞일 수 있으니 커밋 뒤 `git show --stat`으로 파일 목록을 확인합니다.
- 허용되는 커밋 type 목록과 저장소별 PR 확인 항목은 [conventions/repos.md](../conventions/repos.md) "브랜치·커밋·PR 확인"에서 볼 수 있습니다.
- 처음 작업을 시작하기 전에 `engineering-playbook`을 최신 상태로 받아 둡니다. 확인 명령은 각 저장소 `AGENTS.md`의 "필수: engineering-playbook 먼저 받기"에 있습니다.

## 1. 이슈 받기

스프린트에서 작업을 배정받았거나 직접 할 일을 만들어야 할 때의 순서입니다.

1. 팀 Notion에서 Ticket을 확인합니다(Epic과 Sprint가 연결돼 있는지 함께 봅니다). 원문은 [process/dev-cycle.md](dev-cycle.md)에 있습니다.
2. GitHub 조직 Project 보드 "BOAZ-website project"에서 내 이슈를 찾습니다. 없으면 새로 만듭니다.
3. 이슈를 만들 때는 `gh issue create` 대신 `tools/new-issue.sh`를 씁니다. 필수 값 6개(Assignee, 라벨, Type, Priority, 보드 편입, Project)를 한 번에 채워 줍니다.

```bash
# engineering-playbook 폴더에서 실행
tools/new-issue.sh -R backend -t "[Feat] 출결 조회 API" -P High \
  -j "관리자 페이지 개발" -b body.md
# 이미 만든 이슈의 빈 값 채우기: 처음과 같은 인자에 -r <번호>를 붙임
```

### 확인
- 이슈 사이드바에 Assignee, Labels, Type, Fields(Priority), Projects가 모두 채워져 있는지 확인합니다.
- 이슈 본문 체크리스트에는 머지 전에 확인할 수 있는 완료 조건만 적혀 있어야 합니다.

### 막힐 때
- 보드에 넣을 권한이 없으면 PM에게 알립니다.
- 작업이 PR 여러 개로 나뉠 것 같으면 `-p 상위번호` 옵션으로 하위 이슈를 만듭니다. 처음부터 작은 작업이면 하위 이슈 없이 체크리스트로 적습니다. PR을 하위 이슈마다 올릴지 하나로 묶을지는 [conventions/issue-pr.md](../conventions/issue-pr.md) "PR 단위 판단" 표로 정합니다.

규칙 원문: [conventions/issue-pr.md](../conventions/issue-pr.md) "이슈", "분류 방식", "분류 기준"

## 2. 브랜치 만들기와 첫 push

이슈를 정하고 작업을 시작하는 단계입니다. 아래 예시는 이슈 번호 12번, 로그인 API 작업을 가정합니다.

```bash
# 저장소 폴더에서. dev 대신 저장소 기본 브랜치를 씀
git status --short --branch          # 변경이 없는지 확인
git fetch origin +refs/heads/dev:refs/remotes/origin/dev && git switch --no-track -c feat/12-login-api origin/dev
git push -u origin feat/12-login-api   # 첫 push. 이후에는 git push만 씀
```

- 브랜치 이름은 `type/이슈번호-영어-소문자-설명` 형식입니다. `type`은 이슈 제목의 `[Type]`과 맞춰 소문자(`feat`, `fix`, `docs`, `refactor`, `style`, `test`, `chore`)로 씁니다.
- `type/#12-설명` 형식도 허용되지만 새 브랜치는 `#` 없이 만듭니다. `#`가 들어간 브랜치 이름을 명령줄에 쓸 때는 셸 오작동을 막기 위해 작은따옴표로 감쌉니다.
- `git pull`은 쓰지 않습니다. 개인 git 설정에 따라 의도치 않게 rebase되거나 명령이 멈출 수 있습니다.

### 확인
- `git branch -vv`를 실행했을 때 현재 브랜치의 업스트림이 `origin/dev`가 아니라 `origin/feat/12-login-api`로 잡혀 있는지 확인합니다.
- 최신 `origin/dev`에서 브랜치를 땄는지 `git log --oneline -3`으로 확인합니다.

### 막힐 때

| 증상 | 원인과 조치 |
|---|---|
| `fatal: ... is not a commit` | `fetch`가 실패한 상태입니다. 네트워크와 로그인 상태를 확인하고 명령을 다시 실행합니다 |
| `git push`가 "no upstream branch"로 실패 | 첫 push 때 `-u origin <브랜치>`를 빠뜨렸습니다. 위 명령 그대로 다시 push합니다 |
| `dev`로 push하려고 함 | `--no-track` 없이 브랜치를 만들어 업스트림이 `origin/dev`로 잡혔습니다. `git push -u origin feat/12-login-api`로 업스트림을 바꿉니다 |
| 번호 없는 브랜치를 만들었음 | 첫 push 전이라면 `git branch -m feat/12-login-api`로 이름을 바꾸고 그대로 진행합니다 |

규칙 원문: [conventions/git.md](../conventions/git.md) "브랜치", "브랜치 흐름"

## 3. 커밋 나누기와 메시지

변경이 쌓이면 커밋으로 남깁니다. 커밋 1건에는 변경 목적 1가지만 담습니다.

```bash
git status --short                 # 바뀐 파일 확인
git add -p                         # 덩어리(hunk)별로 골라 담기. y 담기, n 건너뛰기, s 더 쪼개기
git diff --staged                  # 담긴 내용 확인
git commit -m "feat: 로그인 API 구현 (#12)"
git show --stat                    # 방금 커밋의 파일 목록 확인
```

메시지 형식은 0절 표를 따릅니다.

| 구분 | 메시지 | 이유 |
|---|---|---|
| 좋음 | `feat: 로그인 API 구현 (#12)` | type, 한국어 설명, 이슈 번호 순서가 정확합니다 |
| 좋음 | `fix: 토큰 만료 시 401 응답 누락 수정 (#12)` | 무엇을 고쳤는지 바로 드러납니다 |
| 좋음 | `docs: git 규칙의 브랜치 설명 정리 (#155)` | 문서 변경임을 분명히 적었습니다 |
| 나쁨 | `update` · `수정` · `Update README.md` | type과 이슈 번호가 없고 내용도 알 수 없습니다 |
| 나쁨 | `feat: 로그인 구현하고 포맷도 정리하고 의존성도 올림 (#12)` | 변경 3가지가 한 커밋에 섞였습니다 |
| 나쁨 | `hotfix: 로그인 오류 수정 (#12)` | `hotfix`는 커밋 type이 아니므로 `fix`로 써야 합니다(PR 제목만 `[Hotfix]`) |
| 나쁨 | `Feat: 로그인 (12)` | type은 소문자, 이슈 번호는 `(#12)` 형식이어야 합니다 |

- 포맷 변경이나 파일 이동은 기능 변경과 같은 커밋·PR에 섞지 않습니다.
- 이미 원격에 올린 커밋 메시지는 고치지 않습니다. 강제 push가 필요해지기 때문입니다. 다음 커밋부터 바로잡으면 됩니다. 이미 올린 커밋에서 AI 표기를 발견하면 [conventions/ai-usage.md](../conventions/ai-usage.md) "AI 표기 검사"의 방법으로 고칩니다.

### 확인
- `git log --oneline origin/dev..HEAD`에 내 커밋만 보이고 각 줄이 `type: 설명 (#번호)` 형식인지 확인합니다.

### 막힐 때
- 커밋 메시지 훅이 실패하면 9절 "커밋 메시지 훅 실패"를 봅니다.
- 새로 만든 파일은 `git add -p`에 나오지 않으므로 먼저 `git add <파일>` 또는 `git add -N <파일>`로 추가합니다.
- 한 파일 안에 서로 다른 변경이 섞였으면 `git add -p` 도중 `s`를 눌러 덩어리를 더 쪼갭니다.

규칙 원문: [conventions/git.md](../conventions/git.md) "커밋"

## 4. dev 반영과 충돌 해결

작업 도중 `dev`에 새 변경이 들어왔거나 PR 화면에 충돌 안내가 떴을 때의 순서입니다. 충돌이 없어도 PR을 올리기 전에 한 번 반영해 둡니다.

```bash
git status --short                   # 커밋하지 않은 변경이 있으면 먼저 커밋
git fetch origin +refs/heads/dev:refs/remotes/origin/dev && git merge --ff origin/dev
```

- 최신 변경은 반드시 머지로 반영합니다. rebase와 강제 push(`push --force`)는 쓰지 않습니다.
- 충돌이 없으면 fast-forward되거나 머지 커밋이 자동으로 생깁니다. 머지 커밋 제목은 git 기본값(`Merge remote-tracking branch 'origin/dev' into feat/12-login-api`)을 그대로 두면 되고 이슈 번호를 붙이지 않아도 됩니다.
- 반영이 끝나면 `git push`로 올립니다.

### 충돌이 났을 때

1. `git status`에서 `both modified:`로 표시된 파일을 확인합니다.
2. 파일을 열어 아래처럼 표시된 충돌 구간을 찾습니다.

```text
<<<<<<< HEAD
내 브랜치의 내용
=======
dev에서 들어온 내용
>>>>>>> origin/dev
```

3. 두 내용을 읽고 남길 최종 코드로 고칩니다. 한쪽만 고르거나 둘을 합친 뒤 `<<<<<<<`, `=======`, `>>>>>>>` 줄은 모두 지웁니다.
4. 충돌 표식이 남아 있지 않은지 `git grep -n -E '^(<<<<<<<|=======|>>>>>>>)'`로 확인합니다.
5. 빌드와 테스트를 다시 돌립니다. 실행 명령은 각 저장소 README에, PR 전 필수 확인 명령은 0절의 [conventions/repos.md](../conventions/repos.md) 링크에 있습니다.
6. 해결한 파일을 스테이징하고 머지를 마무리한 뒤 push합니다.

```bash
git add <충돌을 해결한 파일>
git commit                           # 기본 머지 메시지를 그대로 저장
git push
```

### 확인
- `git status`에 `nothing to commit, working tree clean`이 나오고 PR 화면의 충돌 안내가 사라졌는지 확인합니다.

### 막힐 때
- 머지를 도중에 취소하고 싶으면 `git merge --abort`를 실행합니다. 머지 시작 전 상태로 깔끔하게 돌아갑니다.
- 다른 사람이 쓴 코드와 충돌해 어느 쪽이 맞는지 모르겠다면 `git log -- <파일>`로 작성자를 확인해 직접 묻거나 리뷰어에게 확인합니다. 모르는 채로 한쪽을 지우면 안 됩니다.
- `schema.d.ts`나 잠금 파일 같은 자동 생성 파일은 손으로 합치지 않습니다. 최신 `dev` 파일을 받아 둔 뒤 생성 명령을 다시 실행합니다.

규칙 원문: [conventions/git.md](../conventions/git.md) "브랜치 흐름"

## 5. PR 올리기

작업과 `dev` 반영, 로컬 빌드·테스트 확인까지 끝났을 때의 순서입니다.

1. `git push`로 브랜치를 원격에 올립니다.
2. GitHub에서 PR을 엽니다. 대상 브랜치는 저장소 기본 브랜치로 고릅니다(기본 브랜치가 `dev`인 저장소는 기능 PR을 `main`으로 보내지 않습니다).
3. 제목은 `[Type] 내용` 형식으로 적습니다. 예: `[Feat] 로그인 API 구현`
4. 아래 표에 맞춰 PR 템플릿의 각 칸을 채웁니다.
5. 오른쪽 사이드바에서 Assignees에 본인을, Reviewers에 본인이 아닌 팀원을 지정합니다.
6. 리뷰어를 지정한 직후 팀 소통 채널(카카오톡)로 해당 리뷰어에게 리뷰를 요청합니다.
   - 봇이 승인하는 짧은 문서 PR이라면 5번의 리뷰어 지정과 이 요청을 생략할 수 있습니다([conventions/code-review.md](../conventions/code-review.md) "봇 승인 대상 PR").
   - 검사 결과를 기다리지 않고 바로 보냅니다.
   - 메시지에는 PR 링크와 한 줄 요약을 적습니다. 급한 건이라면 기한(hotfix는 당일)도 함께 적고 GitHub 알림만으로 끝내지 않습니다.
7. PR 검사 목록에서 `repo-rule-keeper`가 성공했는지 확인합니다. 실패를 고치는 동안에도 리뷰는 함께 진행할 수 있습니다.

### 템플릿 칸별 작성 방법

| 칸 | 쓰는 법 | 예 |
|---|---|---|
| 개요 | 같은 저장소의 이슈를 `Closes #번호` 형식으로 1개만 적습니다 | `* Issue Number: Closes #12` |
| 주요 변경 사항 | 바뀐 내용을 한두 줄씩 정리합니다 | `- 로그인 API 추가` |
| 상세 내용 | 문제, 해결 방식, 확인 방법을 적습니다. 테스트가 없거나 화면 변경처럼 자동 테스트가 닿지 않는 부분은 수동 확인 절차와 결과를 적습니다([conventions/code-review.md](../conventions/code-review.md) "변경 종류별 테스트 기준") | `- 확인: 로컬에서 로그인 후 토큰 발급 확인` |
| 확인 | 모든 항목을 체크합니다. 해당 없으면 확인 뒤 `→ 해당 없음(사유: …)`, 끝내지 못한 일은 하위 이슈를 만든 뒤 `→ 후속 #번호(사유: …)`, 다른 곳에서 끝냈으면 `→ #번호에서 처리`를 항목 뒤에 적고 체크합니다([conventions/issue-pr.md](../conventions/issue-pr.md) "체크리스트 완료와 머지·종료") | |
| 저장소별 확인 | 저장소 고유 항목을 확인하고 체크합니다 | backend: 엔티티 변경 시 마이그레이션 파일 |
| 참고 | 리뷰어가 알아야 할 내용을 적습니다. 없으면 이 칸을 지웁니다 | `앞 PR #11 위에 쌓음`, `함께 넣은 수정: README 오탈자` |

### 초안 PR
- 작업 도중 방향을 먼저 확인받고 싶다면 PR 생성 시 `Create draft pull request`를 선택합니다. 초안 PR은 머지할 수 없고 리뷰 의무도 없습니다.
- 준비가 끝나면 PR 화면에서 `Ready for review`를 눌러 일반 PR로 전환하고 리뷰어를 지정합니다([conventions/code-review.md](../conventions/code-review.md) "초안 PR").

### 확인
- PR 검사 목록에서 `repo-rule-keeper`와 저장소 CI가 모두 통과했는지 확인합니다.
- PR 변경량은 400줄 안팎을 권장합니다. 400줄을 넘겼다면 본문에 이유를 적어 둡니다.

### 막힐 때
- 검사가 실패하면 6절을 확인합니다.
- PR을 올리고 보니 이슈를 안 만들었다면, 이슈를 먼저 만든 뒤 PR 본문의 `Closes` 줄을 채웁니다.
- 오탈자·링크·표기 같은 작은 문서 수정은 따로 이슈와 PR을 만들지 않고 관련 작업의 마지막 PR에 함께 넣어도 됩니다. 이때 본문 참고 칸에 `함께 넣은 수정: <내용>`을 적습니다.

규칙 원문: [conventions/issue-pr.md](../conventions/issue-pr.md) "PR", "템플릿"

## 6. 검사 실패 대응

PR 검사 목록에 빨간 X가 떴을 때의 해결 순서입니다.

1. PR 검사 목록에서 어느 규칙이 실패했는지 확인합니다. 공개 저장소는 `repo-rule-keeper / 제목`처럼 규칙별로, 비공개 저장소는 `repo-rule-keeper` 상태 설명에 원인이 나옵니다.
2. [process/repo-rule-keeper.md](repo-rule-keeper.md) 4절 표에서 같은 문구를 찾아 안내대로 고칩니다.
3. 고치면 자동으로 다시 검사합니다. 자동 재실행이 안 되면 Actions 실행 화면에서 `Re-run all jobs`를 누릅니다.

### 확인
- 최종 커밋 상태인 `repo-rule-keeper`가 성공이면 통과입니다.
- 연결 이슈 체크리스트를 뒤늦게 체크해 통과했더라도 이전 실행의 "규칙 검사" 잡에는 빨간 X가 남아 있을 수 있습니다. 머지 가능 여부는 잡 표시가 아니라 최종 커밋 상태로 판정합니다([process/repo-rule-keeper.md](repo-rule-keeper.md) 6절).
- 공개 저장소에서는 재검사가 최종 상태와 함께 규칙별 상태(`repo-rule-keeper / 체크리스트`, `dev` 기본 저장소의 `main` 대상 PR은 `repo-rule-keeper (main) / 체크리스트`)도 갱신합니다. 다만 규칙별 상태는 기록에 실패하면 이전 값이 남을 수 있으므로 항상 최종 상태를 기준으로 봅니다.

### 막힐 때
- 빌드·lint·테스트 같은 저장소 CI 실패는 Actions 로그에서 첫 번째 오류 줄을 찾은 뒤 로컬에서 같은 명령으로 재현해 고칩니다.
- 검사 자체의 오작동으로 보이면 PM에게 알립니다. 룰셋 우회는 `master` 팀만 할 수 있고 평소에는 쓰지 않습니다.

## 7. 리뷰 받기

리뷰어를 지정하고 응답을 기다리거나 피드백을 받았을 때의 흐름입니다.

- 리뷰어의 첫 응답 기한은 평일 기준 2일 이내, hotfix는 당일입니다. 기한이 지나도 응답이 없으면 카카오톡으로 리뷰 요청을 보냈는지 먼저 확인한 뒤 PM에게 알려 리뷰어를 다시 지정받습니다. 셀프 머지는 금지입니다.
- `Re-request review`를 누를 때도 카카오톡으로 다시 알립니다.
- 리뷰 코멘트의 `[필수]`는 머지 전에 반드시 반영합니다. `[제안]`은 작성자가 반영 여부를 판단하며 머리말이 없으면 `[제안]`으로 봅니다.

### Request changes를 받았을 때

1. 코멘트마다 코드를 고치거나, 고치지 않을 때는 `반영 안 함: <이유>` 답글을 남깁니다. `[필수]` 항목은 반드시 고칩니다.
2. 수정 커밋을 push합니다. 아직 승인 전이므로 여러 번 나눠 올려도 됩니다.
3. 해결한 대화마다 `Resolve conversation`을 눌러 닫습니다.
4. 사이드바 Reviewers 옆의 `Re-request review`(원형 화살표)를 눌러 재검토를 요청하고 카카오톡으로 알립니다.
5. 재요청 뒤 평일 2일(장애 hotfix는 즉시) 안에 답이 없으면 PM에게 알립니다. PM이 대체 리뷰어를 정하고 대체 리뷰어가 `[필수]` 반영을 확인해 승인하면 PM이나 `master` 팀원이 기존 Request changes를 해제(dismiss)합니다([conventions/code-review.md](../conventions/code-review.md) "Request changes 해제").

### CodeRabbit(자동 AI 리뷰) 코멘트
- 자동 AI 리뷰는 사람 승인 수에 포함되지 않으므로 사람 승인 1명이 따로 필요합니다.
- 코멘트가 맞으면 반영합니다. 맞지 않으면 `반영 안 함: <이유>` 답글을 남긴 뒤 대화를 해결 처리합니다. 반영 기준과 리뷰 종류 선택은 [conventions/code-review.md](../conventions/code-review.md) "리뷰어 가이드"를 따릅니다.

### 승인을 받은 뒤 새 커밋을 올릴 때
- 승인 이후 새 커밋을 push하면 기존 승인이 무효화됩니다. `dev`를 반영한 머지 커밋도 새 커밋으로 취급됩니다.
- 승인 뒤에 고칠 부분이 생기면 필요한 수정을 한 번에 모아 올린 뒤 `Re-request review`로 재승인을 요청합니다.

### 확인
- 모든 대화가 해결됐고 현재 최신 커밋에 승인 1건 이상이 붙어 있는지 확인합니다.

### 막힐 때
- 리뷰어 응답이 없으면 기한(평일 2일)이 지난 뒤 PM에게 알립니다.
- 리뷰어와 의견이 갈리면 근거를 정리해 적고 PM에게 판단을 요청합니다.

규칙 원문: [conventions/code-review.md](../conventions/code-review.md) "응답 기준", "리뷰어 가이드"

## 8. 머지와 정리

승인과 검사가 모두 끝났으면 작성자가 직접 머지하고 뒤처리를 마무리합니다.

### 머지 전 체크리스트
- [ ] 현재 커밋에 승인 1건 이상이 붙어 있음(짧은 문서 PR의 봇 승인과 `backend-docs` 예외는 [conventions/code-review.md](../conventions/code-review.md) "봇 승인 대상 PR" 참고)
- [ ] `repo-rule-keeper`와 저장소 CI가 모두 성공임
- [ ] 모든 리뷰 대화가 해결됨
- [ ] PR 본문 체크리스트가 모두 체크됨
- [ ] 초안(Draft) 상태가 아님

### 머지와 정리 순서

1. `Merge pull request` 버튼을 누릅니다. 머지 방식은 merge commit만 허용합니다(squash와 rebase는 꺼져 있습니다).
2. 원격 브랜치는 머지할 때 자동으로 삭제됩니다. 남아 있다면 PR 화면에서 `Delete branch`를 누릅니다.
3. 아래 명령으로 로컬 저장소를 정리합니다.

```bash
git switch dev \
  && git fetch --prune origin \
  && git merge --ff-only origin/dev \
  && git branch -d feat/12-login-api
# 기본 브랜치로 이동(main 저장소는 main) → 원격 정보 갱신·지워진 브랜치 정리 → 로컬 dev를 최신으로 → 머지된 로컬 브랜치 삭제
# 한 단계라도 실패하면 뒤 단계는 실행되지 않음. 실패한 단계의 오류부터 해결함
```

4. 이슈 화면에서 `Closes`로 연결한 이슈가 자동으로 닫혔는지 확인합니다. 안 닫혔다면 이슈 본문 체크리스트나 `Closes` 줄에 빠진 부분이 없는지 점검합니다.
5. 이슈가 닫히고 남은 하위 이슈가 없다면 팀 Notion Ticket 상태를 바꿉니다([process/dev-cycle.md](dev-cycle.md) "티켓 생성과 배정").
   - 운영 배포가 남았으면 `QA & 테스트중`, 배포가 필요 없는 작업이면 `작업 완료`로 바꿉니다.
   - 운영 배포까지 끝나면 `배포 완료`로 바꿉니다.

### 확인
- `git branch -a`에서 머지한 브랜치가 사라졌는지 확인합니다.
- GitHub 이슈가 닫혔고 Notion Ticket에 이슈·PR 번호가 적혀 있는지 확인합니다.

### 막힐 때
- `git branch -d`가 "not fully merged" 오류를 내며 거부할 때: 마지막 push 이후 로컬에만 남은 커밋이 있다는 뜻입니다.
  1. `git log --oneline origin/dev..feat/12-login-api`로 남은 커밋을 확인합니다.
  2. 출력이 비어 있다면 `git branch -D feat/12-login-api`로 지워도 됩니다.
  3. 커밋이 보이면 지우지 말고 필요한 변경인지 확인합니다. 살려야 할 변경이라면 새 이슈와 새 브랜치를 최신 `dev`에서 만든 뒤 `git cherry-pick <해시>`로 옮깁니다. 필요 없는 변경임이 확실할 때만 `-D`로 삭제합니다.
- 앞 PR 위에 쌓은 PR이나 hotfix·릴리스 PR은 `Closes`가 자동으로 동작하지 않을 수 있습니다. 10절과 [process/release.md](release.md)를 확인합니다.

규칙 원문: [conventions/code-review.md](../conventions/code-review.md) "규칙", [conventions/issue-pr.md](../conventions/issue-pr.md) "체크리스트 완료와 머지·종료"

## 9. 실수 복구

복구를 시작하기 전에 `git status --short --branch`와 `git log --oneline -5`로 현재 상태를 먼저 확인합니다. 아직 push하지 않은 변경은 아래 방법으로 안전하게 옮길 수 있습니다.

### 잘못된 브랜치에서 커밋했을 때

새 브랜치를 만들지 않고 다른 작업 브랜치에서 커밋한 경우(push 전)입니다.

1. `git status --short` 출력이 비어 있는지 확인합니다. 커밋하지 않은 변경이 있으면 먼저 커밋하거나 `git stash`로 빼 둡니다(`reset --hard`는 커밋하지 않은 변경을 지웁니다).
2. `git log --oneline`에서 옮길 내 커밋 해시를 확인합니다. 잘못된 브랜치에 남의 커밋이 섞여 있을 수 있으니 내 커밋만 고릅니다.
3. 최신 `origin/dev`에서 새 브랜치를 만들고 내 커밋만 옮깁니다. `&&`로 연결해 중간에 실패하면 멈추게 합니다.

```bash
git fetch origin +refs/heads/dev:refs/remotes/origin/dev \
  && git switch --no-track -c feat/12-login-api origin/dev \
  && git cherry-pick <내 커밋 해시들>
```

4. 새 브랜치에 내 커밋이 모두 옮겨졌는지 확인한 뒤에만 잘못된 브랜치를 원격 상태로 되돌립니다.

```bash
git switch 잘못된브랜치 && git reset --hard origin/잘못된브랜치
```

- `git switch -c`가 "already exists"로 실패하면 같은 이름의 브랜치가 이미 있다는 뜻입니다. 기존 브랜치는 건드리지 말고 다른 이름(예: `feat/12-login-api-2`)으로 만듭니다.
- 잘못된 브랜치를 한 번도 push하지 않았다면 `origin/잘못된브랜치`가 없습니다. `git log --oneline`에서 내 첫 커밋 바로 아래 해시를 찾아 `origin/잘못된브랜치` 자리에 넣습니다.
- 옮긴 작업이 앞 브랜치의 미머지 커밋에 실제로 의존한다면 `origin/dev` 대신 앞 브랜치 위에 쌓습니다(10절).
- 커밋하지 않은 변경만 있다면 `git stash` → 올바른 브랜치로 이동 → `git stash pop` 순서로 옮깁니다.

### 로컬 main·dev에 커밋했을 때

로컬 `dev`에서 바로 작업하고 커밋한 경우입니다. `dev`에는 직접 push가 막혀 있으므로 아래 순서로 작업 브랜치에 옮깁니다.

1. `git status --short` 출력이 비어 있는지 확인합니다. 비어 있지 않으면 먼저 커밋하거나 `git stash`합니다.
2. 아래 명령을 한 번에 실행합니다. 한 단계라도 실패하면 리셋과 push가 실행되지 않습니다.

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

- `git switch -c`가 "already exists"로 실패하면 다른 브랜치 이름으로 다시 실행합니다.
- 로컬 `main`에 커밋했다면 위 명령의 `dev`를 모두 `main`으로 바꿔 실행합니다.

### push가 룰셋에 거부됐을 때

- `main`과 `dev` 직접 push는 룰셋이 거부합니다(`GH013`, "Repository rule violations"). 관리자도 예외가 없습니다.
- 위 "로컬 main·dev에 커밋했을 때" 절차대로 작업 브랜치에 옮겨 PR을 올립니다.
- 룰셋 우회는 `master` 팀만 PR 머지 때 쓸 수 있고 평소에는 사용하지 않습니다([conventions/repos.md](../conventions/repos.md) "룰셋 표준").
- 시크릿이 들어간 커밋이 push protection에 막혔다면 그 커밋을 지우고 시크릿 없이 다시 만듭니다. 이미 push됐다면 즉시 [process/incident.md](incident.md) "시크릿 유출" 절차를 따릅니다.

### 머지된 PR을 되돌릴 때

머지한 변경에 문제가 생겨 취소해야 하는 경우입니다. 기록을 지우지 않고 되돌리는 커밋을 새로 만듭니다. merge commit으로 합쳐졌으므로 `-m 1` 옵션으로 기준 부모를 지정합니다.

1. 되돌리기 이슈를 만듭니다(예: `[Fix] 로그인 변경 되돌리기`). 되돌리기도 PR 하나 = 이슈 하나 원칙을 따릅니다.
2. 되돌릴 PR 화면에서 두 가지를 확인합니다.
   - 머지 대상 브랜치: PR 제목 아래 "merged ... into `dev`" 또는 "into `main`"
   - 머지 커밋 해시: 같은 화면의 "merged commit"
3. 상황에 맞는 브랜치에서 되돌리기 커밋을 만듭니다.

| 경우 | 시작 브랜치 | PR 대상 |
|---|---|---|
| `dev`에 머지된 PR(운영 반영 전이거나 다음 릴리스에서 되돌려도 될 때) | 최신 `origin/dev`에서 `fix/*` | `dev` |
| `main`에 머지된 hotfix를 되돌리거나 운영에서 지금 바로 되돌려야 할 때 | 최신 `origin/main`에서 `hotfix/*` | `main`(머지 뒤 역머지 필요) |

`dev`에서 되돌릴 때:

```bash
git fetch origin +refs/heads/dev:refs/remotes/origin/dev \
  && git switch --no-track -c fix/130-revert-login origin/dev \
  && git revert -m 1 <머지커밋해시>
# 커밋 메시지 편집기가 열리면 type: 설명 (#번호) 형식으로 고침
git push -u origin fix/130-revert-login
```

운영(`main`)에서 바로 되돌릴 때:

```bash
git fetch origin +refs/heads/main:refs/remotes/origin/main \
  && git switch --no-track -c hotfix/130-revert-login origin/main \
  && git revert -m 1 <머지커밋해시>
git push -u origin hotfix/130-revert-login
```

- 운영에서 되돌렸다면 [process/release.md](release.md) "hotfix" 절차에 따라 `dev` 역머지 PR까지 올려야 합니다. 역머지하지 않으면 다음 릴리스 때 되돌린 변경이 운영에 다시 올라갑니다.
- `dev`가 없는 저장소는 역머지하지 않습니다. product-infra는 되돌린 PR을 머지한 뒤 `main`에서 적용합니다.
- `git revert`가 "empty"나 충돌로 멈추면 시작 브랜치가 맞는지 다시 확인합니다. 되돌릴 변경이 그 브랜치에 없으면 비어 있다고 나옵니다. `git revert --abort`로 취소하고 2단계부터 다시 진행합니다.

4. PR 제목은 대상 브랜치에 맞춰 적습니다.
   - `dev` 대상: `[Fix] 로그인 변경 되돌리기` (단순 정리면 `[Chore]`)
   - 운영 `main` 대상(`hotfix/*`): `[Hotfix]`
   - 본문에 되돌리는 PR 번호와 이유를 적고 `Closes #130`으로 새 이슈를 연결합니다.
5. 원래 이슈는 이미 닫혔으므로 다시 열지 않습니다. 재작업이 필요할 때는 새 이슈를 만듭니다.
6. `main`에 머지했다면 운영 배포 승인도 다시 거칩니다([process/release.md](release.md) "운영 배포 승인").

- 되돌린 변경을 나중에 다시 넣을 때는 되돌리기 커밋을 다시 revert하거나 새 브랜치에서 새로 만듭니다. 예전 PR 브랜치에서 그대로 이어 작업하면 변경이 반영되지 않은 것처럼 보입니다.

### 커밋 메시지 훅 실패

| 증상 | 조치 |
|---|---|
| 이슈 번호가 없다는 오류 | 메시지 끝에 `(#번호)`를 붙여 다시 커밋합니다 |
| type이 허용 목록에 없다는 오류 | 0절의 `conventions/repos.md` 링크에서 허용 type 목록을 확인해 고칩니다. `hotfix:`는 `fix:`로 씁니다 |
| 훅이 아예 실행되지 않음 | 0절의 훅 설치 명령을 실행합니다. 설치했는데도 안 돌면 `git config core.hooksPath`가 `.githooks`인지 확인합니다 |
| 커밋이 만들어지지 않음 | 훅이 실패하면 커밋은 생성되지 않고 스테이징 상태만 유지됩니다. 메시지만 고쳐 `git commit`을 다시 실행합니다 |
| `--no-verify`로 우회하고 싶음 | 우회하지 않습니다. 훅이 막는 문제는 PR 검사 단계에서도 그대로 막힙니다 |

## 10. 앞 PR 위에 쌓아야 할 때

내 앞 PR이 아직 머지되지 않았는데 그 변경에 기대는 다음 작업을 바로 시작해야 하는 예외 상황입니다. 기본은 앞 PR 머지를 기다렸다가 기본 브랜치에서 새 브랜치를 만드는 것이므로, 기다릴 수 없을 때만 이 방법을 씁니다.

- 올릴 때: 앞 PR 브랜치에서 새 브랜치를 만들고 PR 대상 브랜치도 앞 PR 브랜치로 지정합니다. 본문 참고 칸에 `앞 PR #번호 위에 쌓음`을 적습니다.
- 앞 PR 머지 전: 대상 브랜치 검사가 실패로 뜹니다. 앞 PR 브랜치로 먼저 머지되는 일을 막기 위한 정상 동작입니다. 리뷰는 이 상태로 받아도 됩니다.
- 앞 PR 머지 후: 대상 브랜치가 기본 브랜치로 자동 변경됐는지 확인합니다.
  - 필수 CI가 자동으로 돌지 않으면 PR을 닫았다가 다시 엽니다. 빈 커밋을 push하지는 않습니다.
  - CI 실행 여부와 상관없이 대상 브랜치가 바뀌면 기존 승인이 취소되므로 리뷰어에게 재승인을 요청합니다.
- 앞 PR을 머지하지 않고 닫을 때: 앞 PR 브랜치를 지우기 전에 이 PR의 대상 브랜치를 기본 브랜치로 먼저 바꿉니다.

규칙 원문: [process/repo-rule-keeper.md](repo-rule-keeper.md) 3절 "앞 PR 위에 쌓아 올린 PR", 결정 기록: [decisions/0011-stacked-pr-allowed-with-procedure.md](../decisions/0011-stacked-pr-allowed-with-procedure.md)
