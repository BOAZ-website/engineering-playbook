> 담당 역할: PM | Product Engineer
> 최종 검토일: 2026-12-28
> 적용 범위: BOAZ-website 조직의 새 저장소
> 상태: 확정

# 새 저장소 만들기와 공통 환경 적용

GitHub에서 저장소를 만들고 clone한 뒤 `tools/setup-repo.sh`를 실행해 공통 환경을 적용합니다. 1번부터 6번까지 순서대로 진행하고 막히면 7번을 봅니다. 항목별 기준은 [conventions/repos.md](../conventions/repos.md) "새 저장소 추가"에 있습니다.

## 1. 스크립트가 하는 일

| 구분 | 내용 |
|---|---|
| 스크립트가 하는 것 | 빈 저장소의 README 첫 커밋, `dev` 생성과 기본 브랜치 지정, 머지 방식과 브랜치 자동 삭제, Actions 읽기 전용, `master` 팀 push 권한, 라벨, 보안 설정, 하네스 파일을 담은 이슈와 PR, 룰셋과 Actions 정책(공개 저장소), 로컬 커밋 훅 |
| 사람이 하는 것 | 기수 팀 권한, 빈칸 채우기, PR 승인과 머지, 앱 설치와 신뢰 정책, 저장소 목록 추가, CI 필수 검사 추가 |
| 만들지 않는 것 | 테스트·빌드·배포 워크플로, 서비스 코드, `LICENSE`, `.gitignore`, `dependabot.yml`, Dependabot 봇 승인 |

PR을 머지한 빈 공개 저장소에는 아래 파일이 있습니다. `README.md`는 PR이 아니라 첫 커밋으로 들어갑니다.

```text
<저장소>/
├── README.md
├── AGENTS.md
├── CLAUDE.md
├── .githooks/
│   └── commit-msg
└── .github/
    ├── CODEOWNERS
    ├── PULL_REQUEST_TEMPLATE.md
    └── workflows/
        ├── repo-rule-keeper.yml
        ├── repo-rule-keeper-issue.yml
        └── docs-approve.yml
```

- 비공개 저장소에는 `docs-approve.yml`이 없습니다.
- lefthook 설정이 있는 저장소에는 `.githooks/`를 넣지 않습니다.
- 이슈 템플릿은 조직 `.github` 저장소의 기본값이 자동으로 적용되므로 넣지 않습니다.

이미 쓰던 저장소에 실행할 때는 아래를 먼저 알아 둡니다.

- 있던 파일과 룰셋은 덮어쓰지 않습니다. 같은 이름 라벨의 색과 설명, 기존 Actions 정책도 그대로 둡니다.
- 머지 방식, Actions 기본 권한, 보안 설정은 기준에 맞게 바꿉니다.
- 작업 종류 라벨을 추가하고 이슈·PR에 쓰이지 않은 GitHub 기본 라벨은 삭제합니다.
- 기존 작업에 영향이 있는 변경에는 "바꿀 것"에 `주의:`가 함께 표시됩니다. 머지 방식, Actions 기본 권한, 룰셋 생성이 대상입니다.
- 기본 브랜치가 `main`에서 `dev`로 바뀌면, 대상이 "기본 브랜치"로 지정된 기존 룰셋도 `dev`에 적용되어 `main` 보호가 풀릴 수 있습니다. 적용한 뒤 Settings > Rulesets에서 `main`을 보호하는 룰셋이 있는지 확인합니다.

## 2. 시작 전 준비

1. 권한을 확인합니다. 저장소 생성은 조직 Owner만 할 수 있고([org/access.md](../org/access.md)) 스크립트를 실행하는 계정에는 그 저장소의 admin 권한이 있어야 합니다. Owner가 아니면 Owner에게 요청합니다.
2. gh 로그인과 scope를 확인합니다. 출력의 scope에 `repo`, `read:org`, `workflow`, `project`가 있어야 합니다.
   ```bash
   gh auth status
   gh auth refresh -h github.com -s read:org,workflow,project   # 빠진 scope가 있을 때
   ```
