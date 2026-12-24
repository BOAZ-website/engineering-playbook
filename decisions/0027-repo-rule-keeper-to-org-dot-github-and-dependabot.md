> 담당 역할: PM
> 최종 검토일: 2026-12-23
> 적용 범위: BOAZ-website 조직의 모든 저장소
> 상태: 확정

# 0027 repo-rule-keeper 원본의 조직 `.github` 이전과 Dependabot 버전 업데이트

결정 기록 형식은 MADR을 차용함

## 상태

| 항목 | 값 |
|---|---|
| 상태 | 채택 |
| 결정일 | 2026-12-22 |
| 결정자(역할) | PM |
| 의견을 준 역할 | Product Engineer |

- 관련 이슈: engineering-playbook #246, #245. `.github` #1, #3, #5
- 대체 범위: 0004의 검사 원본·호출 견본·템플릿 견본 위치와 `@v1`(playbook) 호출, 0006의 원본 위치·`v2` 태그 이동 절차·"마지막 정상 커밋" 표. 0004·0006의 나머지(검사 규칙, 커밋 상태 이름, 룰셋 표준 등)는 그대로 유지함
- 일부 대체: 0030(모집 시즌 중 major PR 보류에 예외를 두고, 실행 환경과 묶인 major를 `dependabot.yml` `ignore`로 무시함)

## 배경

- repo-rule-keeper 원본(재사용 워크플로, 검사 코드)과 호출·템플릿 견본이 규칙 문서 저장소인 playbook에 함께 있어, 문서 PR과 검사 코드 PR이 같은 저장소·같은 `v2` 태그 흐름에 섞였음
- 검사 코드는 자주 바뀌지 않는데 `v2` 태그는 고정 태그 없이 옮기기만 해서, 어느 커밋이 정상이었는지를 결정 0006의 표에 손으로 남겨야 했음
- 저장소들의 의존성 버전 업데이트가 사람의 확인에만 의존했고, Dependabot은 보안 알림만 켜져 있었음

## 선택지

| 선택지 | 내용 | 장점 | 단점 | 채택 | 탈락 사유 |
|---|---|---|---|---|---|
| A | playbook에 원본 유지, `v2` 태그 이동 계속 | 변경 없음 | 문서와 검사 코드 변경이 섞이고 정상 커밋 기록을 손으로 관리함 | 아니오 | 위 문제가 남음 |
| B | 원본·견본을 조직 `.github` 저장소로 옮기고 `v1` 이동 태그와 `v1.N.M` 고정 태그로 관리. 규칙 문서와 `tools/new-issue.sh`는 playbook에 둠 | 조직 표준 위치임. GitHub "New workflow" 화면에 호출 견본이 보임. 고정 태그가 정상 버전 기록이 됨 | 모든 저장소의 호출 파일을 한 번 바꿔야 함 | 예 | 해당 없음 |
| C | 별도 전용 저장소(예: `repo-rule-keeper`)를 새로 만듦 | 검사 코드만 따로 관리됨 | 저장소가 하나 늘고 조직 견본 화면(`workflow-templates/`)을 쓰려면 결국 `.github`가 필요함 | 아니오 | 관리 대상만 늘어남 |

- 이전에 시도한 것: playbook 원본 + `@v1`(결정 0004), playbook 원본 + `@v2`(결정 0006)

## 결정

### 1. 원본 위치

