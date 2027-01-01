> 담당 역할: PM | Product Engineer
> 최종 검토일: 2027-01-01
> 적용 범위: BOAZ-website 조직의 모든 저장소
> 상태: 확정

# Git 규칙

근거: `decisions/0001-convention-unification.md`, `decisions/0005-title-type-unification.md`

이 문서는 브랜치, dev→main 흐름, 커밋 원칙을 정한다. PR·이슈 제목과 이슈 연결은 `conventions/issue-pr.md`, 머지 조건은 `conventions/code-review.md`, 저장소마다 다른 값(기본 브랜치, 커밋 형식, 적용 현황)은 `conventions/repos.md`를 따른다.

## 통일 기준

### 브랜치

브랜치 이름에 이슈 번호가 있으면 브랜치만 보고 어떤 작업인지 이슈에서 바로 찾을 수 있다. 이슈를 만든 뒤 최신 `dev`에서 `feat/12-login-api`처럼 이슈 번호와 영어 소문자 설명으로 브랜치를 만들고 머지하면 바로 삭제한다.

| 항목 | 규칙 |
|---|---|
| 형식 | `type/이슈번호-짧은-설명`. `type/#이슈번호-짧은-설명`도 허용한다 |
| 예 | `feat/12-login-api` |
| `#` | 새 브랜치는 `#` 없는 형식을 권장한다. `#`가 든 기존 브랜치 이름은 그대로 두며 repo-rule-keeper도 검사하지 않는다(결정 0013) |
| 번호 없는 브랜치 | `dev`(릴리스 PR), `hotfix/back-merge-*`(역머지 PR), 이슈 없이 먼저 올리는 장애 hotfix의 `hotfix/짧은-설명`, 하네스 동기화 봇의 `chore/harness-sync`만 허용한다. 그 밖의 작업 브랜치에는 번호를 붙인다. 장애 hotfix는 복구 뒤 24시간 안에 이슈를 만들어 PR 본문에 번호를 적는다(`process/release.md` "hotfix") |
| 설명 | 영어 소문자와 하이픈만 사용한다 |
| 보호 브랜치 | `main`, `dev`. 직접 커밋·push 금지 |
| 삭제 | PR을 머지하거나 머지 없이 닫으면 그 작업 브랜치를 즉시 삭제한다(`main`, `dev` 제외). 원격 브랜치는 저장소 설정 "Automatically delete head branches"로 자동 삭제하고 로컬 브랜치는 작업자가 `git fetch --prune` 뒤 `git branch -d`로 지운다 |

- 저장소마다 기본 브랜치가 다르다(`dev` 또는 `main`). 목록은 `conventions/repos.md`에서 확인한다.

### 브랜치 흐름

기본 모델은 Git Flow를 줄인 형태다. `main`(운영)·`dev`(통합)·작업 브랜치·`hotfix/*`를 쓰며 Git Flow의 `release/*` 브랜치는 쓰지 않는다(릴리스는 `dev` → `main` PR). 운영에 들어가는 경로를 두 가지로 제한해야 리뷰를 거치지 않은 변경이 `main`에 들어가지 않으며 PR 1건에 이슈 1건만 담아야 리뷰 범위가 분명해지고 문제가 생겼을 때 원인을 찾기 쉽다. `main`만 쓰는 저장소는 아래 예외를 따른다.

| 작업 | 분기 | PR 대상 | 머지 후 |
|---|---|---|---|
| 일반 작업 | `dev` | `dev` | 브랜치 삭제 |
| 앞 PR 위에 쌓은 작업(예외) | 앞 PR 브랜치 | 앞 PR 브랜치. 앞 PR 머지 뒤 `dev`로 자동 변경 | 브랜치 삭제 |
| 릴리스 | `dev` | `main` | 없음. PR 제목은 `[Release] dev → main 릴리스 (#이슈, ...)` |
| hotfix | `main`에서 `hotfix/*` | `main` | `dev`에 역머지 |

#### main 반영 경로와 보호