3. gh 2.80 이상, git, jq가 있는지 확인합니다.
   ```bash
   gh --version
   git --version
   jq --version
   ```
4. 작업 공간 폴더에 engineering-playbook을 최신으로 받습니다.
   폴더가 있으면 `main`으로 바꾼 뒤 최신으로 받습니다.
   ```bash
   git -C engineering-playbook switch main
   git -C engineering-playbook pull --ff-only
   ```
   폴더가 없으면 clone합니다.
   ```bash
   git clone https://github.com/BOAZ-website/engineering-playbook.git
   ```
5. 아래 값을 정합니다.

| 정할 것 | 기준 |
|---|---|
| 저장소 이름 | 영문, 숫자, `.`, `_`, `-`만 사용. `-`로 시작 불가 |
| 공개 범위 | 비공개는 룰셋 생성 불가([repos.md](../conventions/repos.md) "룰셋 표준") |
| 기본 브랜치 | `dev`(스크립트 기본값) 또는 `main`([git.md](../conventions/git.md) "브랜치 흐름") |
| Project 기본값 | 실행 중에 번호로 선택. 정해진 값이 없으면 Enter([issue-pr.md](../conventions/issue-pr.md) "분류 방식") |

## 3. 저장소 만들기와 clone

1. GitHub에서 소유자를 `BOAZ-website`로 하여 정한 이름과 공개 범위로 저장소를 만듭니다. README는 넣지 않아도 됩니다. 커밋이 없으면 스크립트가 만듭니다.
2. 기본 브랜치는 화면에서 바꾸지 않습니다. 스크립트가 `dev`를 만들고 바꿉니다.
3. `engineering-playbook`이 있는 작업 공간 폴더에서 clone하고 들어갑니다.
   ```bash
   git clone https://github.com/BOAZ-website/<저장소>.git
   cd <저장소>
   ```

## 4. 스크립트 실행

```bash
../engineering-playbook/tools/setup-repo.sh
```

보통은 옵션 없이 한 번 실행합니다. 아래 경우에는 `-b`를 붙입니다.

- 기본 브랜치를 `main`으로 쓰면 `-b main`을 붙입니다.
- 커밋이 여러 개이고 기본 브랜치가 `main`인 저장소는 `-b dev`나 `-b main`을 직접 줘야 진행합니다.

그 밖의 옵션은 `-R`(저장소 이름), `-j`(Project 기본값), `--apply`(묻지 않고 적용), `-h`(도움말)입니다.

1. Project 목록이 나오면 번호를 입력하거나 Enter를 누릅니다.
2. 결과를 읽습니다. 이 시점에는 아무것도 바뀌지 않았습니다.

| 출력 | 뜻 |
|---|---|
| 바꿀 것 | 적용하면 스크립트가 하는 일 |
| 이미 됨 | 확인했고 손대지 않는 항목 |
| 사람이 할 일 | 스크립트가 하지 못하거나 확인이 필요한 항목. `채울 곳:`은 빈칸의 파일과 줄 |
| 해당할 때만 | 저장소 성격에 따라 하는 일([repos.md](../conventions/repos.md) "새 저장소 추가") |

3. `적용할까요? [y/N]`에 `y`를 입력합니다. 다른 값을 입력하면 아무것도 쓰지 않고 끝납니다.
4. `PR:` 주소와 마지막의 `지금 할 일` 목록을 확인합니다. 5번은 이 목록을 풀어 쓴 것입니다.

## 5. 사람이 할 일

### 5.1 팀 권한

저장소 Settings > Collaborators and teams의 Add teams에서 기수 팀에 권한을 줍니다. 팀과 권한 등급은 [org/access.md](../org/access.md) "팀별 저장소 권한"을 따릅니다. 리뷰어에게 쓰기 권한이 없으면 승인으로 인정되지 않습니다.

### 5.2 앱 설치와 신뢰 정책