- repo-rule-keeper 원본과 견본은 조직 `.github` 저장소(`BOAZ-website/.github`, 공개)에 둠
  - 재사용 워크플로: `.github/workflows/repo-rule-keeper.yml`(PR용), `repo-rule-keeper-private.yml`(비공개 저장소 PR용), `repo-rule-keeper-issue.yml`(이슈·댓글용. "PR 재검사" 잡은 `BOAZ-website/.github/.github/workflows/repo-rule-keeper.yml@v1`을 부름)
  - `.github` 저장소 자신의 호출 파일: `repo-rule-keeper-run.yml`, `repo-rule-keeper-issue-run.yml`
  - 검사 코드: `.github/scripts/repo-rule-keeper.js`, 시험: `node .github/scripts/repo-rule-keeper.test.js`
  - 호출 견본: `workflow-templates/`(`repo-rule-keeper.yml`, `repo-rule-keeper-issue.yml`과 각 `.properties.json`). GitHub 저장소의 Actions "New workflow" 화면에 보임
  - 공통 템플릿 견본: `templates/`(`task.yml`, `config.yml`, `PULL_REQUEST_TEMPLATE.md`, `CODEOWNERS`)
- 저장소 호출 파일은 `uses: BOAZ-website/.github/.github/workflows/repo-rule-keeper.yml@v1`(비공개 저장소는 `repo-rule-keeper-private.yml@v1`)과 `repo-rule-keeper-issue.yml@v1`을 씀
- 검사 코드는 원본과 같은 커밋(`job.workflow_sha`)에서 받아 쓰므로 `.github` 저장소는 공개로 유지함
- 규칙 문서(`conventions/`, `process/`)와 `tools/new-issue.sh`는 playbook에 둠
- playbook은 원본을 지우고 다른 저장소와 같은 표준 호출 파일 2개를 씀. 필수 검사 이름은 `repo-rule-keeper` 그대로임

### 2. 태그