- `main`에 변경이 들어가는 경로는 두 가지뿐이다(결정 0001).
  - 릴리스: `dev` → `main` PR
  - hotfix: `hotfix/*` → `main` PR
- 그 밖의 브랜치(`feat/*`, `fix/*` 등)에서 `main`으로 PR을 올리지 않는다. 운영에 바로 반영해야 하는 변경은 반드시 `main`에서 `hotfix/*` 브랜치를 만들어 올린다.
- 예외: `main`만 쓰는 저장소(product-infra, engineering-playbook, backend-docs, frontend_recruiting_admin)는 `dev` 없이 모든 PR을 `main` 대상으로 올린다. 위 두 경로 규칙은 적용하지 않는다.
  - product-infra의 장애 hotfix는 `hotfix/*` 브랜치에서 올리며 역머지하지 않는다(`products/infra.md` "인프라 hotfix 경로").
- 저장소별 브랜치 모델(기본 브랜치, `dev` 유무)의 원천은 `conventions/repos.md` 하나다. 이 문서와 다르면 `conventions/repos.md`를 따른다.
- `main` 직접 push는 관리자도 예외 없이 금지한다. 룰셋 우회는 `master` 팀이 PR 머지 때만 쓴다(`conventions/repos.md` "룰셋 표준").
- 대상 브랜치 규칙은 repo-rule-keeper가 검사한다([issue-pr.md](issue-pr.md) "PR 검사").
- 저장소별 룰셋으로 `main` 직접 push를 막고 필수 검사로 머지를 차단한다.
  - 커밋 상태 이름은 PR 대상이 기본 브랜치이면 `repo-rule-keeper`, 아니면 `repo-rule-keeper (<대상>)`이다.
  - `dev`가 기본인 저장소의 `main` 룰셋은 `repo-rule-keeper (main)`을 필수로 지정한다(`conventions/issue-pr.md` "PR 검사", `conventions/repos.md` "룰셋 표준").
  - 저장소별 적용 현황과 일정은 `conventions/repos.md`에서 확인한다.

#### 작업 브랜치·hotfix 역머지·충돌 해결

- hotfix 역머지: `main` 머지 뒤 최신 `dev`에서 `hotfix/back-merge-main-into-dev` 브랜치를 만들어 `dev` 대상 PR을 올린다.
  - `main` PR을 올리면서 같은 브랜치로 `dev` PR을 미리 함께 올려 둔 경우(backend 선례)에는 그 PR을 쓴다.
  - 명령은 `process/release.md` "hotfix"를 따른다.
  - 머지한 hotfix 원격 브랜치는 자동 삭제되므로 역머지에 쓸 새 브랜치를 만든다.
- 작업 브랜치는 기본 브랜치에서 만드는 것이 기본이다. 머지되지 않은 다른 작업에 기대는 작업은 앞 PR 머지를 기다린다.
  - 기다릴 수 없으면 앞 PR 브랜치에서 만들어 앞 PR 브랜치를 대상으로 PR을 올린다(앞 PR 위에 쌓아 올린 PR).
  - 앞 PR 머지 전에는 대상 브랜치 검사가 실패하고 머지 뒤에는 승인이 취소돼 재승인이 필요하다.
  - 올리는 방법과 앞 PR 머지 뒤 할 일은 `process/repo-rule-keeper.md` 3절 "앞 PR 위에 쌓아 올린 PR"을 따른다.
- PR 1건에는 이슈 1건의 변경만 포함한다(연결 방법은 `conventions/issue-pr.md` "PR 제목과 이슈 연결"). 하위 이슈를 상위 이슈 PR 하나로 묶는 예외는 `conventions/issue-pr.md` "PR 단위 판단"을 따른다(결정 0016).
- `dev`에는 완성된 변경만 올린다. 미완성 작업은 자기 브랜치에 유지한다.
- 충돌 시 최신 `dev`를 작업 브랜치에 머지한다. rebase와 강제 push는 금지한다.
  - 머지 커밋 제목은 git 기본값(`Merge remote-tracking branch 'origin/dev' into …`)을 그대로 써도 된다.
  - 충돌 해결 절차는 `process/work-guide.md` 4절을 따른다.