스크립트는 봇 앱을 설정하지 못합니다. PR을 머지하기 전에 조직 Owner에게 아래 작업을 요청합니다.

| 앱 | 용도 | 설치 대상에 추가할 저장소 |
|---|---|---|
| `ganadi-harnessbot` | 하네스 동기화 | 모든 저장소 |
| `doguri-approvebot` | 문서 PR 봇 승인 | 공개 저장소 |
| `coderabbitai` | 자동 코드 리뷰(CodeRabbit) | CodeRabbit을 쓰는 공개 저장소 |

1. 조직 Settings > Third-party Access > Installed GitHub Apps에서 앱의 Configure를 누릅니다.
2. Repository access의 Select repositories에서 새 저장소를 추가하고 Save를 누릅니다.
3. 공개 저장소는 `doguri-approvebot` 앱 설정의 Credentials > Workload federation에서 New policy를 누르고 아래 값을 넣습니다. 개인 키는 만들지 않습니다.

| 화면 항목 | 값 |
|---|---|
| Name | 저장소 이름 |
| Issuer | `https://token.actions.githubusercontent.com` |
| Repository | 새 저장소 선택 |
| Workflow file | `.github/workflows/docs-approve.yml` |
| Branch | 기본 브랜치(`dev` 또는 `main`) |
| Trigger events | Selected events를 고른 뒤 `pull_request_target` 선택 |
| Additional claims | `job_workflow_ref` Equals `BOAZ-website/.github/.github/workflows/docs-approve.yml@refs/tags/v1` |

앱 하나에 정책은 최대 10개입니다. 남은 자리가 없으면 문서 PR 봇 승인을 쓸 수 없으므로 5.3에서 `docs-approve.yml`을 삭제하고 함께 커밋합니다.

### 5.3 빈칸 채우기

1. PR의 브랜치로 바꿉니다.
   ```bash
   git fetch
   git switch chore/<이슈 번호>-setup-harness
   ```
2. `채울 곳:`에 나온 줄을 채웁니다. `<...>` 표시는 남기지 않습니다.

| 빈칸 | 적을 내용 | 코드가 아직 없을 때 |
|---|---|---|
| `AGENTS.md` 역할과 기술 스택 | 저장소가 하는 일과 주요 기술을 한 줄로 작성 | 하는 일만 적고 "서비스 코드는 아직 없음"을 덧붙임 |
| `AGENTS.md` PR 전 필수 검증 명령 | PR을 올리기 전에 실행할 lint, 테스트, 빌드 명령 | `git diff --check` |
| `AGENTS.md` 주의점 | 코드만 봐서는 알기 어려운 주의점과 금지 사항 | 줄을 삭제 |
| `AGENTS.md` PR 저장소별 확인 | PR 템플릿 "저장소별 확인"의 항목 이름 | "비공개 정보가 없는지 확인" |
| PR 템플릿 "저장소별 확인" | PR마다 확인할 항목을 `- [ ]`로 작성 | "- [ ] 토큰, `.env`, 서버 주소 같은 비공개 정보가 없다" |

다른 저장소가 쓰는 확인 항목은 [repos.md](../conventions/repos.md) "브랜치·커밋·PR 확인" 표에서 볼 수 있습니다.

3. `AGENTS.md`의 Project 기본값이 다르면 값만 고칩니다. 줄 앞부분은 바꾸지 않습니다.
4. 커밋하고 push합니다. 커밋 형식은 [git.md](../conventions/git.md) "커밋"을 따릅니다.
   ```bash
   git add <고친 파일>
   git commit -m "chore: 저장소별 빈칸 채움 (#<이슈 번호>)"
   git push
   ```
   - `<고친 파일>`에는 `채울 곳:`에 나온 경로를 적습니다. 새 저장소는 보통 `AGENTS.md`와 `.github/PULL_REQUEST_TEMPLATE.md`입니다.
   - 5.2에서 신뢰 정책 자리가 없었으면 커밋하기 전에 `git rm .github/workflows/docs-approve.yml`을 실행합니다.