- `.github` 저장소에 이동 태그 `v1`과 주석 달린 고정 태그 `v1.N.M`을 둠
  - `v1.0.0`: 최초 이전
  - `v1.1.0`: Dependabot PR을 이슈 연결 검사에서 면제, 본문의 이슈 참조 무시
  - `v1.2.0`: Dependabot PR을 담당자 검사에서 면제
  - `v1.3.0`: PR 제목 접두어 `[Deps]` 추가. `[Deps]` PR에는 `📦 DEPENDENCIES` 라벨 하나만 남김
  - `v1.4.0`: Dependabot PR을 리뷰어 검사에서 면제, Dependabot minor·patch PR 봇 승인 재사용 워크플로 `dependabot-approve.yml` 추가
  - `v1.5.0`: 봇 승인 계정을 조직 GitHub App `dependa-approvebot`으로 바꿈
  - `v1.6.0`: Dependabot PR 담당자 면제(`v1.2.0`)를 없앰
  - `v1.7.0`: Dependabot PR에 업데이트 종류 라벨(`🔴 MAJOR`, `🟡 MINOR`, `🟢 PATCH`)을 붙임
  - `v1` 이동(고정 태그는 확인 후 추가): GitHub Actions minor·patch 업데이트도 봇이 승인함(#20), Gradle 의존성 제출 재사용 워크플로 `gradle-dependency-submission.yml` 추가(#22)
- 변경 순서: `main` 머지 → `v1` 이동 → PR·이슈 재검사 경로 확인 → 확인을 마친 커밋에만 고정 태그 `v1.N.M` 추가. 고정 태그는 모두 검증을 마친 버전이라 되돌릴 때 직전 고정 태그를 그대로 씀
- `v*` 태그 룰셋: 삭제·갱신 차단, 조직 관리자(OrganizationAdmin)만 우회
- `.github` `main` 룰셋: PR 필수, 승인 1명, code owner 리뷰, 필수 검사 `repo-rule-keeper`. `master` 팀은 PR 머지 때 우회
- 되돌리기: `v1`을 직전 고정 태그로 옮김. `v1`을 옮길 수 없으면 해당 저장소의 호출 파일을 PR로 `@v1.x.y`로 바꿈(`master` code owner 승인 필요). 고정 태그 호출 중에도 이슈·댓글 재검사는 `.github` 원본 안에서 `@v1`을 부르므로, `v1`이 복구될 때까지 재검사 결과는 무시하고 PR 이벤트로 다시 검사함
- 정상 버전 기록은 고정 태그가 맡음. 결정 0006의 "마지막 정상 커밋" 표에는 더 행을 추가하지 않음

### 3. 전환 대상과 playbook `v2` 태그

- 2026-12-22 전환 완료: backend, frontend, frontend_admin, design-system, backend-docs, engineering-playbook, frontend_recruiting_admin(처음에는 보관 예정이라 제외했으나 같은 날 전환함)
- 전환 진행 중: product-infra(PR #249, 인프라 팀 code owner 승인 대기. plan 게이트 룰셋은 우회 없음). 머지 전까지 `engineering-playbook@v2`를 부름
- 전환 제외: 없음. backend-load-test는 repo-rule-keeper를 쓰지 않는 표준 밖 저장소라 해당 없음
- playbook의 `v2` 태그는 유지함. 옛 커밋을 가리키므로 playbook `main`에서 원본을 지워도 `@v2` 호출은 계속 동작함. `v2`는 더 옮기거나 지우지 않음

### 4. Dependabot 버전 업데이트

- 전환한 저장소마다 `.github/dependabot.yml`을 둠
  - 매주 월요일 09:00(Asia/Seoul), 대상은 저장소 기본 브랜치
  - `commit-message.prefix: "[Deps] "`: 끝 공백이 있으면 Dependabot이 콜론을 붙이지 않아 제목 검사를 통과함. repo-rule-keeper는 `[Deps]` PR에 `📦 DEPENDENCIES` 라벨 하나만 남김(`v1.3.0`부터)
  - `labels: ["📦 DEPENDENCIES"]`: 지정하지 않거나 `labels: []`로 두면 기본 라벨이 붙음(2026-12-22 확인). 기본 라벨 `dependencies`·생태계 라벨은 삭제하고, 사람이 올린 chore PR과 구분하도록 팀 라벨 형식의 `📦 DEPENDENCIES` 하나만 붙임(2026-12-22 PM 결정)
  - 묶음 `minor-and-patch`(패턴 `*`, minor·patch). major는 개별 PR로 받으며 무시하지 않음. 받지 않을 major는 팀이 PR에 `@dependabot ignore this major version` 댓글을 남김
  - 대기 기간(`cooldown`): 새 버전이 나온 뒤 일정 기간이 지나야 PR을 올림. 안정성이 확인된 버전을 쓰고 공급망 공격으로 올라온 악성 버전을 피하기 위함(2026-12-22 PM 결정)
    - minor·patch 7일, major 28일. 종류별 일수를 지원하지 않는 생태계(GitHub Actions, Terraform)는 `default-days: 7`이라 major도 7일임
    - 매주 월요일 실행이라 실제로는 minor·patch가 7~13일, major가 28~34일 뒤에 올라옴. 설정하지 않았을 때의 GitHub 기본값은 3일임
    - 보안 업데이트 PR에는 적용되지 않음
    - 대기 기간 중인 버전이 급히 필요하면 처리 담당이 버전을 직접 올리는 PR을 만듦. 그 버전의 출시일과 이슈 트래커를 먼저 확인함
    - `dependabot.yml`은 저장소마다 따로 읽히고 조직 `.github`에서 물려받을 수 없으므로, 모든 저장소에 같은 값을 넣음
  - `assignees`는 두지 않음. 봇 계정은 담당자로 지정할 수 없음(API 403 확인)
- 생태계: backend gradle·actions, frontend npm(pnpm)·actions, frontend_admin npm·actions, design-system npm·actions, product-infra terraform·actions, backend-docs actions, engineering-playbook actions
- 저장소별 예외
  - backend: `org.springframework.boot*`를 별도 묶음 `spring-boot`로 받음
  - design-system: 묶음 `build-toolchain`(style-dictionary, vite, `@vitejs/*`, typescript, react, react-dom). 이 PR은 머지 전에 `npm run build`를 돌려 `dist/`를 커밋함
  - product-infra: terraform 경로 `/bootstrap`, `/envs/prod`. `hashicorp/*`의 semver-major는 무시함(provider 범위는 별도 결정). Python 시험 의존성은 제외함(uv 해시 고정 requirements). plan 게이트를 위해 Dependabot 시크릿 `AWS_PLAN_ROLE_ARN`, `TF_STATE_BUCKET`, `AWS_ACCOUNT_ID`가 필요함
- 승인: minor·patch PR은 봇(조직 GitHub App `dependa-approvebot`)이 승인하고, 머지는 처리 담당 팀원이 필수 검사를 확인한 뒤 직접 함. 자동 머지는 쓰지 않음(2026-12-22 PM 결정)
  - 저장소의 `.github/workflows/dependabot-approve.yml`(호출 파일)이 조직 `.github` 저장소의 재사용 워크플로 `dependabot-approve.yml@v1`을 부름. 적용 저장소: backend, frontend, frontend_admin, design-system
  - 승인 계정: 조직 GitHub App `dependa-approvebot`(비공개, 권한 Pull requests·Contents 쓰기, 2026-12-22 생성). 리뷰어 칸에 봇 이름과 아이콘이 보임(`.github` `v1.5.0`). 앱 개인 키는 각 저장소의 Dependabot 시크릿 `APPROVE_BOT_PRIVATE_KEY`에 있고, 호출 파일이 `secrets: inherit`로 넘김. 앱 설정은 조직 Owner가 관리함
  - 대상: 업데이트 종류가 minor·patch인 PR. GitHub Actions 업데이트도 포함함(2026-12-22 PM 결정, `.github` #20). 묶음 PR은 묶인 업데이트 중 가장 큰 종류로 판정함. 보안 PR도 같은 기준임
  - 처리 담당이 PR에 커밋을 올려도 봇이 다시 승인함(2026-12-22 PM 결정). 이때는 처리 담당 한 명의 확인만으로 머지되므로 처리 담당이 바뀐 내용을 직접 확인함
  - 봇은 코드 소유자가 될 수 없어 manifest 파일(의존성 선언 파일)의 CODEOWNERS 줄은 두지 않음(2026-12-22 제거). 의존성 파일을 바꾸는 사람 PR에도 담당 팀 리뷰가 자동으로 요청되지 않으며, 승인 1명은 룰셋이 요구함
  - major PR: 처리 담당이 저장소 담당 팀을 리뷰어로 지정하고 다른 팀원의 승인을 받음
  - Actions 업데이트 PR: minor·patch면 봇이 승인하지만 승인 1명 조건만 채움. `/.github/workflows/` 줄로 `master` 승인이 따로 필요하므로 처리 담당이 `master` 팀을 리뷰어로 추가함(2026-12-22 PM 결정)
  - product-infra: 모든 파일에 2nd-infra 코드 소유자가 있어 봇 승인을 쓰지 않음. 2nd-infra가 승인함
  - backend-docs, engineering-playbook: Actions 업데이트만 받으므로 봇 승인 대상이 없음. backend-docs는 비공개 무료 플랜이라 CODEOWNERS 자동 요청이 없어 처리 담당이 리뷰어를 직접 지정함
  - Renovate로 바꾸는 안은 채택하지 않음: Renovate의 승인 앱도 코드 소유자가 될 수 없어 CODEOWNERS 문제가 같고, 외부 앱에 모든 저장소 쓰기 권한을 줘야 하며, 처리 담당이 커밋을 올린 뒤 다시 승인하는 동작을 확인하지 못함
- 처리: 담당은 저장소 담당 팀
  - 보안 수정 PR(Critical·High 알림): 다음 스프린트 안(기존 기한 유지, 처리 방법은 5절)
  - 일반 버전 PR: 주간 스프린트에서 리뷰. CodeRabbit은 봇 PR을 자동 검토하지 않으므로 major PR은 처리 담당이 `@coderabbitai review` 댓글로 검토를 요청함
  - 모집 시즌 중 major PR: 시즌이 끝날 때까지 둠
- 규칙 예외
  - Dependabot 커밋은 `type: 설명 (#번호)` 형식을 따르지 않음. 로컬 훅만 이 형식을 검사하므로 허용함
  - Dependabot PR은 이슈 연결·리뷰어 검사에서 면제함(리뷰어는 `v1.4.0`부터). 봇의 승인은 다른 워크플로를 실행하지 않아 repo-rule-keeper가 다시 검사하지 않기 때문임. 승인 1명은 룰셋이 요구함
  - 담당자는 면제하지 않음(2026-12-22 PM 결정, `v1.6.0`). 봇 승인만으로 머지되면 누가 처리하고 머지했는지 남지 않으므로, 처리를 맡은 팀원이 자기를 담당자로 지정해야 머지할 수 있음. 담당자를 지정하면 repo-rule-keeper가 다시 검사함

### 5. 보안 설정 범위(2026-12-22 현황)

- Dependabot 알림: 8개 저장소(backend, frontend, frontend_admin, design-system, product-infra, engineering-playbook, `.github`, backend-docs) 켬
- Dependabot 보안 업데이트(security updates): 같은 8개 저장소 모두 켬. 기존 "자동 보안 업데이트 PR은 켜지 않음" 규칙을 바꿈
  - 알림 자체는 이슈를 만들지 않음. 저장소 Security 탭과 GitHub 알림·메일로만 보임
  - 취약점 알림이 생기면 Dependabot이 고친 버전 PR을 바로 올림(주간 일정과 무관). 이 PR이 처리 대상이므로 별도 이슈를 만들지 않음. Notion 티켓도 만들거나 갱신하지 않음(2026-12-22 PM 결정)
  - Critical·High 보안 PR은 다음 스프린트 안에 머지함. 머지할 수 없으면 `[Chore]` 이슈로 넘기거나 "영향 없음" 사유를 적고 알림을 닫음. 알림 처리 기한(Critical·High는 다음 스프린트 안)은 알림 기준임. Dependabot이 PR을 만들지 못한 알림(의존성 충돌 등)은 처리 담당이 직접 고치는 `[Chore]` 이슈를 만들거나 "영향 없음" 사유를 적고 알림을 닫음
- Gradle 의존성 제출: Gradle 저장소(backend)는 의존성 그래프에 의존성을 제출해야 알림이 생김. GitHub는 `build.gradle`만 읽어서는 Gradle 의존성을 그래프에 넣지 않음(2026-12-22 backend에서 Maven 패키지 0개 확인, 제출 후 435개·알림 100건). 조직 `.github` 저장소의 재사용 워크플로 `gradle-dependency-submission.yml@v1`을 기본 브랜치 push와 수동 실행 때 부름. 이 워크플로가 실패하면 알림도 멈추므로 저장소 담당 팀이 고침
  - 전이 의존성(직접 선언하지 않은 라이브러리) 알림은 Dependabot이 보안 업데이트 PR을 만들지 못함. 그 라이브러리를 끌어오는 직접 의존성을 올리는 `[Chore]` 이슈를 만듦
- secret scanning·push protection: `.github`를 포함한 공개 저장소 전부 켬
- CodeQL 기본 설정: 공개 저장소 7개(backend, frontend, frontend_admin, design-system, product-infra, engineering-playbook, `.github`)에 켬. backend-docs는 비공개 무료 플랜이라 403으로 켤 수 없음. CodeQL은 필수 검사가 아니며 알림만 받음

### 6. PR 커버리지 댓글과 `.github` 저장소 우회(2026-12-22 결정)

- PR 커버리지 댓글: Codecov 무료 요금제는 PR 댓글에 전체 커버리지를 넣지 않고 `layout` 설정도 무시함(Codecov 문서상 Team 요금제와 같은 제한, 2026-12-22 실제 댓글로 확인). Pro 요금제는 사용자 수만큼 매달 비용이 들어 쓰지 않음
  - 조직 `.github` 저장소에 공통 액션 `.github/actions/coverage-comment`를 둠. 테스트 잡이 전체 커버리지(Codecov API)와 바꾼 줄의 커버리지(Codecov 댓글 본문)를 댓글 하나로 남기고 원래 Codecov 댓글은 접음
  - 작성자는 전용 앱 `coverage-reportbot`(Pull requests 읽기·쓰기만). 승인 봇과 권한을 나누려고 별도 앱으로 둠. 키는 조직 시크릿 `COVERAGE_BOT_PRIVATE_KEY`
  - 검토: 설계·TS·프론트엔드 관점 에이전트 검토 결과(지난 커밋 내용이 붙는 문제, 네트워크 오류 처리, 표시 정리, 단계 위치)를 반영함
- 조직 `.github` 저장소 우회 머지는 사후 리뷰를 면제함(PMO 결정). 사유 댓글은 남김. 공통 검사·액션 코드를 고치는 저장소라 PM 단독 처리 속도가 필요하고, 각 저장소는 고정 태그로 되돌릴 수 있음

### 7. 모집 시즌 예외

- `process/release.md` "규칙 변경 보류"의 예외에 이 결정(repo-rule-keeper `.github` 이전, Dependabot 설정)을 추가함

## 근거

- 검사 코드는 자주 바뀌지 않아 규칙 문서와 다른 저장소·다른 리뷰 흐름으로 두는 편이 변경 범위가 분명함
- 조직 `.github` 저장소는 GitHub가 조직 공용 견본 위치로 정한 곳이라 `workflow-templates/`가 새 저장소의 "New workflow" 화면에 바로 보임
- 고정 태그가 있으면 되돌릴 대상이 태그 이름으로 남아 손으로 쓰는 정상 커밋 표가 필요 없음
- playbook `v2` 태그를 유지하면 아직 전환하지 않은 저장소를 건드리지 않고 playbook 원본을 지울 수 있음

## 후속

| 항목 | 담당 | 기한 | 완료 조건 |
|---|---|---|---|
| product-infra 호출 경로 전환 | 인프라 담당 | 2026-12-31 | product-infra PR #249 머지 |
| product-infra Dependabot 시크릿 3개 등록 | 인프라 담당 | 2026-12-31 | Dependabot PR에서 plan 게이트 통과 |
| product-infra 봇 승인 적용(2026-12-22 PM 결정으로 "결정"의 product-infra 봇 승인 제외를 바꿈. `.terraform.lock.hcl`만 code owner를 빼 lock 파일만 바뀐 minor·patch PR은 봇 승인으로 머지, `bootstrap` lock이 바뀌면 처리 담당이 로컬 bootstrap plan 결과를 PR에 남김. 현행 규칙은 `conventions/repos.md` "보안 설정") | 인프라 담당 | 2026-12-31 | product-infra#260 머지, lock 파일만 바뀐 봇 PR에 봇 승인이 붙음 |
| 사람 커밋이 섞인 봇 PR은 사람이 리뷰(2026-12-23 PM 결정으로 "결정"의 "처리 담당이 PR에 커밋을 올려도 봇이 다시 승인함"을 바꿈. 사람 실행 워크플로에는 Dependabot 시크릿이 전달되지 않고, 앱 키를 Actions 시크릿에 두면 쓰기 권한자가 키를 꺼낼 수 있어 두지 않음. 현행 규칙은 `conventions/repos.md` "보안 설정") | 인프라 담당 | 2026-12-31 | `.github` README·재사용 워크플로 주석 반영(`.github`#35) |

- 되돌림 조건: `.github` 원본 장애가 `v1` 이동으로 복구되지 않으면 호출 파일을 고정 태그(`@v1.x.y`)로 바꿈. Dependabot PR이 스프린트 처리량을 넘으면 주기·묶음을 재검토함