#### 기준 브랜치 최신 변경 받기

- 기준 브랜치의 최신 변경은 아래 명령으로 받는다.
  - 받을 브랜치를 refspec으로 적어 저장소의 fetch 설정(`remote.origin.fetch`)과 관계없이 `origin/dev`가 갱신되게 한다.
  - `git pull`은 개인 설정(`pull.rebase`, `pull.ff`)에 따라 rebase되거나 멈추므로 쓰지 않는다.
  - `main`만 쓰는 저장소는 `dev`를 `main`으로 바꿔 쓴다.
  - 저장소 문서와 스크립트도 이 명령을 쓴다.
  ```bash
  # 새 작업 브랜치 만들기
  git fetch origin +refs/heads/dev:refs/remotes/origin/dev && git switch --no-track -c feat/12-login-api origin/dev
  # 첫 push(같은 이름의 원격 브랜치를 업스트림으로 설정)
  git push -u origin feat/12-login-api
  # 작업 중 최신 dev 반영(충돌 해결 포함)
  git fetch origin +refs/heads/dev:refs/remotes/origin/dev && git merge --ff origin/dev
  ```
- 위 명령은 bash(Git Bash, macOS·Linux 터미널)와 PowerShell 7 이상에서 쓴다.
  - Windows에 기본으로 깔린 Windows PowerShell 5.1은 `&&`를 지원하지 않아 구문 오류로 아무 명령도 실행되지 않으므로 아래 명령을 쓴다.
  - 받기가 실패하면 `$LASTEXITCODE`가 0이 아니어서 다음 명령을 실행하지 않는다.
  ```powershell
  # 새 작업 브랜치 만들기
  git fetch origin +refs/heads/dev:refs/remotes/origin/dev; if ($LASTEXITCODE -eq 0) { git switch --no-track -c feat/12-login-api origin/dev }
  # 첫 push
  git push -u origin feat/12-login-api
  # 작업 중 최신 dev 반영
  git fetch origin +refs/heads/dev:refs/remotes/origin/dev; if ($LASTEXITCODE -eq 0) { git merge --ff origin/dev }
  ```