### 5.4 체크리스트, 리뷰어, 머지

1. 이슈의 체크리스트를 확인하고 체크합니다.
2. 리뷰어로 작성자가 아닌 `master` 팀원을 지정합니다.
3. PR 본문의 체크 항목을 체크합니다. PR을 고쳐야 검사가 다시 실행되므로 이슈를 먼저 체크합니다.
4. `repo-rule-keeper` 검사가 통과하고 승인을 받으면 머지합니다. 기준은 [code-review.md](../conventions/code-review.md)를 따릅니다.

### 5.5 저장소 목록 추가 PR

5.4의 PR을 머지한 뒤에 합니다. 먼저 추가하면 동기화 봇이 같은 파일의 PR을 올려 충돌합니다. 고칠 곳은 [repos.md](../conventions/repos.md) "새 저장소 추가"의 저장소 목록 항목에 있습니다.

### 5.6 점검

```bash
git fetch
git switch dev          # 기본 브랜치가 main이면 main
git pull --ff-only
../engineering-playbook/tools/audit-harness.sh --repo <저장소>
```

`FAIL`이 없어야 합니다. 점검은 `.github/`에 있는 `CODEOWNERS`와 PR 템플릿만 인정합니다. 기존 저장소에서 이 파일이 루트나 `docs/`에 있으면 `FAIL`이 나오므로 `.github/`로 옮깁니다.

### 5.7 저장소에 따라 하는 일

스크립트 출력의 "해당할 때만"에 나온 항목 가운데 해당하는 것을 별도 이슈와 PR로 처리합니다. 전체 항목과 기준은 [repos.md](../conventions/repos.md) "저장소에 따라 직접 하는 것"에 있습니다.

| 시점 | 할 일 |
|---|---|
| 첫 PR을 머지한 직후 | `.gitignore`의 비밀값 패턴, 공개 저장소의 `LICENSE`, `dependabot.yml` 추가와 Dependabot 봇 승인 설정(공개 저장소만) |
| 서비스 코드가 들어갈 때 | CodeQL 설정 확인, `HOTFIX_REPOS`에 추가, 앱 의존성이 있으면 `dependabot.yml`에 추가 |
| CI를 만든 뒤 | Settings > Rulesets에서 CI 검사를 필수 검사에 추가 |

## 6. 끝났는지 확인

| 확인할 것 | 방법 | 정상 |
|---|---|---|
| 설정 | 4번의 명령을 같은 옵션으로 다시 실행 | "바꿀 것"이 없음 |
| 빈칸 | 같은 출력의 "사람이 할 일" | `채울 곳:`이 없음 |
| 파일 | 5.6의 점검 | `FAIL` 없음 |
| 커밋 훅 | `(#번호)` 없이 `git commit --allow-empty -m "훅 확인"` 실행 | 커밋이 거절됨 |
| 첫 PR | PR 화면(공개 저장소) | `repo-rule-keeper`가 실행되고 승인 전에는 머지 불가 |
| 브랜치 보호(공개 저장소) | 같은 출력의 "이미 됨" | 룰셋 항목이 있음. 기본 브랜치 직접 push는 거절됨 |
| 첫 릴리스 PR | `dev` → `main` PR 화면(`dev`가 기본인 공개 저장소) | `repo-rule-keeper (main)`이 실행됨 |
| 팀 권한 | 저장소 설정 | [org/access.md](../org/access.md)와 같음 |
| 앱 설치와 정책 | 조직 Owner에게 확인 | 5.2의 값과 같음 |
| 저장소 목록 | [repos.md](../conventions/repos.md) "하네스 동기화 실행"의 확인 실행(PR을 만들지 않음) | 실행 성공 |

설정 확인에서 "바꿀 것"이 남아도 정상인 경우가 있습니다.

