> 담당 역할: PM | Product Engineer
> 최종 검토일: 2027-01-02
> 적용 범위: BOAZ-website 조직의 모든 저장소
> 상태: 확정

# 저장소별 차이

모든 저장소가 따르는 공통 규칙은 `conventions/git.md`, `conventions/issue-pr.md`, `conventions/code-review.md`에 있다. 이 문서는 저장소마다 다른 값(기본 브랜치, 커밋 형식, 저장소별 확인 항목, 검사 적용 상태, AI 지침 파일)만 모아 둔다.

근거: `decisions/0001-convention-unification.md`, `decisions/0005-title-type-unification.md`

## 저장소 현황

2026-11-28 조회 기준이다. 목표 상태(모든 저장소에 repo-rule-keeper 적용, 공개 저장소 룰셋을 "룰셋 표준"대로 설정)와 다른 부분은 "차이"로 표시한다. product-infra 행은 2027-01-01 `main` 단일 브랜치 전환(결정 0049) 기준이다.

### 브랜치·커밋·PR 확인

| 저장소 | 기본 브랜치 | 커밋 형식·훅 | PR 저장소별 확인 |
|---|---|---|---|
| backend | `dev` | `type: 설명 (#번호)`. type은 결정 0022의 11종(feat fix docs style refactor test chore ci build perf revert). `commit-msg` 훅이 이슈 번호를 필수로 검사한다 | 엔티티 변경 시 마이그레이션 파일과 `./gradlew test` |
| frontend | `dev` | `type: 설명 (#번호)`(2026-12-13부터 번호 필수). type은 11종. lefthook 훅 사용 | lint·stylelint·check-types·test·build 통과, UI 변경 시 스크린샷(PR #211에서 통일 템플릿으로 교체) |
| frontend_admin | `dev` | `type: 설명 (#번호)`. type은 11종(backend와 동일). lefthook `commit-msg` 훅 사용(`npm ci` 때 설치) | lint·format·check-types·build 4종 통과, UI 변경 시 전후 화면 |
| frontend_recruiting_admin | `main` | 규약 없음(혼재) | 없음 |
| product-infra | `main` | `type: 설명 (#번호)`. type은 11종. `commit-msg`·`pre-commit` 훅 사용 | 자기 그룹 파일만 수정, plan의 교체·삭제 0건, 보호 자원 `prevent_destroy`, 시크릿·계정 ID 없음, 계정·자원 ID는 `docs/records/`에만 |
| backend-docs(비공개) | `main` | `type: 설명 (#번호)`. type은 11종. `commit-msg` 훅 사용 | `build_index`·`build_dbml --lint`, ErrorCode 동기화, 비고·`updated` 갱신 |
| engineering-playbook | `main` | `type: 설명 (#번호)`. type은 11종. `commit-msg` 훅 사용 | 최종 검토일, 결정 기록, 문서 간 어긋남, 공개 저장소 확인 |
| design-system | `dev` | `type: 설명 (#번호)`. type은 11종. `commit-msg` 훅 사용 | 개인 정보 없음, 외부 자료 출처·라이선스 |
| backend-load-test | `dev` | `type: 설명 (#번호)`. type은 11종. `commit-msg` 훅 사용 | 토큰·`.env`·SSH 키·서버 주소 없음, 부하 시험 대상이 운영 서버면 PM 승인 |

- frontend의 lefthook 훅은 `pre-commit`(lint·format·stylelint), `pre-push`(check-types), `commit-msg`(`commitlint.config.ts` 자체 스크립트, commitlint 패키지 아님)로 구성된다.

### 코드 스타일 문서

| 저장소 | 코드 스타일 문서 |
|---|---|
| frontend | 별도 문서가 없다. 저장소 `AGENTS.md`, ESLint·Stylelint 설정, 현재 코드를 따른다. Notion 컨벤션 DB의 FE 문서는 이전 기록이다(결정 0041) |
| frontend_admin | 저장소 `docs/04-code-style.md` |
| design-system | 저장소 `AGENTS.md` |
| frontend_recruiting_admin | 없음(보관 예정) |

- 위에 없는 저장소는 정해진 코드 스타일 문서가 없다 [확인 필요: backend 코드 스타일 문서 위치].

### 템플릿·검사·룰셋·AI 지침 파일

2026-11-29 기준이다(호출 경로는 2026-12-22 기준). 호출 파일·이슈 폼·CODEOWNERS는 기본 브랜치에 먼저 들어가고 `dev`가 기본인 저장소의 `main`에는 다음 릴리스(`dev` → `main`) 때 들어간다. product-infra 행은 2027-01-01 전환 기준이다.

| 저장소 | 이슈 폼(`task.yml`) | repo-rule-keeper | 룰셋(우회는 "룰셋 표준"의 우회 허용 저장소 표) | 필수 검사 | CODEOWNERS(기본 브랜치 / `main`) | AI 지침 파일 | 마일스톤 |
|---|---|---|---|---|---|---|---|
| backend | 있음 | 적용(`dev`) | `dev`·`main` 보호 | `repo-rule-keeper`(`main`은 `repo-rule-keeper (main)`), `Gradle Build` | 표준 / 없음 | `AGENTS.md`(`CLAUDE.md`는 `@AGENTS.md`) | 미사용 |
| frontend | 있음 | 적용(`dev`) | `dev`·`main` 보호 | `repo-rule-keeper`, `Lint & Type Check`(`main`은 `repo-rule-keeper (main)`만) | 표준 / 표준(#217) | `AGENTS.md`, `CLAUDE.md`(`@AGENTS.md`) | 미사용 |
| frontend_admin | 있음 | 적용(`dev`) | `dev`·`main` 보호 | `repo-rule-keeper`, `build`, `format`, `lint`, `typecheck` | 표준 / 없음 | `AGENTS.md`, `CLAUDE.md`(`@AGENTS.md`), `CONTRIBUTING.md` | 미사용 |
| frontend_recruiting_admin(임시 저장소) | 있음 | 적용(표준 호출 파일, 2026-12-22부터 `.github@v1`) | `main` 보호 | `repo-rule-keeper` | 표준(`main`만 있음) | `AGENTS.md`, `CLAUDE.md`(`@AGENTS.md`) | 미사용 |
| product-infra | 있음 | 적용(`main`) | 리뷰 룰셋(`main 리뷰`)과 plan 게이트 룰셋(`main plan 게이트`). 둘 다 우회 없음 | 리뷰: `repo-rule-keeper`와 code owner 리뷰. plan 게이트: `Apply Ready`(최신 `main` 기준)와 code owner 리뷰 | 문서와 `*.tf`(`bootstrap/`·`versions.tf` 제외) 등을 뺀 파일을 현 기수 엔지니어 팀 / `main`만 있음 | `AGENTS.md`, `CLAUDE.md`(`@AGENTS.md`) | 사용(WBS Phase 0~2, SRE P0~P3) |
| backend-docs(비공개) | 있음(`docs_task.md` 유지) | 적용 | 없음(무료 플랜 비공개라 강제 불가. `direct-push-alert` 감지 워크플로로 보완) | `Generated Files`(표시만) | 표준(`main`만 있음) | `AGENTS.md`, `CLAUDE.md`(`@AGENTS.md`) | 미사용 |
| engineering-playbook | 있음(`recruiting-season.md`, `incident.md` 유지) | 적용(표준 호출 파일, 2026-12-22부터 로컬 호출 대신) | `main` 보호, `v*` 태그 보호 | `repo-rule-keeper` | 표준(`main`만 있음) | `AGENTS.md`, `CLAUDE.md`(`@AGENTS.md`) | 미사용 |
| design-system | 있음 | 적용(`dev`) | `dev`·`main` 보호, `v*` 태그 보호 | `repo-rule-keeper`(`main`은 `(main)`), `Tokens Build` | 표준 / 없음 | `AGENTS.md`, `CLAUDE.md`(`@AGENTS.md`), `CONTRIBUTING.md` | 사용(Phase 0~3) |
| backend-load-test | 있음 | 적용(`dev`) | `dev` 보호 | `repo-rule-keeper` | 표준 / 없음 | `AGENTS.md`, `CLAUDE.md`(`@AGENTS.md`) | 미사용 |

#### 적용 세부 사항

- frontend_recruiting_admin은 임시 저장소다. 28기 최종 발표(2026-12-28)까지 쓰고, 28기 모집이 마무리된 뒤 보관(archive)한다(2027-01 예정, 2026-12-26 PM 결정).
- repo-rule-keeper 호출 경로(2026-12-22, 결정 0027): 조직 `.github` 저장소의 `@v1`을 부른다.
  - 전환 완료: product-infra, backend, frontend, frontend_admin, design-system, backend-docs, engineering-playbook, frontend_recruiting_admin, backend-load-test(`dev`).
- `main`에 repo-rule-keeper 호출 파일이 없는 저장소는 backend와 frontend_admin이다. design-system은 `v0.2.0` 릴리스(design-system#171, 2026-12-26)로 반영했다.
  - 다음 릴리스 전까지 `main` 대상 hotfix PR에서 `repo-rule-keeper (main)` 상태가 생기지 않으므로 `master` 우회로 머지하고 PR에 사유 댓글을 남긴다.
- AI 지침 파일에는 견본의 표식 블록 2개와 저장소 고유 규칙만 둔 "협업 규칙" 절을 넣고 playbook 규칙 본문은 복사하지 않는다.
  - 표식 블록 2개: 필수 받기 `2026-11-29f`, 작업별로 먼저 읽을 문서 `2026-11-29e`
- "필수 검사"의 값은 저장소 Actions 화면에 보이는 체크 이름이다. 워크플로 이름과 잡 이름이 합쳐져 보일 수 있다.

#### 공통 설정과 예외 저장소

- backend-load-test를 뺀 모든 저장소의 PR 머지 시 브랜치 자동 삭제가 켜져 있다(2026-11-28). 작업 종류 라벨 9종은 표의 저장소 모두에 있다.
- 기본 브랜치가 `main`인 저장소(product-infra, engineering-playbook, backend-docs, frontend_recruiting_admin)는 `dev`가 없다. `Closes`는 기본 브랜치를 향한 PR에서만 동작하므로 이 저장소의 일반 PR도 `main` 대상이다(`conventions/git.md` "브랜치 흐름").
- 저장소의 기본 브랜치를 바꾸면 같은 날 조직 Owner가 `doguri-approvebot` 신뢰 정책의 Branch도 새 기본 브랜치로 바꾼다(`process/new-repo.md` 5.2). 바꾸지 않으면 문서 PR 봇 승인이 토큰 발급 오류(401)로 실패한다. 이미 실패한 실행은 정책을 고친 뒤 "Re-run all jobs"로 다시 실행한다.
- 커밋 훅은 로컬 설정(`git config core.hooksPath .githooks`)을 해야 동작한다. backend 훅은 merge 커밋과 자동 생성 revert 커밋을, frontend 검사 스크립트는 merge 메시지·`git revert` 기본 메시지·`fixup!`·`squash!`·`amend!`를 통과시킨다.
- 커밋 type은 결정 0022의 11종으로 통일한다(frontend_recruiting_admin 제외).
  - 이슈 번호 필수 여부와 훅 유무는 저장소별로 유지한다(`decisions/0005-title-type-unification.md`, `decisions/0022-commit-type-unification.md`).
  - PR·이슈 제목은 모든 저장소가 `[Type] 내용`으로 같다(`conventions/issue-pr.md` "제목").
- 조직 `.github` 저장소는 repo-rule-keeper 원본·견본 저장소다(결정 0027). 운영은 `process/repo-rule-keeper.md` "운영"을 따른다.
  - `main` 룰셋(PR 필수, 승인 1명, code owner 리뷰, 필수 검사 `repo-rule-keeper`, 고장 때만 `master` 우회)과 `v*` 태그 룰셋을 둔다.
- `front_admin`은 이 표준 밖이며 그대로 둔다(2026-11-29 PM 결정).
  - backend-load-test는 부하 시험에 계속 쓰는 저장소다(2026-12-26 PM 결정). 보관하지 않으며 AI 지침 파일, 커밋 훅, repo-rule-keeper, 이슈·PR 양식, `dev` 룰셋을 적용했다. 라이선스 적용 여부는 #320에서 정한다.
  - `main`은 쓰지 않으므로(첫 커밋의 README만 있음) 룰셋을 두지 않는다.

### 목표 상태와 차이

| 저장소 | 차이 |
|---|---|
| backend | `main` 반영 대기(다음 릴리스). `main`에 예전 워크플로 `auto-assign`, `pr-base-guard`, `title-guard`가 남아 있다(`main` 대상 PR에서 실행) |
| frontend | `main`에 통일 파일 반영 완료(2026-11-30) |
| frontend_admin | `main` 반영 대기(다음 릴리스) |
| frontend_recruiting_admin | 없음. 임시 저장소라 CI 필수 검사는 도입하지 않는다 |
| product-infra | 없음(릴리스 PR #151로 `main` 반영, 2026-11-29) |
| backend-docs | 룰셋은 비공개 무료 플랜 한계로 강제 불가(감지 워크플로로 보완) |
| engineering-playbook | 없음 |
| design-system | 없음(릴리스 PR #171로 `main` 반영, 2026-12-26) |

- `main`에 남은 예전 워크플로는 `dev`에서 이미 지웠으므로 다음 릴리스(`dev` → `main`) 머지 때 함께 지워진다.
  - 그전까지 `title-guard`·`pr-base-guard`는 `main` 대상 hotfix PR의 제목·대상 브랜치를 검사한다.
  - "실행되지 않음"은 `dev` 대상 PR·이슈·`dev` push에서만 도는 파일이라 `main`에 있어도 실행되지 않는 것을 뜻한다(2026-11-29 확인).
- 제목 검사, 자동 라벨, 작성자 자동 지정, 대상 브랜치 경고는 모두 repo-rule-keeper에 들어 있으므로 저장소별 `title-guard.yml`, `auto-label.yml`, `auto-assign.yml`, `pr-base-guard.yml`은 삭제했다.
- 빌드·테스트·배포 워크플로(ci, cd, deploy 등)는 저장소 고유라 유지한다.
- 저장소 고유라 repo-rule-keeper로 대체하지 않고 유지하는 워크플로: backend의 `docs-sync-reminder`, backend-docs의 `generated-files`·`direct-push-alert`, design-system의 `release-check`, 각 저장소의 CI·배포 워크플로.
- 저장소 PR이 머지되면 이 표를 같은 PR에서 고치고 "최종 검토일"을 갱신한다.

### 라이선스

2026-12-26 기준이다(결정 0037).

| 저장소 | 라이선스 | 비고 |
|---|---|---|
| backend | Apache-2.0 | `dev`에 적용. `main`은 다음 릴리스 때 반영 |
| frontend | Apache-2.0 | `dev`에 적용. `main`은 다음 릴리스 때 반영. 제외 자산은 `TRADEMARKS.md`(결정 0038) |
| frontend_admin | Apache-2.0 | `dev`에 적용. `main`은 다음 릴리스 때 반영. 제외 자산은 `TRADEMARKS.md`, 외부 자료는 `ATTRIBUTIONS.md` |
| product-infra | Apache-2.0 | `main`에 적용 |
| design-system | Apache-2.0 | 첫 커밋부터 적용. 제외 자산은 `TRADEMARKS.md`(design-system#169) |
| engineering-playbook | 문서 CC BY 4.0, 코드 Apache-2.0 | `LICENSE-docs`, `LICENSE` |
| `.github` | Apache-2.0 | 조직 프로필 이미지는 제외 |
| backend-load-test | 없음 | 계속 쓰는 저장소. 적용 여부는 #320에서 정한다 |
| frontend_recruiting_admin, backend-docs(비공개) | 미적용 | |

- 저장소의 라이선스를 바꾸거나 새 저장소에 `LICENSE`를 넣으면 같은 PR이나 다음 playbook 문서 PR에서 이 표를 고친다.

## 룰셋 표준

모집 시즌 중 규칙 전환을 보류하는 조건과 예외는 `process/release.md` "모집 시즌 전환과 겹칠 때"를 따른다.

모든 공개 저장소의 룰셋을 아래 표준으로 맞춘다(2026-11-29 PM 결정, `decisions/0006-repo-rule-keeper-v2-and-repo-standards.md`). 현황과 다른 부분은 "목표 상태와 차이"에 둔다.

| 항목 | 표준 |
|---|---|
| 대상 브랜치 | 기본 브랜치. `dev`가 기본 브랜치이면 `main`도 포함한다 |
| 브랜치 삭제 | 금지 |
| 강제 push | 금지 |
| PR | 필수. 승인 1명(짧은 문서 PR, 장애 hotfix PR, 하네스 동기화 PR은 봇 승인도 인정, `conventions/code-review.md` "봇 승인 대상 PR"), 새 커밋이 올라오면 이전 승인 무효화, 리뷰 대화 모두 해결 |
| 필수 검사 | `repo-rule-keeper`(`main` 룰셋은 `repo-rule-keeper (main)`)와 저장소 CI 검사(위 "필수 검사" 열) |
| 필수 검사 출처 | GitHub Actions로 고정한다. 아무나 커밋 상태를 써서 검사를 통과시키지 못하게 막는다 |
| 머지 방식 | merge commit만 허용한다. squash·rebase는 저장소 설정에서 끈다 |
| 우회 | 없음. 예외 저장소는 아래 "우회 허용 저장소" 표를 따른다. 예외 저장소에서도 고정 팀 `master`만 PR 머지 때 우회할 수 있다 |
| 워크플로 파일 리뷰 | `.github/workflows/` 전체와 `.github/CODEOWNERS` 변경은 code owner(고정 팀 `master`) 승인 필수(룰셋 "Require review from Code Owners") |
| 태그 | 조직 `.github` 저장소는 `v*` 태그 룰셋을 둔다(삭제·갱신 차단, 조직 관리자만 우회, 결정 0027). engineering-playbook의 `v*` 태그 보호는 `v2` 유지를 위해 두고 design-system의 `v*` 태그 보호는 유지한다 |

#### 우회 권한

- 고정 팀 `master`의 구성원은 서비스운영팀장과 같은 기수 서비스운영팀원 1명으로 총 2명이다.
- 우회 허용 저장소의 룰셋 설정은 bypass actor: Team `master`, bypass mode: pull_request다.
- 우회하면 승인·필수 검사 없이 머지할 수 있으나 `main` 직접 push·강제 push·삭제는 우회로도 막힌다.
- 조직 Owner(각 기수 PM 팀 구성원)는 우회 주체가 아니다. 저장소 Admin으로 시크릿·룰셋·배포 설정을 관리한다(`org/access.md` "GitHub 조직 설정").
- 기수가 바뀌면 `master` 구성원 교체가 우회 권한 이전이므로 비워 두지 않는다(`org/handover.md` "GitHub 팀 교체").

#### 워크플로 파일 리뷰

- 저장소에 `.github/CODEOWNERS`를 두고 조직 `.github` 저장소의 견본 `templates/CODEOWNERS`의 줄을 넣는다.
- 필수 검사는 이름과 출처(GitHub Actions)만 확인하므로 쓰기 권한자가 PR에서 워크플로를 넣거나 고쳐 `repo-rule-keeper` 통과 상태를 기록하는 일을 막아야 한다. CODEOWNERS 자체도 보호하지 않으면 PR로 보호 줄을 지울 수 있다.
- `master`는 기수 번호 없는 고정 팀으로 기수마다 구성원만 바꾸며 룰셋 우회와 code owner를 함께 맡는다.
- `master` 구성원이 작성한 워크플로 PR은 다른 구성원이 승인한다. 우회를 허용하지 않는 저장소에서는 그 승인을 기다린다.
- product-infra 예외
  - `scripts/`, `tests/`, 검사 설정, `bootstrap/`, `versions.tf`, `*.tfvars`, `/.github/`(md 포함)의 code owner는 현 기수 엔지니어 팀이다.
  - `*.tf`(`bootstrap/`·`versions.tf` 제외)와 문서(`/docs/`, `*.md`)는 code owner가 없다(결정 0049).
  - `main` 룰셋이 code owner 리뷰를 강제하므로 서비스운영팀장도 code owner가 있는 파일을 고친 PR은 그 팀의 다른 구성원이 승인한다.
  - 룰셋을 리뷰 룰셋과 plan 게이트 룰셋(필수 검사 `Apply Ready`)으로 나누며 둘 다 우회가 없다. plan 게이트 룰셋은 strict를 켜 최신 `main` 기준으로 검사한다(`products/infra.md` "룰셋과 머지 게이트").

#### 우회 허용 저장소

2026-12-26 PM 결정(`decisions/0036-hotfix-bot-approval-and-bypass-scope.md`)에 따라 아래 저장소에만 우회를 허용한다.

| 저장소 | `master` 우회 | 끝나는 때 |
|---|---|---|
| frontend_admin | 개발 중이라 허용한다. 리뷰어가 응답할 수 없는데 머지를 미룰 수 없을 때 | 관리자 콘솔을 운영에 공개할 때 |
| 조직 `.github` | 공통 검사나 승인 봇이 고장 나 고치는 PR까지 머지할 수 없을 때만 | 없음 |
| engineering-playbook | 체계 정비 기간 예외(아래) | 2027-01-15 |
| backend, frontend, design-system, product-infra, frontend_recruiting_admin, backend-load-test | 허용하지 않는다 | - |

- backend-docs는 비공개 무료 요금제라 룰셋이 없다. 승인 없이 머지하는 예외는 `conventions/code-review.md` "봇 승인 대상 PR"만 인정한다.
- 룰셋 반영 현황(2026-12-26)
  - frontend, product-infra, frontend_recruiting_admin의 전체와 backend, design-system의 `dev`에서 `master` 우회를 뺐다.
  - design-system의 `main`도 `v0.2.0` 릴리스 뒤 같은 날 빼고 hotfix 시험(design-system#173)으로 봇 승인과 머지 가능 상태를 확인했다.
  - backend와 frontend_admin의 `main`은 `repo-rule-keeper` 호출 파일이 반영된 뒤에 뺀다(frontend_admin은 운영 공개도 조건). 그전에는 필수 상태가 생기지 않아 hotfix를 머지할 수 없기 때문이다.
  - product-infra `main` 룰셋 2개의 code owner 리뷰 요구도 같은 날 뺐다.
- 룰셋에 우회가 남아 있어도 위 표를 따른다. 예외는 호출 파일이 없는 `main`의 hotfix뿐이다.
- 우회해 머지했으면 PR에 `우회 사유: <대상 규칙과 이유>` 댓글을 남기고 리뷰어를 멘션해 사후 리뷰를 받는다.
  - 사후 리뷰 기한은 영업일 2일 안이며 장애 때문에 우회했으면 복구 뒤 24시간 안이다.
  - 형식과 풀리지 않은 Request changes 금지는 `conventions/code-review.md` "우회 머지"를 따른다.

#### 기간 한정 우회 예외(~2027-01-15)

- engineering-playbook 저장소: 체계 정비 기간인 2027-01-15까지 PM(`master` 팀 구성원)이 기존 `master` 팀 우회 권한으로 우회 머지할 수 있다(`decisions/0012-review-types-and-bypass.md`).
  - 별도 권한은 추가하지 않으며 사유 댓글은 남기되 사후 리뷰는 선택이다.
  - `conventions/core-rules.md`를 고치는 PR에는 적용하지 않는다(결정 0042).
  - 2027-01-16부터 우회를 허용하지 않고 룰셋에서 `master` 우회를 뺀다. PM이 2027-01-16에 이 문구와, 이 절을 가리키는 `conventions/code-review.md`·`README.md`의 안내를 지우는 PR을 올린다.
- 공통화 작업 예외(2026-12-26 PM 결정): 2027-01-15까지 우회를 허용하지 않는 저장소에서도 PM이 지시한 공통화 PR은 Owner가 리뷰 룰셋에 `master` 우회를 잠시 넣어 승인 전에 머지할 수 있다.
  - 공통화 PR은 여러 저장소의 문서·설정 파일을 같은 기준으로 맞추는 PR을 뜻한다(예: `CONTRIBUTING.md` 추가). 서비스 코드와 인프라 코드(`.tf`)를 고치는 PR은 해당하지 않는다.
  - 필수 검사를 통과하고 풀리지 않은 대화가 없어야 한다. 머지하면 룰셋을 바로 되돌리고 바꾸기 전과 같은지 확인한다.
  - 사유 댓글, 리뷰어 멘션, 영업일 2일 안 사후 리뷰는 다른 우회 머지와 같다. product-infra의 plan 게이트 룰셋은 고치지 않는다.
  - 2027-01-16부터 허용하지 않으며 PM이 위 engineering-playbook 예외 문구와 함께 지운다.

#### 비상 절차와 기타 룰셋 규칙

- 비상: 장애 hotfix를 봇도, 작성자가 아닌 사람(code owner가 필요하면 다른 code owner)도 승인할 수 없을 때만 Owner가 해당 룰셋을 잠시 고쳐 머지하고 바로 되돌린다.
  - 장애가 아니면 급해도 룰셋을 고쳐 머지하지 않는다. 예외는 위 "공통화 작업 예외"뿐이다.
  - 공통 검사가 고장 나 필수 검사를 잠시 빼는 것은 별도 절차다(`process/repo-rule-keeper.md` "운영"). 승인 1명은 그대로 받는다.
  - product-infra의 plan 게이트 룰셋은 비상에도 고치지 않는다(`products/infra.md` "룰셋과 머지 게이트").
  - 룰셋은 우회 대상을 추가하거나 필수 조건을 해제하는 방식으로 고치며 변경은 감사 로그에 남는다. PR과 장애·작업 이슈에 사유·변경 내용·되돌린 시각을 기록한다.
- fork PR은 받지 않으며 팀원은 저장소 브랜치로 PR을 올린다. fork PR은 `GITHUB_TOKEN`이 읽기 전용이라 repo-rule-keeper가 커밋 상태를 기록하지 못해 필수 검사를 통과할 수 없다.
- 커밋 상태 이름은 PR 대상이 저장소 기본 브랜치이면 `repo-rule-keeper`, 아니면 `repo-rule-keeper (<대상>)`이다. 예: `dev`가 기본인 저장소의 `main` 대상 릴리스·hotfix PR은 `repo-rule-keeper (main)`이다.
- backend-docs는 비공개 무료 플랜이라 룰셋·브랜치 보호를 강제할 수 없어(완전한 차단은 유료 플랜 필요) 아래 방법으로 보완한다.
  - `main` 직접 push 감지 워크플로(`direct-push-alert.yml`): PR 머지가 아닌 커밋이 `main`에 들어오면 이슈를 만들고 PM 팀을 호출한다(Actions 봇의 자동 생성 커밋은 제외).
  - PM이 스프린트 점검 때 `main` 커밋 중 PR과 연결되지 않은 것을 확인한다(`org/access.md` "점검"). 직접 push가 확인되면 되돌리는 PR을 올리고 경위를 기록한다.
  - 승인을 강제하는 룰셋이 없어 승인 봇을 두지 않는다. `conventions/code-review.md` "봇 승인 대상 PR"의 봇 승인 조건을 만족하는 PR은 승인 없이 머지할 수 있다(2026-12-25 PM 결정).
- 저장소 CI 워크플로는 `statuses`·`checks` 쓰기 권한을 주지 않는다(Actions 기본 권한 읽기 전용 유지). 쓰기가 필요한 것은 repo-rule-keeper 호출 파일뿐이다.
- 저장소 CI 검사 이름은 잡 이름이므로 룰셋을 설정할 때 Actions 화면의 체크 이름으로 확인한다. frontend_recruiting_admin은 임시 저장소라 CI 필수 검사를 도입하지 않으며 engineering-playbook은 CI 검사가 없다.

#### 테스트 커버리지(Codecov)

- 테스트 커버리지는 Codecov(공개 저장소 무료 요금제)로 PR에 표시한다(2026-12-22 PM 결정). 대상은 테스트가 있는 backend·frontend·frontend_admin·design-system이다(frontend는 2026-12-23 추가, frontend#325).
- 테스트 CI 작업이 커버리지를 OIDC로 올려 저장소 시크릿이 없다. 설정은 저장소 루트 `codecov.yml`에 둔다.
- Codecov 검사는 정보 표시로만 두어 머지를 막지 않고 필수 검사에 넣지 않는다. 업로드 실패는 CI를 실패시키지 않으며 Dependabot PR은 업로드를 건너뛴다.
- PR 커버리지 댓글(2026-12-22 PM 결정): Codecov 무료 요금제 댓글은 바꾼 줄의 커버리지만 보여 주고 전체 커버리지는 보여 주지 않는다(`codecov.yml`의 `layout`도 무시된다). 그래서 테스트 CI가 조직 `.github` 저장소의 공통 액션 `coverage-comment`로 댓글 하나를 남긴다.
  - 내용: 위에 전체 커버리지(기준 브랜치 대비 변화, Codecov API 수치), 아래에 바꾼 줄의 커버리지(Codecov 댓글 본문을 옮겨 옴)를 표시한다. 원래 Codecov 댓글은 접으며 커밋마다 같은 댓글을 고친다.
  - 작성자: 전용 GitHub 앱 `choonsik-coverage-reportbot`(권한 Pull requests 쓰기만, Contents 권한 없음, 설치 대상은 위 네 저장소)이 남긴다. 키는 조직 시크릿 `COVERAGE_BOT_PRIVATE_KEY`다.
  - 권한 기준: GitHub은 Contents 쓰기가 없는 앱의 승인을 필수 승인으로 세지 않으므로 키가 새도 머지 조건을 채울 수 없다. Issues 쓰기만으로는 PR에 새 댓글을 달 수 없어 Pull requests 쓰기를 둔다(2026-12-23 시험, `.github`#37·#39).
  - 폴백과 실행 위치: 키를 읽지 못하는 PR(Dependabot·포크)이나 키 등록 전에는 `github-actions[bot]`으로 남긴다. 정보 표시라 실패해도 CI를 실패시키지 않으며 Codecov 처리를 최대 3분 기다리므로 테스트 잡의 마지막 단계에 둔다.
  - 새 저장소에 적용: 테스트 잡 마지막에 `uses: BOAZ-website/.github/.github/actions/coverage-comment@v1`을 두고 `with:`에 `file: <커버리지 결과 파일>`과 `app-private-key: ${{ secrets.COVERAGE_BOT_PRIVATE_KEY }}`를 넣는다.
  - 잡 권한에 `pull-requests: write`를 더하고 앱 설치 대상과 시크릿 접근 범위에도 그 저장소를 추가한다.

### 보안 설정

2026-12-22 현황이다(결정 0027). 대상 8개 저장소는 backend, frontend, frontend_admin, design-system, product-infra, engineering-playbook, 조직 `.github`, backend-docs(비공개)다.

| 항목 | 표준 | 2026-12-22 현황 |
|---|---|---|
| secret scanning, push protection | 공개 저장소 전부 켠다 | `.github`를 포함한 공개 저장소 모두 켜짐 |
| Actions `GITHUB_TOKEN` 기본 권한 | 읽기 전용. 쓰기가 필요한 워크플로는 파일의 `permissions:`에 직접 적는다 | 공개 저장소 모두 읽기 전용(2026-11-29 확인) |
| Dependabot 알림(alerts) | 켠다 | 8개 저장소 모두 켜짐 |
| Dependabot 보안 업데이트(security updates) | 켠다 | 8개 저장소 모두 켜짐 |
| Dependabot 버전 업데이트(`.github/dependabot.yml`) | 전환한 저장소마다 둔다 | backend, frontend, frontend_admin, design-system, product-infra, backend-docs, engineering-playbook |
| CodeQL 기본 설정(default setup) | 공개 저장소에 켠다. 필수 검사가 아니며 알림만 받는다 | 공개 저장소 9개(backend, frontend, frontend_admin, design-system, product-infra, engineering-playbook, `.github`, frontend_recruiting_admin, backend-load-test)에 켠다. 세부 예외는 아래 참조 |

- CodeQL 예외(2026-12-22 확인): backend-load-test는 분석할 코드가 없어 대상 언어가 비어 있다. backend-docs는 비공개 무료 플랜이라 켤 수 없다(403).

#### 알림 처리

- 알림 자체는 이슈를 만들지 않으며 저장소 Security 탭과 GitHub 알림·메일로만 보인다. 확인 담당은 저장소 담당 팀, 누락 점검은 PM이다.
- 취약점 알림이 생기면 Dependabot이 주간 일정과 무관하게 고친 버전 PR을 바로 올린다. 이 PR이 처리 대상이므로 별도 이슈와 Notion 티켓을 만들거나 갱신하지 않는다(2026-12-22 PM 결정).
- Critical·High 보안 PR은 알림 기준으로 다음 스프린트 안에 머지한다.
  - 머지할 수 없으면 `[Chore]` 이슈로 넘기거나 "영향 없음" 사유를 적고 알림을 닫는다(dismiss).
  - 의존성 충돌 등으로 Dependabot이 PR을 만들지 못한 알림도 처리 담당이 직접 고치는 `[Chore]` 이슈를 만들거나 "영향 없음" 사유를 적고 알림을 닫는다.
- 그 밖의 알림은 스프린트 회고 때 한 번 훑는다.
- Gradle 저장소(backend)는 의존성 그래프에 의존성을 제출해야 알림이 생긴다. GitHub는 `build.gradle`만 읽어서는 Gradle 의존성을 그래프에 넣지 않는다(2026-12-22 backend에서 Maven 패키지 0개 확인, 제출 후 435개·알림 100건).
  - 조직 `.github` 저장소의 재사용 워크플로 `gradle-dependency-submission.yml@v1`을 기본 브랜치 push와 수동 실행 때 부른다. 이 워크플로가 실패하면 알림도 멈추므로 저장소 담당 팀이 고친다.
- 전이 의존성(직접 선언하지 않은 라이브러리) 알림은 생태계에 따라 처리 방식이 다르다.
  - npm(pnpm 포함): Dependabot이 lockfile만 고치는 보안 PR을 올린다(frontend#296 `cross-spawn`). 다만 여러 버전으로 설치됐거나 상위 라이브러리가 수정 버전을 허용하지 않으면 PR을 못 만들 수 있다(2026-12-23 frontend, `brace-expansion`·`js-yaml`).
  - Gradle(backend): 보안 PR을 만들지 못한다.
  - PR이 없으면 처리 담당이 `[Chore]` 이슈를 만들고 직접 올린다. 수정 버전이 상위 라이브러리의 허용 범위 안이면 lockfile만 갱신하고(frontend#343) 아니면 그 라이브러리를 끌어오는 직접 의존성을 올린다. 사람이 올린 PR이므로 봇이 승인하지 않고 다른 팀원의 승인을 받는다.

#### Dependabot 버전 업데이트 설정

- 실행 일정과 대상: 매주 월요일 09:00(Asia/Seoul)에 저장소 기본 브랜치를 대상으로 실행한다.
- 제목과 라벨
  - `commit-message.prefix: "[Deps] "`의 끝 공백으로 Dependabot이 콜론을 붙이지 않게 해 제목 검사를 통과시킨다. repo-rule-keeper는 `[Deps]` PR에 `📦 DEPENDENCIES` 라벨 하나만 남긴다(`v1.3.0`부터).
  - `labels: ["📦 DEPENDENCIES"]`를 명시한다. 지정하지 않거나 `labels: []`로 두면 기본 라벨이 붙는다(2026-12-22 확인).
  - 기본 라벨 `dependencies`·생태계 라벨은 삭제하고 사람이 올린 chore PR과 구분하도록 팀 라벨 형식의 `📦 DEPENDENCIES` 하나만 붙인다(2026-12-22 PM 결정).
- 묶음 정책: `minor-and-patch`(패턴 `*`, minor·patch)로 묶고 major는 개별 PR로 받는다(처리 방법은 아래 "major 업데이트 처리"). `assignees`는 두지 않는다(봇 계정은 담당자로 지정할 수 없다).
- 대기 기간(`cooldown`): 안정성이 확인된 버전을 쓰고 공급망 공격으로 올라온 악성 버전을 피하기 위해 새 버전 출시 뒤 일정 기간이 지나야 PR을 올린다(2026-12-22 PM 결정).
  - minor·patch는 7일, major는 28일이다. 종류별 일수를 지원하지 않는 생태계(GitHub Actions, Terraform)는 `default-days: 7`이라 major도 7일이다.
  - 매주 월요일 실행이라 실제로는 minor·patch가 7~13일, major가 28~34일 뒤에 올라온다(미설정 시 GitHub 기본값은 3일).
  - 보안 업데이트 PR에는 적용되지 않는다. 대기 기간 중인 버전이 급히 필요하면 출시일과 이슈 트래커를 먼저 확인한 뒤 처리 담당이 직접 올리는 PR을 만든다.
  - `dependabot.yml`은 저장소마다 따로 읽히고 조직 `.github`에서 물려받을 수 없으므로 모든 저장소에 같은 값을 넣는다.
- 생태계: backend gradle·actions, frontend npm(pnpm)·actions, frontend_admin npm·actions, design-system npm·actions, product-infra terraform·actions, backend-docs actions, engineering-playbook actions.

#### 저장소별 예외

- backend: `org.springframework.boot*`를 별도 묶음 `spring-boot`로 받는다.
- design-system: 묶음 `build-toolchain`(style-dictionary, vite, `@vitejs/*`, typescript, react, react-dom)은 머지 전에 `npm run build`를 돌려 `dist/`를 커밋한다.
  - 사람 커밋이 반드시 생기므로 `rebase`·`recreate`·"Check for updates"로 갱신하지 않는다(다시 만들면 `dist/` 커밋이 사라진다).
  - 기본 브랜치가 바뀌면 처리 담당이 브랜치에 기본 브랜치를 merge하고 다시 빌드해 `dist/`를 커밋한다.
  - 사람 커밋이 생기므로 봇은 승인하지 않으며 처리 담당이 design-system 담당 팀을 리뷰어로 지정해 다른 팀원의 승인을 받는다(아래 "사람 커밋" 참고).
- product-infra: terraform 경로는 `/bootstrap`, `/envs/prod`다. `hashicorp/*` semver-major는 무시하며(provider 범위는 별도 결정) Python 시험 의존성은 제외한다(uv 해시 고정 requirements).
  - plan 게이트에 Dependabot 시크릿 `AWS_PLAN_ROLE_ARN`, `TF_STATE_BUCKET`, `AWS_ACCOUNT_ID`가 필요하다.
  - `Apply Ready`는 `envs/prod`만 plan하므로 `bootstrap/.terraform.lock.hcl`이 바뀌는 PR은 처리 담당이 그 lock으로 로컬 bootstrap plan을 돌려 결과(요약 줄, 오류 없음)를 PR 댓글에 남긴 뒤 머지한다.
  - provider 6.75.0 import ID 변경을 CI가 못 잡은 사례가 있었다(product-infra#257·#262).

#### 승인

minor·patch PR은 봇(조직 GitHub App `dependa-approvebot`)이 승인하고 머지는 처리 담당 팀원이 필수 검사를 확인한 뒤 직접 한다. 자동 머지는 쓰지 않는다(2026-12-22 PM 결정).

- 저장소의 `.github/workflows/dependabot-approve.yml`(호출 파일)이 조직 `.github` 저장소의 재사용 워크플로 `dependabot-approve.yml@v1`을 부른다.
- 적용 저장소: backend, frontend, frontend_admin, design-system, product-infra(product-infra#260), engineering-playbook.
- 승인 계정: 조직 GitHub App `dependa-approvebot`(비공개, 권한 Pull requests·Contents 쓰기, 2026-12-22 생성)이며 리뷰어 칸에 봇 이름과 아이콘이 보인다(`.github` `v1.5.0`).
- 앱 키 관리: 개인 키는 각 저장소의 Dependabot 시크릿 `APPROVE_BOT_PRIVATE_KEY`에만 두고 호출 파일이 `secrets: inherit`로 넘긴다. Actions 시크릿에는 두지 않으며 앱 설정은 조직 Owner가 관리한다.
- 업데이트 종류 라벨(`🔴 MAJOR`, `🟡 MINOR`, `🟢 PATCH`)을 적용 저장소의 모든 Dependabot PR에 붙여 PR 목록에서 구별한다(`.github` `v1.7.0`, `conventions/issue-pr.md` "라벨").
- 대상: 업데이트 종류가 minor·patch인 PR(GitHub Actions 업데이트 포함, 2026-12-22 PM 결정, `.github` #20). 묶음 PR은 묶인 업데이트 중 가장 큰 종류로 판정하며 보안 PR도 같은 기준이다.

#### 사람 커밋과 기본 브랜치 충돌

- 사람 커밋이 섞인 PR은 봇이 승인하지 않고 사람이 리뷰한다(2026-12-23 PM 결정. 2026-12-22 결정 "처리 담당이 커밋을 올려도 봇이 다시 승인함"을 변경).
  - 사람이 올린 커밋(PR 화면의 Update branch 버튼으로 생긴 merge 커밋 포함)으로 실행된 워크플로에는 Dependabot 시크릿이 전달되지 않아 봇 승인이 실패한다(product-infra#257).
  - 앱 키를 Actions 시크릿에 두면 쓰기 권한자가 브랜치의 워크플로로 키를 꺼내 설치된 모든 저장소의 PR을 봇 이름으로 승인할 수 있고 의존성과 무관한 사람 변경도 봇 승인만으로 머지되므로 두지 않는다.
  - 봇 PR은 Update branch 버튼이나 직접 커밋으로 갱신하지 않고 `@dependabot rebase` 댓글로 갱신한다. Dependabot은 사람 커밋이 섞인 PR에서 `rebase`를 무시한다.
  - 사람 커밋이 섞였을 때 사람이 넣은 수정을 버려도 되면 `@dependabot recreate`로 다시 만들게 한다(사람 수정은 덮어써진다). 수정을 남겨야 하면 처리 담당이 저장소 담당 팀을 리뷰어로 지정해 다른 팀원의 승인을 받는다.
- 기본 브랜치 충돌: Dependabot PR이 기본 브랜치와 충돌하면 PR 워크플로가 실행되지 않아 업데이트 종류 라벨·봇 승인·CI가 모두 빠진다. 충돌은 손으로 풀지 않는다(사람 커밋이 생기면 위 "사람 커밋" 경우가 된다).
  - 처리 담당이 저장소 Insights → Dependency graph → Dependabot에서 해당 생태계(`package.json` 등)의 Recent update jobs를 열고 "Check for updates"를 누른다. Dependabot이 최신 기본 브랜치 기준으로 PR을 다시 쓰거나 새 PR로 대체한다.
  - `@dependabot rebase`·`recreate` 댓글은 대기열에서 오래 반응이 없을 수 있으므로 댓글로 10분 넘게 반응이 없으면 위 버튼을 누른다(2026-12-23 확인, frontend#327).

#### 코드 소유자와 버전 PR 처리

- 봇은 코드 소유자가 될 수 없어 manifest 파일(의존성 선언 파일)의 CODEOWNERS 줄은 두지 않는다(2026-12-22 제거). 의존성 파일을 바꾸는 사람 PR에도 담당 팀 리뷰가 자동으로 요청되지 않으며 승인 1명은 룰셋이 요구한다.
- major PR: 처리 담당이 저장소 담당 팀을 리뷰어로 지정하고 다른 팀원의 승인을 받는다(확인 항목과 머지 시점은 아래 "major 업데이트 처리").
- Actions 업데이트 PR: minor·patch면 봇이 승인하지만 승인 1명 조건만 채운다. `/.github/workflows/` 줄의 워크플로 승인 게이트는 `master`로 유지하므로 처리 담당이 `master` 팀을 리뷰어로 직접 추가한다(2026-12-22 PM 결정).
- product-infra: 2nd-infra 코드 소유자 범위에서 `.terraform.lock.hcl`을 뺐다(문서와 `.tf`의 범위는 위 "워크플로 파일 리뷰"). lock 파일만 바뀐 minor·patch PR(provider 묶음 PR)은 봇 승인과 plan 게이트(`Apply Ready`)로 머지한다.
  - `versions.tf`·워크플로 등 code owner가 있는 파일이 함께 바뀌거나 major면 2nd-infra가 승인한다(2026-12-22 PM 결정, product-infra#260).
- engineering-playbook: Actions 업데이트만 받는다. minor·patch는 봇이 승인하지만 워크플로 파일이 바뀌므로 위 "Actions 업데이트 PR"대로 `master` 승인도 받는다.
- backend-docs: Actions 업데이트만 받으며 승인 봇을 두지 않는다("룰셋 표준"). 비공개 무료 플랜이라 CODEOWNERS 자동 요청이 없어 처리 담당이 리뷰어를 직접 지정한다.
- 버전 업데이트 PR 처리: 담당은 저장소 담당 팀이며 일반 버전 PR은 주간 스프린트에서 리뷰한다.
  - CodeRabbit은 봇 PR을 자동 검토하지 않으므로 major PR은 처리 담당이 `@coderabbitai review` 댓글로 검토를 요청한다.
  - 모집 시즌 중 major PR은 시즌이 끝날 때까지 두되 A 분류와 Critical·High 보안 업데이트는 예외다(아래 "major 업데이트 처리").

#### major 업데이트 처리

major 버전을 들이는 모든 PR에 적용한다(2026-12-23 PM 결정, `decisions/0030-dependency-major-update-classes.md`). Dependabot PR을 대체한 사람 PR도 같은 분류·확인·머지 시점을 따르고 본문에 원본 Dependabot PR 링크와 분류를 적는다.

- 위 "저장소별 예외"(design-system `dist/` 재빌드, product-infra plan 등)가 이 항목보다 우선한다.
- 안내 댓글(적용 예정: .github#43 머지와 `v1` 태그 이동 뒤): major PR이 열리면 조직 `.github`의 승인 워크플로가 분류·확인 항목을 댓글로 한 번 단다(머지는 막지 않는다).
  - 대상은 이 워크플로를 부르는 backend, frontend, frontend_admin, design-system, product-infra, engineering-playbook이다. 적용 전이거나 backend-docs이면 처리 담당이 아래 표를 직접 확인한다.
- 처리 담당이 major가 무엇을 바꾸는지로 분류하고 분류를 PR 댓글 첫 줄에 적는다. 여러 분류에 걸치거나 애매하면 위험한 쪽(아래 표의 아래쪽)으로 본다.
- CI 통과는 머지 조건의 일부일 뿐이다. vite 8(frontend#332)은 lint·type·test·build를 모두 통과했지만 빌드 CSS에서 `backdrop-filter`가 빠졌고 화면 비교로만 드러났다.

| 분류 | 예 | 처리 | 머지 전 확인 |
|---|---|---|---|
| A 개발 도구 | eslint 플러그인, globals, stylelint 플러그인, 테스트 도구 | 확인 후 바로 머지 | CI 통과. 추가된 lint 규칙 위반은 아래 "봇 PR에 수정 얹기" 기준으로 처리한다 |
| B 빌드 산출물 | vite·플러그인, CSS 처리·압축기, TypeScript(design-system `.d.ts`), Gradle 플러그인 | 산출물 비교 후 머지 | 릴리스 노트의 기본값 변경 확인, 기준 브랜치와 PR의 빌드 결과 비교(파일 목록·크기, 소스에 쓴 CSS 속성이 남았는지), 영향 화면 전후 비교 |
| C 실행 동작 | react·react-dom, 라우터, TanStack Query, Spring Boot, Hibernate, JJWT | 별도 이슈·PR | 코드 수정과 회귀 확인. 아래 "저장소별 확인" |
| D 배포·인프라 경로 | 배포·롤백 워크플로가 쓰는 Actions, Terraform core·provider | 확인 후 머지, 단독 배포 | SHA 핀과 태그 커밋 일치, 릴리스 노트의 입력값·권한·런타임 변경, `deploy`·`rollback` 워크플로의 `with` 입력 대조. Terraform은 아래 "저장소별 확인" |
| E 실행 환경과 묶임 | `@types/node`, Java toolchain, `engines.node` | 받지 않는다 | `dependabot.yml` `ignore`에 넣는다. 실행 환경을 올리는 PR에서 함께 올린다 |

#### 머지 시점과 예외

- 머지 시점
  - B·C·D는 릴리스 PR(`dev` → `main`)이 열려 있는 동안, 배포 금지 기간, 모집 시즌에는 머지하지 않는다. A는 제한이 없다.
  - B·C·D는 장애 때 원인을 나누기 위해 한 번에 하나씩 머지한다. 앞의 것이 dev에서 확인된 뒤 다음 것을 머지한다.
  - 머지한 B·C·D는 릴리스 PR 본문에 적고 첫 운영 배포 때 처리 담당이 배포 로그와 영향 화면을 확인한다.
- product-infra는 `dev`와 릴리스 PR이 없다. 이 절과 아래 "되돌리기"의 `dev`는 `main`으로 읽는다.
  - B·C·D는 앞의 것을 적용해 확인한 뒤 다음 것을 머지하고, 적용 결과는 PR에 적는다.
  - 되돌릴 때는 `main` 대상 revert PR을 머지해 적용한다.
- 배포·롤백 워크플로가 쓰는 Actions(D): PR CI는 이 워크플로를 실행하지 않고 비운영 배포 환경도 없으므로 첫 실행이 운영 배포다.
  - 다른 B·C·D나 배포 방식을 바꾸는 변경 없이 배포 금지 기간이 아닌 평시에 단독 릴리스로 내보낸다.
  - 릴리스에는 dev의 변경이 모두 들어가므로 dev에만 있는 B·C·D와 배포 방식 변경을 먼저 릴리스한 뒤 머지한다. 머지한 뒤에는 이 릴리스가 끝날 때까지 다른 B·C·D와 배포 방식 변경을 dev에 머지하지 않는다.
  - 배포와 롤백이 같은 Action을 쓰면 둘이 함께 깨질 수 있으므로 머지 전에 롤백 워크플로 없이 직전 산출물로 되돌리는 방법이 있는지 확인하고 PR 댓글에 적는다.
- 보안 업데이트 예외: Critical·High 알림을 고치는 업데이트는 major여도 위 머지 시점 제한과 아래 lockfile 7일 제한을 적용하지 않는다. 분류별 확인은 그대로 하며 배포 금지 기간에는 `process/release.md`의 hotfix 절차(PM 승인)를 따른다.

#### 수정·무시·되돌리기·lockfile

- 봇 PR에 수정 얹기: 수정이 몇 줄이고 운영 산출물이 같고 되돌리기 쉬우면 처리 담당이 Dependabot PR에 커밋을 얹는다(frontend_admin#309, `@eslint/js` 10).
  - 하나라도 해당하지 않으면 Dependabot PR을 닫고 `[Chore]` 이슈와 PR로 대체한다(frontend#341, vite 8에 `cssMinify` 설정 추가).
  - design-system의 `dist/` 재빌드 커밋은 기존 규칙에 따른 것이라 여기에 해당하지 않는다. 규칙을 끄거나 `eslint-suppressions.json`을 늘려 통과시키지 않는다.
- 받지 않는 major
  - 실행 환경과 묶인 패키지(E)는 PR 댓글(저장소에 기록이 남지 않음)이 아니라 `dependabot.yml` `ignore`(`update-types: ["version-update:semver-major"]`)에 넣고 같은 줄에 사유와 다시 볼 조건(예: "Node 런타임을 올릴 때 함께 올림")을 주석으로 남긴다.
  - 그 밖에 당장 받지 않을 major는 `@dependabot ignore this major version` 댓글을 남기고 사유를 같은 댓글에 적는다.
- 되돌리기: dev에서 해당 PR의 merge 커밋을 revert하는 PR을 올린다(`git revert -m 1`). 릴리스 PR이 열려 있으면 revert를 dev에 머지해 릴리스에서 뺀다.
  - 이미 `main`에 나갔으면 `hotfix/*`로 되돌리고(`process/release.md`) 같은 major가 다시 올라오지 않게 ignore 댓글을 남긴 뒤 대체 작업 이슈를 만든다.
- lockfile: 사람이 lockfile에 새 버전을 넣을 때도 출시 7일이 지난 버전만 넣는다(보안 업데이트 예외).
  - Dependabot은 대기 기간을 pnpm `minimumReleaseAge`로 넘기므로 lockfile에 7일이 안 된 버전이 있으면 그 저장소의 npm 업데이트 job이 모두 실패한다(2026-12-23 frontend, `@babel/core` 7.29.21).
  - 보안 수정 버전이면 그대로 두고 이전 버전으로 되돌리지 않으며 `minimumReleaseAge`를 줄이거나 끄지도 않는다. 처리 담당이 job 로그에서 막힌 버전을 확인하고 출시 7일이 지나면 "Check for updates"로 다시 실행한다.
  - 그 전에 필요한 업데이트는 사람이 PR로 올린다. 보안 업데이트 job에는 대기 기간이 적용되지 않으므로 영향이 없다.
  - 보안 수정이 아니면 처리 담당이 출시 7일이 지난 버전으로 lockfile을 다시 만들어 사람 커밋으로 푼다.
- 확인 결과는 PR 댓글에 요약 줄(비교 대상, 결과)로 남긴다. A는 분류 한 줄이면 된다.

#### 저장소별 확인(C·D)

- backend Spring Boot major
  - 새 Boot가 요구하는 최소 JDK가 EC2·CI의 JDK 이하인지 먼저 확인하고 springdoc·spring-cloud-aws 같은 Boot 라인별 의존성의 대응 버전을 PR에 적는다.
  - Testcontainers 테스트가 건너뛰어지지 않고 돌았는지, dev 프로필에서 Flyway 적용 뒤 `validate`가 통과하는지, `/api-docs` 전후가 같은지 확인한다.
  - 스펙이 바뀌면 frontend `pnpm generate:types` 이슈를 먼저 만든다. 인증 흐름(소셜 로그인, refresh, 관리자 역할별 접근)은 컨트롤러 테스트가 보안을 우회하므로 dev에서 직접 확인한다.
- frontend·frontend_admin React·라우터 major: `@types/react*`를 같은 PR에서 올린다. React Compiler 호환, 직접 URL 진입·새로고침·뒤로 가기, 401 뒤 토큰 재발급 흐름을 가짜 API로 확인한다.
- design-system major: `dist/` diff가 비교 증거다. 소비 저장소에서 새 태그로 빌드와 화면 비교를 한 뒤 배포한다.
- Terraform core·provider
  - 도구 버전만 올리는 PR은 `envs/prod`와 `bootstrap` plan이 모두 "No changes"여야 한다. 리소스가 바뀌면 리소스 변경 PR로 나누고 보호 리소스 규칙을 따른다.
  - core는 `TF_VERSION`, `required_version`, `.tflint.hcl`을 한 PR에서 올린다. 새 core로 쓴 state는 이전 core가 읽지 못할 수 있으므로 core를 올리기 전에 state 버킷에서 이전 state를 복원할 수 있는지 확인한다.
- 실행 환경 major(Node, JDK)는 Dependabot 대상이 아니다. `[Chore]` 이슈 하나에서 `.nvmrc`·CI·배포의 버전, 서버 JDK 설치, E 분류 패키지와 `ignore` 제거를 함께 처리한다.

#### 규칙 예외와 보안 기본값

- Dependabot 규칙 예외(`conventions/issue-pr.md` "PR")
  - Dependabot 커밋은 `type: 설명 (#번호)` 형식을 따르지 않는다(로컬 훅만 검사하므로 허용).
  - Dependabot PR은 이슈 연결·리뷰어 검사에서 면제된다(승인 1명은 룰셋이 요구한다).
  - 담당자는 면제하지 않으므로 처리를 맡은 팀원이 자기를 담당자로 지정해야 머지할 수 있다. 누가 처리하고 머지했는지 남기기 위해서다(2026-12-22 PM 결정, `.github` `v1.6.0`).
- 조직 Actions 설정 "Allow GitHub Actions to create and approve pull requests"는 끈다(2026-12-23 PM 결정, 조직·모든 저장소 `can_approve_pull_request_reviews: false`).
  - 켜 두면 쓰기 권한자가 브랜치의 워크플로에서 기본 토큰(`GITHUB_TOKEN`)으로 자기 PR을 승인할 수 있다.
  - 기본 토큰으로 PR을 만들거나 승인하는 워크플로가 없음을 확인했으며 Dependabot 봇 승인은 앱 토큰을 쓰므로 영향이 없다.
- 시크릿은 코드, 문서, PR, 이슈, AI 도구에 넣지 않는다(`conventions/doc-writing.md`, `conventions/ai-usage.md`).

## 새 저장소 추가

따라 하는 순서는 [process/new-repo.md](../process/new-repo.md)에 있다. 아래는 사람이 정하는 기준과 스크립트가 하지 않는 항목이다.

### 스크립트가 하는 것

`tools/setup-repo.sh`가 기본 브랜치, 머지 설정, Actions 권한, `master` 팀 push, 라벨, 보안 설정, 하네스 파일 PR, 룰셋, Actions 정책, 로컬 커밋 훅을 맞춘다([process/new-repo.md](../process/new-repo.md) "스크립트가 하는 일"). 있던 파일과 룰셋, 같은 이름 라벨의 색과 설명은 덮어쓰지 않는다. 머지 방식, Actions 기본 권한, 보안 설정은 기준에 맞게 바꾸고, 없는 라벨을 추가하고 쓰지 않는 GitHub 기본 라벨을 지운다.

- 이슈 템플릿은 조직 `.github` 저장소의 기본값이 자동으로 적용되므로 새 저장소에 복사하지 않는다.
- 제목 검사·자동 라벨·Assignee 자동 지정·대상 브랜치 경고는 repo-rule-keeper에 들어 있으므로 저장소별 파일(`title-guard.yml`, `auto-label.yml`, `auto-assign.yml`, `pr-base-guard.yml`)을 따로 두지 않는다.
- 룰셋은 하네스 파일 PR을 올린 직후에 만든다. `repo-rule-keeper`는 그 첫 PR에서도 실행된다.

### 사람이 정하는 것

- [ ] 저장소 이름, 공개 범위, 기본 브랜치(`dev` 또는 `main`), Project 기본값
- [ ] 기수 팀 권한을 준다(`org/access.md` "팀별 저장소 권한")
- [ ] `AGENTS.md`와 PR 템플릿의 빈칸을 채운다(값은 아래 "저장소 쪽 안내 문구 견본", AI 도구 규칙은 `conventions/ai-usage.md`)
  - 표식 블록 2개가 견본과 같은 판인지 확인한다. 다르면 아래 견본을 따른다
- [ ] 조직 Owner가 앱 `ganadi-harnessbot`(모든 저장소)과 `doguri-approvebot`(공개 저장소) 설치 대상에 저장소를 추가하고, `doguri-approvebot` 신뢰 정책을 등록한다

### 저장소에 따라 직접 하는 것

- [ ] 기존 이슈를 조직 Project에 넣고 Project 값을 지정한다. 자동 추가 규칙은 무료 플랜이라 1개뿐이므로 PM이 일괄로 넣는다
- [ ] lefthook을 쓰면 frontend_admin의 `scripts/check-commit-msg.mjs`를 복사하고 `lefthook.yml`의 `commit-msg` 설정을 옮긴다. 이미 lefthook 설정이 있으면 덮어쓰지 않고 `commit-msg` 부분만 더한다. `package.json`에 `lefthook` 개발 의존성과 `"prepare": "lefthook install"`을 넣는다
- [ ] 커밋 훅이 AI 표기가 있는 커밋을 거절하는지 확인한다
- [ ] CI를 만들면 검사 이름을 룰셋 필수 검사에 더한다
- [ ] 코드가 들어간 뒤 CodeQL 기본 설정을 확인한다
- [ ] 공개 저장소에서 CodeRabbit을 쓰면 조직 Owner가 앱 `coderabbitai` 설치 대상에 저장소를 추가하고, CodeRabbit이 읽을 playbook 문서를 `.coderabbit.yaml`에 지정한다(`conventions/ai-usage.md`)
- [ ] 코드 저장소면 조직 `.github` 저장소 `.github/scripts/docs-approve.js`의 `HOTFIX_REPOS`에 추가한다
- [ ] 커버리지 댓글을 쓰면 위 "테스트 커버리지(Codecov)"대로 설정한다
- [ ] `.gitignore`에 `.env`, `*.pem`, `*.tfstate`, 서비스 계정 키 JSON 패턴을 둔다
- [ ] `.github/dependabot.yml`을 "보안 설정"의 Dependabot 버전 업데이트 설정대로 만들고 GitHub 기본 라벨 `dependencies`·생태계 라벨이 생기면 지운다
- [ ] 공개 저장소에서 Dependabot 버전 업데이트를 쓰면(GitHub Actions만 업데이트하는 저장소 포함) 조직 `.github` 저장소 견본 `workflow-templates/dependabot-approve.yml`을 `.github/workflows/`에 같은 이름으로 복사하고 업데이트 종류 라벨 3개(`conventions/issue-pr.md` "라벨")를 만든다
  - 조직 Owner가 앱 `dependa-approvebot`의 설치 대상에 저장소를 추가하고 저장소 Dependabot 시크릿 `APPROVE_BOT_PRIVATE_KEY`에 앱 개인 키를 등록한다("보안 설정"의 승인)
- [ ] Gradle 저장소면 조직 `.github` 저장소 견본 `workflow-templates/gradle-dependency-submission.yml`을 `.github/workflows/`에 같은 이름으로 복사하고 한 번 수동 실행해 의존성 그래프에 Maven 패키지가 나타나는지 확인한다("보안 설정"의 알림 처리)
- [ ] AWS 배포가 필요하면 배포 롤 신뢰 조건을 `org/aws-access.md` 절차대로 설정한다([org/aws-access.md](../org/aws-access.md))
- [ ] 공개 저장소는 `LICENSE`를 넣는다(위 라이선스 표)
- [ ] 하네스 파일 PR을 머지한 뒤 저장소 목록이 있는 곳에 새 저장소를 추가한다
  - `.github/workflows/harness-sync.yml`의 `options`와 `matrix`
  - 이 문서의 표, `conventions/git.md` "커밋"의 강제 수단 표, `conventions/issue-pr.md` "분류 방식"의 Project 기본값 표
  - `tools/audit-harness.sh`의 점검 대상 목록
  - 조직 `.github` 저장소 `README.md` "저장소별 적용 현황" 표
  - 워크스페이스 루트 `CLAUDE.md`의 저장소 표
- [ ] 위 파일을 기본 브랜치에 머지한 뒤 engineering-playbook 폴더에서 `tools/audit-harness.sh --repo <저장소>`를 실행해 FAIL이 없는지 확인한다. 룰셋, 라벨, 빈칸, 블록 판은 검사하지 않으므로 직접 확인한다

## 주간 저장소 점검

- 이 저장소의 `.github/workflows/harness-audit.yml`이 매주 월요일 `tools/audit-harness.sh --strict`를 실행한다. Actions 화면의 "Run workflow"로 직접 실행할 수도 있다.
- 공개 저장소의 지침 파일, 커밋 훅, `repo-rule-keeper` 호출 파일, CODEOWNERS, PR 템플릿이 빠지거나 깨졌는지 본다. 룰셋, 라벨, 블록 판, 문서 내용은 검사하지 않는다.
- 이슈나 PR을 자동으로 만들지 않는다. 실패하면 GitHub 알림을 받은 사람이 실행 로그를 보고 처리한다.
  - "상세 항목"에 `FAIL`이 있으면 문제가 있는 저장소에 이슈와 PR을 만들어 고친다. 스크립트의 판단이나 점검 대상 목록이 틀렸으면 이 저장소에서 고친다.
  - `중단:`으로 끝났으면 GitHub 조회 실패다. 다시 실행하고, 반복되면 이 저장소에 이슈를 만든다.
  - `WARN`은 실패가 아니다.
- 예약 실행의 실패 알림은 한 사람에게만 간다. 받는 사람을 바꾸려면 새로 받을 사람이 Actions 화면에서 이 워크플로를 껐다가(Disable workflow) 다시 켠다(Enable workflow).
- 저장소에 60일 동안 활동이 없으면 GitHub가 예약 실행을 끈다. 같은 화면에서 다시 켠다.

## 하네스 동기화 실행

- 이 저장소의 `.github/workflows/harness-sync.yml`이 매일 09:37(Asia/Seoul)에 대상 저장소의 하네스 파일을 견본과 비교하고, 다르면 `ganadi-harnessbot`이 고친 PR을 올린다(`decisions/0048-harness-sync-bot.md`).
- 바로 확인하려면 직접 실행한다. Actions 화면의 "하네스 동기화"에서 "Run workflow"를 누르고 저장소를 고른다. 브랜치는 `main`으로 둔다.
  - "바뀔 파일만 보고 PR은 만들지 않음"이 기본으로 켜져 있다. 실행 로그에서 바뀔 파일을 확인한 뒤 이 항목을 끄고 다시 실행하면 PR이 만들어진다. backend-docs는 바뀔 것이 있는지만 표시한다.
- 만들어진 PR은 `conventions/code-review.md` "하네스 동기화 PR"에 따라 처리한다.
- 견본은 조직 `.github` 저장소의 `v1`에서 읽는다. 견본을 고쳐도 `v1`을 옮기기 전에는 반영되지 않는다.
- 예약 실행이 실패하면 실행 로그에서 실패한 저장소와 이유를 확인해 고친다. 실패 알림을 받는 사람을 바꾸는 방법과 예약 실행이 꺼지는 조건은 위 "주간 저장소 점검"과 같다.
- 새 저장소에 적용하려면 조직 Owner가 앱 설치 대상에 저장소를 추가하고, 워크플로의 저장소 목록 2곳(`options`, `matrix`)에도 추가한다.
- 앱에는 개인 키를 만들지 않는다. 앱 설정의 "Workload federation"에 아래 정책을 둔다. 워크플로 파일 이름이나 실행 방식을 바꾸면 정책도 함께 바꾼다.

| 정책 항목 | 값 |
|---|---|
| 저장소 | `BOAZ-website/engineering-playbook` |
| 워크플로 파일 | `.github/workflows/harness-sync.yml` |
| 브랜치 | `main` |
| 실행 이벤트 | `schedule`, `workflow_dispatch` |

- 멈추려면 조직 Owner가 앱 설치를 일시 중지(Suspend)한다.

## 저장소 보관

- 임시 저장소는 만들 때 종료일(절대 날짜)을 이 문서의 표에 적는다(예: frontend_recruiting_admin, 2026-12-28 뒤).
- 보관(archive) 전 체크리스트
  - [ ] 열린 이슈·PR을 정리한다(이관 또는 닫기)
  - [ ] 시크릿, 배포 자격, AWS 연결(배포 롤 신뢰 조건)을 회수한다
  - [ ] 팀 권한을 정리한다
  - [ ] README 저장소 표와 이 문서의 표에서 빼거나 "보관"으로 표시한다
  - [ ] `tools/audit-harness.sh`의 점검 대상 목록에서 뺀다
  - [ ] 조직 Project 보드의 열린 항목을 정리한다
- 보관 실행은 Owner가 맡는다.

## 적용 기록

끝난 적용 작업의 기록이다. 지금 지킬 규칙과 저장소별 설정은 위 절에 있다.

| 순서 | 단계 | 일자 | 담당 | 완료 조건 |
|---|---|---|---|---|
| 1 | playbook 공개 | 2026-11-24 | PM | 저장소 공개 상태(완료) |
| 2 | 재사용 워크플로 도입(경고만) | 2026-11-28 | PM | playbook 로컬 호출 적용(완료) |
| 3 | 저장소별 전환 | 2026-11-29(PM 결정으로 앞당김) | PM | 저장소별 전환 PR 머지, 저장소 포인터 반영(완료, backend는 PR #260으로 2026-11-29 반영) |
| 4 | 차단 전환 | 2026-11-29(룰셋 적용, PM 결정으로 앞당김) | PM | 공용 검사 실패 시 머지 차단 확인. 공개 저장소 룰셋에 필수 검사 `repo-rule-keeper`, `dev`가 기본인 저장소의 `main` 룰셋에는 `repo-rule-keeper (main)` |

- 단계 3은 다른 저장소 적용 기준이다.
- AI 지침 파일의 표식 블록은 8개 저장소 모두 같은 판으로 기본 브랜치에 반영했다(2026-11-29).
- 라벨 정리
  - frontend의 사람 이름 라벨 3개는 PM 결정으로 2026-11-28 삭제했다. 담당자는 Assignee로 본다.
  - frontend `🎉 INIT`(15건)·`🚀 Deploy`(9건), product-infra `🚀 DEPLOY`(3건)는 기존 이슈·PR에 `🧹 CHORE`·`🚀 RELEASE`를 붙인 뒤 2026-11-28 삭제했다.
  - GitHub 기본 라벨 9개(bug, documentation, enhancement 등)도 모든 저장소에서 삭제해 남는 라벨은 작업 종류 9종과 backend 기능 라벨뿐이다.

## 저장소 쪽 안내 문구 견본

- 각 저장소의 `AGENTS.md`에 아래 견본을 이 순서로 넣는다: 필수 받기, 작업별로 먼저 읽을 문서(둘 다 표식 있음), 그 아래 협업 규칙(표식 없음).
  - 표식 블록은 이 견본에서만 고친다.
  - playbook 규칙 본문만 고치면 저장소 파일은 고치지 않아도 된다.
  - 견본 블록 내용을 고치면 표식 날짜를 새 판으로 바꾸고 각 저장소 블록과 조직 `.github` 저장소 `templates/AGENTS.md`도 같은 판으로 바꾼다.
  - 바꾼 뒤 `tools/audit-harness.sh --include-private`를 실행해 `PLAYBOOK-BLK` 열의 날짜가 견본과 같은지 직접 비교한다. 날짜가 달라도 FAIL이 나지 않는다. `templates/AGENTS.md`는 이 스크립트가 보지 않으므로 따로 확인한다.
- 저장소 지침 파일에는 playbook 규칙 본문(문서 작성 규칙, 브랜치·커밋·이슈·PR 규칙 등)을 복사해 두지 않는다. 저장소 고유 정보(스택, 명령어, 구조, 저장소 고유 절차·보안 값)만 둔다.
- 협업 규칙은 저장소마다 값이 달라 표식 밖에 둔다. 공통 문서 목록은 작업별 안내 표 한 곳에만 둔다.
- 블록 앞뒤 표식 `<!-- playbook-block:start YYYY-MM-DD -->`·`<!-- playbook-block:end -->`의 날짜로 견본과 저장소 블록이 같은 판인지 확인한다.
- `CLAUDE.md`는 `@AGENTS.md` 한 줄만 둔다. `AGENTS.md`가 없는 저장소는 `CLAUDE.md`에 넣는다.
- 견본의 자리 표시 값은 아래에서 가져온다.
  - "커밋 훅" 줄은 lefthook을 쓰거나 훅이 없는 저장소에서는 지운다. lefthook은 패키지를 설치할 때 켜진다.
  - `<형식>`, `<있음/없음>`, `<항목>`: 위 "브랜치·커밋·PR 확인" 표의 "커밋 형식·훅"과 "PR 저장소별 확인" 값
  - `<이 저장소 Project 기본값>`: `conventions/issue-pr.md` "분류 방식"의 저장소 기본값 표
- 받기 블록은 macOS 기본 bash 3.2, Linux bash, Git Bash(Windows)에서 쓸 수 있다. `sh`로는 실행하지 않는다.

`````
<!-- playbook-block:start 2026-11-29f -->
## 필수: engineering-playbook 먼저 받기

- 이 저장소에서 작업하기 전에 이 저장소 폴더에서 아래 명령을 그대로 실행한다. engineering-playbook 공식 저장소의 `main`을 같은 상위 폴더(`../engineering-playbook`)에 받고 확인한다. 처음이면 클론하고, 이미 있으면 최신으로 맞춘다.
  ```bash
  (
    set -e
    P=../engineering-playbook
    fail() { echo "중단: $1" >&2; exit 1; }
    [ -d "$P" ] || git clone -q https://github.com/BOAZ-website/engineering-playbook.git "$P" || fail "클론 실패"
    cdup=$(git -C "$P" rev-parse --show-cdup) || fail "저장소를 읽지 못함"
    [ -z "$cdup" ] || fail "${P}가 저장소 최상위 폴더가 아님"
    url=$(git -C "$P" remote get-url origin) || fail "origin을 읽지 못함"
    u=${url%/}; u=${u%.git}
    case "$u" in
      https://github.com/BOAZ-website/engineering-playbook|git@github.com:BOAZ-website/engineering-playbook|ssh://git@github.com/BOAZ-website/engineering-playbook) ;;
      *) fail "origin이 공식 저장소가 아님(허용: https://github.com/BOAZ-website/engineering-playbook, git@github.com:BOAZ-website/engineering-playbook, ssh://git@github.com/BOAZ-website/engineering-playbook)" ;;
    esac
    hidden() {
      lf=$(git -C "$P" ls-files -v) || fail "파일 목록을 읽지 못함"
      rc=0; printf '%s\n' "$lf" | LC_ALL=C grep -q '^[a-zS] ' || rc=$?
      [ "$rc" -ne 0 ] || fail "변경을 숨기는 표시(assume-unchanged·skip-worktree)가 있음"
      [ "$rc" -eq 1 ] || fail "검사 실패(grep 종료 코드 $rc)"
    }
    st=$(git -C "$P" status --porcelain -uno) || fail "상태를 읽지 못함"
    [ -z "$st" ] || fail "수정한 파일이 있음"
    hidden
    git -C "$P" fetch -q origin +refs/heads/main:refs/remotes/origin/main || fail "받기 실패"
    want=$(git -C "$P" rev-parse --verify refs/remotes/origin/main) || fail "origin/main을 읽지 못함"
    git -C "$P" switch -q main || fail "main으로 바꾸지 못함"
    git -C "$P" merge -q --ff-only "$want" || fail "main을 공식 main으로 맞추지 못함"
    head=$(git -C "$P" rev-parse --verify HEAD) || fail "HEAD를 읽지 못함"
    [ "$head" = "$want" ] || fail "HEAD가 공식 main과 다름"
    st=$(git -C "$P" status --porcelain -uno) || fail "상태를 읽지 못함"
    [ -z "$st" ] || fail "수정한 파일이 있음"
    hidden
    echo "확인 완료: $want"
  )
  ```
- 확인 기준: 명령이 `확인 완료`를 출력하고 종료 코드 0으로 끝났을 때만 그 내용을 따른다. 어느 단계든 실패하면 그 자리에서 멈추고 0이 아닌 종료 코드를 낸다. `../engineering-playbook`이 저장소 최상위 폴더가 아니거나 origin이 공식 저장소가 아니거나 수정한 파일·변경을 숨기는 표시가 있으면 받기 전에 멈춰 기존 `main`을 바꾸지 않는다.
- 공식 저장소 주소로 인정하는 것은 `https://github.com/BOAZ-website/engineering-playbook`, `git@github.com:BOAZ-website/engineering-playbook`, `ssh://git@github.com/BOAZ-website/engineering-playbook` 세 가지(끝의 `.git`, `/`는 있어도 됨)뿐이다. 포크나 다른 주소로 받은 폴더는 기준으로 쓰지 않는다.
- 브랜치·커밋·이슈·PR·리뷰·권한·문서 작성을 포함한 모든 개발 규칙은 engineering-playbook의 지침을 따른다. 이 파일과 playbook 내용이 다르면 playbook이 우선한다.
- AI 도구는 위 확인 기준을 만족하지 못하면 개발 작업(코드 수정, 커밋, 이슈·PR 생성)을 시작하지 않고 사용자에게 알린다. playbook 없이 AI로 개발할 수 없다.
- 파일 수정, 커밋, 푸시, 이슈·PR 생성, 댓글·리뷰 게시를 하지 않는 읽기·리뷰·질문 답변은 위 확인 없이 할 수 있다. 읽기 전용 환경에서는 받기 명령을 실행하지 않는다.
- 확인 없이 한 리뷰는 playbook 기준을 확인하지 못했음을 결과에 밝히고, playbook 규칙 위반 여부는 단정하지 않는다. 결과를 댓글로 올리거나 파일을 고치려면 먼저 위 확인 기준을 만족해야 한다.
<!-- playbook-block:end -->

<!-- playbook-block:start 2026-11-29e -->
## 작업별로 먼저 읽을 playbook 문서

공통 규칙은 아래 문서에만 있고 이 파일에 복사하지 않는다. 이 저장소 고유 규칙은 아래 "협업 규칙" 절에만 둔다. 해당 작업을 하기 전에 표의 문서와 "협업 규칙" 절을 함께 읽고 따른다.

| 작업 | 먼저 읽을 곳(`../engineering-playbook/` 기준) |
|---|---|
| 이슈 만들기 | `conventions/issue-pr.md` "이슈", "분류 방식", "분류 기준". 이슈는 `gh issue create`가 아니라 `tools/new-issue.sh`로 만든다 |
| 브랜치·커밋 | `conventions/git.md`, 이 저장소 값은 `conventions/repos.md`의 이 저장소 행 |
| PR 올리기·머지 | `conventions/issue-pr.md` "PR 제목과 이슈 연결", "PR", "체크리스트 완료와 머지·종료" |
| 리뷰 | `conventions/code-review.md` |
| 문서 작성(README, 주석, 이슈·PR 본문 포함) | `conventions/doc-writing.md` |
| AI 도구 사용 | `conventions/ai-usage.md` |

- 이 저장소의 Project 기본값: <이 저장소 Project 기본값>
<!-- playbook-block:end -->
`````

```
## 협업 규칙

이 저장소에만 있는 규칙이다. 공통 규칙은 위 "작업별로 먼저 읽을 playbook 문서"를 따른다.
- 커밋: <형식>, 훅 <있음/없음>
- 커밋 훅: 클론한 뒤 `git config core.hooksPath .githooks`를 한 번 실행해 켠다. AI 도구는 커밋하기 전에 `git config core.hooksPath`가 `.githooks`인지 확인하고, 아니면 이 명령을 실행한다. 훅은 건너뛰지 않는다.
- PR 저장소별 확인: <항목>
```