- 받기(`fetch`)와 다음 명령을 `&&`(Windows PowerShell 5.1은 `if ($LASTEXITCODE -eq 0)`)로 잇는다. 네트워크 오류 등으로 받기가 실패하면 오래된 `origin/dev`로 브랜치를 만들거나 병합하지 않고 멈춘다.
- 저장소는 `--single-branch` 없이 클론한다. 단일 브랜치 클론은 클론한 브랜치만 받도록 fetch 설정이 잡히므로 위 명령 밖에서 `git fetch`·`git switch <브랜치>`로 다른 브랜치(`dev`, 리뷰할 PR 브랜치)를 받거나 바꿀 수 없다.
- backend의 commit-msg 훅은 커밋 메시지 끝의 (#이슈번호)를 검사하며 브랜치 이름은 검사하지 않는다.
- 브랜치 이름에 `#`가 든 경우(`type/#12-설명`)에는 두 셸 모두에서 브랜치 이름을 작은따옴표로 감싼다. 셸마다 `#`를 주석이나 특수 문자로 읽는 조건이 달라 따옴표로 감싸는 편이 안전하다.
- 새 브랜치는 `--no-track`으로 만들고 첫 push를 `-u origin <브랜치>`로 한다.
  - 그냥 `switch -c ... origin/dev`로 만들면 업스트림이 `origin/dev`로 잡혀 인자 없는 `git push`는 기본 `push.default=simple`에서 실패하고 `push.default=upstream`에서는 보호 브랜치 `dev`로 push를 시도한다.
- 병합에는 `--ff`를 붙인다. `git merge`도 개인 설정(`merge.ff`)을 따르므로 `--ff`가 이 설정보다 우선해 뒤처지기만 했으면 fast-forward하고 갈라졌으면 병합 커밋을 만든다.
  - `merge.ff=only`이면 작업 브랜치와 `dev`가 갈라졌을 때 멈춘다.
  - `merge.ff=false`이면 뒤처지기만 해도 병합 커밋을 만든다.
- `--no-track`과 `--ff` 동작을 확인한 기록은 `decisions/0013-work-guide-and-branch-rules.md`에 있다.

#### 이슈 없는 작은 문서 수정

- 이슈가 없는 작은 문서 수정(오탈자, 링크, 표기)은 따로 이슈·PR을 만들지 않고 관련 작업이 끝나는 마지막 PR에 함께 넣는다(결정 0013).
- 그 PR 본문에 `함께 넣은 수정: <내용>` 한 줄을 적는다.
- 관련 작업이 없거나 규칙·절차를 바꾸는 수정은 일반 흐름대로 이슈와 PR을 만든다.

### 커밋

커밋 메시지에 type과 이슈 번호가 있으면 기록만 보고 변경 종류와 관련 이슈를 알 수 있다.

| 항목 | 규칙 |
|---|---|
| 형식 | `type: 설명` 꼴. type은 결정 0022의 11종(feat fix docs style refactor test chore ci build perf revert)이며 소문자만 쓴다 |
| 적용 대상 | 표준 저장소 8개(`conventions/repos.md`) 중 규약 없는 frontend_recruiting_admin을 뺀 7개(backend, frontend, frontend_admin, product-infra, backend-docs, engineering-playbook, design-system)와 backend-load-test, 조직 `.github` 저장소 |
| 대상 제외 | 표준 밖 저장소(`front_admin` 등). 저장소별 값은 `conventions/repos.md`를 따른다 |
| 이슈 번호 | `(#이슈번호)`를 끝에 적는다. 필수 여부는 저장소마다 다르며 `conventions/repos.md` "브랜치·커밋·PR 확인"과 같다 |
| 예 | `feat: 로그인 API 구현 (#12)` |
| 언어 | 설명은 한국어 |
| 단위 | 커밋 1건에 변경 1가지. 한 커밋에 서로 다른 변경을 섞지 않는다 |

저장소별 이슈 번호 필수 여부와 강제 수단은 아래와 같다.

| 저장소 | 이슈 번호 | 강제 수단 |
|---|---|---|
| backend, product-infra, design-system, backend-docs, engineering-playbook, backend-load-test, .github | 필수 | `commit-msg` 훅(`git config core.hooksPath .githooks` 설정 필요) |
| frontend_admin | 필수 | lefthook `commit-msg` 훅(`scripts/check-commit-msg.mjs`, `npm ci` 때 설치) |
| frontend | 필수 | lefthook이 실행하는 `commitlint.config.ts`(자체 스크립트) |
| frontend_recruiting_admin | 규약 없음 | 없음 |

- merge 커밋(`Merge pull request …`, `Merge remote-tracking branch …`)과 자동 생성 revert 커밋에는 번호를 요구하지 않는다(backend 훅은 통과시킨다). 하네스 동기화 봇의 커밋도 번호를 적지 않는다(결정 0048).
- 커밋 type은 결정 0022로 통일했다. 이슈 번호 필수 여부와 훅 유무는 저장소별로 유지한다. PR·이슈 제목 형식은 모든 저장소가 같다(`decisions/0005-title-type-unification.md`, `decisions/0022-commit-type-unification.md`).
- `hotfix`는 커밋 type이 아니다. hotfix 브랜치의 커밋은 `fix` 등 그 저장소가 허용하는 type으로 쓰고 PR 제목만 `[Hotfix]`로 쓴다(backend 훅은 `hotfix:` 커밋을 거부한다).
- 커밋 훅은 건너뛰지 않는다(`--no-verify` 금지). 훅이 거절하면 메시지를 고쳐 다시 커밋한다.
- frontend_recruiting_admin을 뺀 위 저장소의 `commit-msg` 훅은 줄 맨 앞에 있는 AI 공동 작성자·생성 도구 표기도 거절한다. 사람 공동 작성자는 통과한다(`conventions/ai-usage.md`).
- 기존 커밋 기록은 수정하지 않는다.