- 코드가 없는 공개 저장소는 `CodeQL 기본 설정 켬`이 남을 수 있습니다.
- `docs-approve.yml`을 뺀 저장소는 그 파일을 추가한다는 항목이 남습니다. 이때는 `적용할까요?`에 `y`를 입력하지 않습니다.

## 7. 막혔을 때

중간에 끊기거나 `중단:`, `적용 실패:`가 나오면 원인을 고친 뒤 같은 명령을 다시 실행합니다. 이미 된 것은 건너뛰고 이어서 합니다.

| 상황 | 처리 |
|---|---|
| `master 팀을 볼 수 없음` | 조직 구성원인지, gh 토큰에 `read:org` scope가 있는지 확인 |
| `브랜치가 파일을 확인한 뒤 바뀜` | 같은 명령을 다시 실행 |
| `PR 없이 남은 chore/<번호>-setup-harness 브랜치의 내용이 지금 계획과 다름` | 브랜치 내용을 확인해 지운 뒤 다시 실행. 앞 실행에서 Project 기본값을 골랐으면 같은 값을 `-j`로 지정 |
| `토큰에 workflow scope가 없음` | `gh auth refresh -s workflow` 뒤 다시 실행 |
| `보드의 Project 값을 읽지 못함` | `gh auth refresh -s project` 뒤 다시 실행 |
| `gh 2.80 이상 필요` | gh를 업데이트한 뒤 다시 실행 |
| `-j 값 ...가 보드의 Project 목록에 없음` | 목록에 있는 값으로 바꾸거나 `-j`를 빼고 실행 |
| `admin 권한이 없음` | `gh auth status`로 계정을 확인하고 Owner에게 권한을 요청 |
| `저장소가 없거나 볼 권한이 없음` | 저장소를 만들었는지, `origin` 주소와 계정이 맞는지 확인 |
| `커밋이 여러 개인 저장소의 기본 브랜치가 main임` | `-b dev`나 `-b main`을 붙여 다시 실행 |
| `기본 브랜치가 ...임` … `바꾸지 않고 멈춤` | 지금 기본 브랜치를 쓰려면 안내된 `-b` 옵션으로 다시 실행 |
| `기본 브랜치가 ...임. dev나 main만 지원함` | GitHub에서 기본 브랜치를 `main`이나 `dev`로 바꾼 뒤 다시 실행 |
| `이슈 #N는 만들었으나 값 지정에 실패함` | 출력된 `new-issue.sh ... -r N` 명령을 실행한 뒤 스크립트를 다시 실행 |
| `다른 이름의 브랜치 룰셋이 있어 만들지 않음` | 그 룰셋이 [repos.md](../conventions/repos.md) "룰셋 표준"대로 브랜치를 보호하는지 Settings > Rulesets에서 확인 |
| `룰셋 ...: 표준과 다름` | 스크립트는 고치지 않음. 출력된 차이를 Settings > Rulesets에서 맞춤 |
| `다른 이름의 Actions 정책이 있어 만들지 않음` | Settings > Actions > Policies에서 `docs-approve.yml`이 `pull_request_target`으로 실행되는지 확인 |

`docs-approve` 실행이 실패하면 5.2의 앱 설치와 정책을 확인합니다.

- 필수 검사가 아니므로 사람 승인으로 머지할 수 있습니다.
- 등록한 뒤에도 승인이 없으면 PR을 닫았다가 다시 엽니다.
- 승인 대상 조건은 [code-review.md](../conventions/code-review.md) "봇 승인 대상 PR"에 있습니다.

### 비공개 저장소의 차이

- 룰셋을 만들지 않습니다. 승인과 검사를 강제할 수 없습니다([repos.md](../conventions/repos.md) "룰셋 표준"의 backend-docs 설명 참고).
- `docs-approve.yml`, `doguri-approvebot`, Actions 정책이 없습니다.
- secret scanning, push protection, CodeQL은 켜지 않습니다.
- `repo-rule-keeper.yml`은 비공개용 검사(`repo-rule-keeper-private.yml`)를 부릅니다.
