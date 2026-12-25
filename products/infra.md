> 담당 역할: Product Engineer | PM
> 최종 검토일: 2026-12-26
> 적용 범위: product-infra 저장소
> 상태: 확정

# 인프라

저장소 README에 있는 내용(설치·명령, 폴더 구조)은 복사하지 않고 경로로 가리킴. 자원 ID·계정 ID·호스트명·명령 상세는 비공개 운영 문서 참조

## 메타

| 항목 | 내용 |
|---|---|
| 담당 역할 | Product Engineer(영역 고정 없음, Terraform apply 권한 보유자 2명 이상), PM(다운타임·시즌 일정 승인) |
| 상태 | 개발 중. 기존 AWS 자원을 Terraform으로 가져오는(import) 작업 진행 중 |
| 저장소 | https://github.com/BOAZ-website/product-infra |
| 사용자 | Product Engineer, PM |
| 의존하는 Product | 다른 Product에 의존하지 않음. 반대로 백엔드 서버, 웹사이트, 관리자 페이지가 이 인프라 위에서 동작함 |
| 제공하는 API·산출물 | Terraform 코드(네트워크, 서버, 데이터베이스, 스토리지, CDN, 배포, 권한, 파라미터 모듈), 시즌 전환 런북 |
| 사용하는 API·산출물 | AWS, GitHub Actions(읽기 전용 plan), 백엔드 저장소의 시즌 전환 스크립트(이전 전까지) |
| 관련 계약 문서 | 해당 없음. 릴리스·시즌 충돌은 `process/release.md` |

- 상태 상세(2026-11-25 기준): 9개 그룹 중 5개 완료, 1개 작업 중, 3개는 2026-12-29부터 착수(최종 발표 다음 날, 저장소 `docs/wbs/01-schedule.md` "Phase 2 2차")
  - 완료: 네트워크·권한·파라미터·스토리지·배포
  - 작업 중: 경보
  - 착수 예정: 서버·데이터베이스·CDN
  - 운영에 반영되지 않음
  - 완료 판정(Phase 5)은 저장소 WBS의 OPS-07 기준

## Product 소개

인프라는 BOAZ 홈페이지가 도는 AWS 환경(서버, 데이터베이스, 정적 호스팅, CDN, 배포 파이프라인)을 콘솔·스크립트 대신 Terraform 코드로 관리하려는 Product. 애플리케이션 저장소와 분리되어 인프라만 담당함

| 대상 | 구성 |
|---|---|
| 웹사이트·관리자 페이지 | 정적 호스팅 + CDN |
| 백엔드 서버 | 서버(EC2) + CodeDeploy 배포, systemd 서비스로 실행 |
| 평시 | 서버 1대 + 데이터베이스 |
| 모집 시즌 | 로드밸런서 + 서버 2대 + 데이터베이스 Multi-AZ. API 앞단 CDN의 요청 대상도 바뀜 |

- 시즌 전환은 `season_capacity`, `api_origin` 두 Terraform 변수로 관리하는 방향. Terraform 이전 전까지 전환은 product-infra 저장소의 `scripts/season/season-up.sh`, `season-down.sh`가 수행함(2026-12-23 backend `infra/scripts/`에서 이관, product-infra#266)
- 데이터베이스, 스토리지, CDN은 삭제·교체 시 데이터 손실 위험이 있어 보호 대상(아래 "보호 리소스 규칙")
- 모집 시즌 시작과 종료가 가장 중요한 운영 시기
  - season-up은 서류 모집 시작 전, season-down은 서류 모집 마감 뒤 24시간 안에 함
  - 면접 기간에는 시즌 구성을 유지하지 않음
  - 2026-12 시즌은 2026-11-27 season-up

## 목적과 범위

| 항목 | 내용 |
|---|---|
| 목적 | 운영 AWS 인프라를 Terraform으로 코드 관리 |
| 저장소 | product-infra |
| 범위 In | 네트워크, 서버, 데이터베이스, 정적 호스팅, CDN, 배포, 권한 설정, 시즌 전환 |
| 범위 Out | 애플리케이션 코드(backend, frontend, frontend_admin) |
| 현황 | 기존 자원을 Terraform으로 가져오는(import) 작업 진행 중 |

- 현황 상세(2026-11-25 기준): 9개 그룹 중 5개 완료, 1개 작업 중, 3개는 2026-12-29부터 착수(최종 발표 다음 날, 저장소 `docs/wbs/01-schedule.md` "Phase 2 2차")
  - 완료: 네트워크·권한·파라미터·스토리지·배포
  - 작업 중: 경보
  - 착수 예정: 서버·데이터베이스·CDN
  - 운영에 반영되지 않음
  - 완료 판정(Phase 5)은 저장소 WBS의 OPS-07 기준

| 자료 | 위치 |
|---|---|
| 사전 준비, 명령, 폴더 구조 | product-infra 저장소 `README.md` |
| 문서 지도, 역할별 읽기 순서 | `docs/README.md` |
| Terraform 이전 WBS(정본) | `docs/wbs/` |
| 그룹 import 공통 절차 | `docs/guides/import-procedure.md` |
| 시즌 전환 런북 | `docs/guides/season-runbook.md` |
| 운영 절차(hotfix, drift 점검, state 잠금·복구) | `docs/guides/operations.md` |
| 작업 규칙 | `CLAUDE.md` |
| 조사·결정·import 기록 | 저장소 `docs/records/`. 식별자가 있어 이 문서에서 요약하지 않음 |

- WBS 정본: 개발 기획 문서는 저장소가 정본이라는 결정 0014에 따름. 팀 Notion의 WBS·명세서 사본은 `[보관]` 처리하고 갱신하지 않음(결정 0021)
- 읽기 전용 조사는 이슈 댓글이 원천임(`process/dev-cycle.md` "읽기 전용 조사")
  - 재사용할 조사(결정·변경의 근거, 재발 대비)만 다음 문서 PR에서 `docs/records/`로 옮김
  - 옮긴 뒤 원본 댓글에 기록 파일 링크를 붙임

## 환경 구성 개요

| 구성 | 역할 |
|---|---|
| 평시 | 단일 API 서버 + 데이터베이스 |
| 모집 시즌 | 로드밸런서 + API 서버 2대 + 데이터베이스 Multi-AZ |
| 웹사이트·관리자 페이지 | 정적 호스팅 + CDN |
| API 앞단 | CDN. 평시와 시즌에 요청 대상이 다름 |

- 시즌 전환은 Terraform 변수 2개로 관리 방향. Terraform 이전 전까지 product-infra 저장소의 `scripts/season/` 스크립트로 수행
- 기존 구성과 이전 계획: `docs/overview/`
- 백엔드 dev 서버는 없음. 백엔드 검증은 로컬, Testcontainers, PR CI로 함
- 일회용 dev 환경은 제안·결정 대기 상태이며 채택하면 `decisions/`에 올림
- "dev"는 브랜치 이름과 서버 환경 두 뜻으로 쓰임. 이 문서의 `dev`는 브랜치

## 변경 절차

| 순서 | 단계 | 의미 |
|---|---|---|
| 1 | 이슈 생성 | 변경 이유와 범위 기록. 티켓과 1:1 |
| 2 | 브랜치·PR | `dev` 대상 PR. 제목 `[Type] 내용`, 커밋은 `(#이슈번호)` 필수 |
| 3 | CI 검사 | 민감 정보 검사, 포맷, 검증, 린트, 테스트 |
| 4 | plan 검토 | PR 코멘트의 plan 요약 확인. 의도하지 않은 변경이 없어야 함 |
| 5 | plan 게이트 | 보호 자원의 삭제·교체 등 금지 변경을 plan에서 찾아 실패 처리 |
| 6 | 리뷰 | 리뷰어 1명 이상에게 요청(짧은 문서 PR은 예외, `conventions/code-review.md` "봇 승인 대상 PR"). import·보호 자원 변경은 리뷰 후 머지 |
| 7 | 머지 | 필수 검사 `Apply Ready` 통과 필요 |
| 8 | apply | apply 권한자(2명 이상, PM 포함 가능)가 실행. 실행과 확인은 다른 사람. 보호 자원 변경은 PM 사전 승인. 한 번에 한 그룹. 실행 후 plan 변경 0건 확인 |
| 9 | (QA 대상만) 완료 QA | 큰 작업의 완료 QA 대상(`process/dev-cycle.md` "큰 작업의 완료 QA")이면 그 작업의 마지막 그룹 apply 뒤 QA하고 결과를 상위 이슈 댓글에 남김. 확인은 읽기 위주로 하고, 쓰기 확인이 필요하면 `process/incident.md` "계획된 운영 시험"을 따름. 완료 조건은 `process/dev-cycle.md`의 출시 조건과 같음(출시 차단 결함 0건, 모든 항목 실행). 출시 차단 결함이 있거나 필수 항목이 실패·미검증·결과 없음이면 상위 이슈를 닫지 않고 다음 작업으로 넘어가지 않음. 수정 PR로 고친 뒤 다시 QA |

- 읽기 전용 권한자는 plan과 PR까지 수행. 머지·apply는 apply 권한자에게 요청
- 관리자도 코드·Terraform·스크립트 변경은 PR로 머지
- 문서도 PR로만 머지함. 직접 push는 2026-11-29에 폐지함
  - 일반 경로는 룰셋이 승인 1명을 강제함
  - 짧은 문서 PR은 봇 승인으로 머지할 수 있음(`conventions/code-review.md` "봇 승인 대상 PR"). `master` 우회는 2026-12-26 결정으로 폐지함(결정 0036)
  - 근거: 아래 "룰셋과 머지 게이트", product-infra `docs/guides/operations.md` 1절

## 룰셋과 머지 게이트

PM 결정(2026-11-29, 이슈 #82, 룰셋 분리 개정 #86). 공통 표준은 `conventions/repos.md` "룰셋 표준". 이 저장소의 예외만 적음. 룰셋을 둘로 나눔

| 룰셋 | 대상 | 내용 | 우회 |
|---|---|---|---|
| 리뷰 | dev·main | 공통 표준과 같음(PR 필수, 승인 1명, 새 커밋 시 승인 무효화, code owner 리뷰, 대화 해결, merge commit만, 강제 push·삭제 금지). 필수 검사 `repo-rule-keeper`(`main`은 `repo-rule-keeper (main)`) | 없음 |
| plan 게이트 | dev·main | 필수 검사 `Apply Ready`(plan + `plan_gate.py`, 출처 GitHub Actions), 강제 push·삭제 금지. strict는 `dev` 켬, `main` 끔(apply 직전 재plan과 게이트가 대신함) | 없음(`master`·Owner 포함) |
| code owner 범위 | 문서를 뺀 모든 파일 | CODEOWNERS의 `*`는 현 기수 엔지니어 팀, `/docs/`·`*.md`·`.terraform.lock.hcl`은 code owner 없음, `/.github/`는 md 포함 다시 보호 | - |
| code owner 리뷰 | `dev`의 두 룰셋 | code owner 리뷰 필수(plan 게이트 룰셋은 승인 수 0, code owner만). `main`은 장애 hotfix를 봇이 승인할 수 있게 강제하지 않음(결정 0036). 인프라 코드·설정 PR(문서를 뺀 모든 파일)은 `master`도 우회하지 않고 엔지니어 팀 다른 구성원 승인 1명이 필요하고, 작성자 본인 승인은 인정되지 않음 | 없음 |

- code owner 범위
  - `*`의 현 기수 엔지니어 팀: 26&27기 `2nd-infra`, 27&28기 `3rd-engineer`, 28&29기 `4th-engineer`
  - 예외: 다른 저장소는 `master`가 code owner지만 product-infra는 현 기수 엔지니어 팀이 code owner임
  - 예외: `.terraform.lock.hcl`은 code owner를 뺌. lock 파일만 바뀐 Dependabot minor·patch PR(provider 묶음 PR)은 엔지니어 팀 승인 없이 봇 승인과 `Apply Ready`로 머지함. `bootstrap/.terraform.lock.hcl`이 바뀌면 처리 담당이 로컬 bootstrap plan 결과를 PR 댓글에 남긴 뒤 머지함. 다른 파일이 함께 바뀌거나 major면 엔지니어 팀이 승인함(2026-12-22 PM 결정, product-infra#260, `conventions/repos.md` "보안 설정")
- code owner 리뷰
  - 모든 팀원은 승인 1명 + `Apply Ready`
  - 이유: `pull_request` 검사는 PR의 `ci.yml`·scripts로 실행되어 게이트를 약하게 고친 PR이 스스로 통과할 수 있음
  - `Apply Ready`를 무력화할 수 있는 변경(2026-11-29, product-infra #144): Terraform 코드(`data "external"`은 plan 때 임의 프로그램을 실행할 수 있음), `scripts/` 새 파일, `tests/`·`pyproject.toml`·`pytest.ini`·`.gitleaks.toml`·`.tflint.hcl`·lock 파일 변경
  - 머지 뒤 감사 로그 확인은 유지함
  - 시즌 뒤 후속 과제: 게이트를 기준 브랜치 코드로 실행하는 신뢰된 실행 경로로 검사를 옮겨 기술적으로 강제하는 일. 아직 하지 않았으며, 완료돼도 Terraform 코드는 plan과 apply 때 직접 실행되므로 code owner 범위는 유지함
- 동작: `master`를 포함한 모든 팀원은 승인 1명 + `Apply Ready`. `main` 대상 장애 hotfix는 봇 승인으로 대신할 수 있음. CI 장애로 `Apply Ready`가 돌지 못하면 누구도 머지할 수 없음
- 비상(`conventions/repos.md` "룰셋 표준"): Owner는 리뷰 룰셋만 잠시 고치고 plan 게이트 룰셋은 고치지 않음

### 인프라 hotfix 경로

| 순서 | 작업 |
|---|---|
| 1 | `hotfix/*` 브랜치에서 `main` 대상 PR. `Apply Ready` 통과 필요. `.tf`·`.tfvars`·`.md`만 고쳤으면 봇이 승인함(`conventions/code-review.md` "장애 hotfix PR") |
| 2 | `main` 머지 후 `main`을 `dev`로 역머지. 엔지니어 팀 code owner 승인 필요. apply 전에 사람이 코드를 확인하는 단계임 |
| 3 | `dev`에서 apply(`scripts/apply-group.sh`). apply 직전 재plan·게이트를 거쳐 저장된 plan을 적용 |

- CI 장애 시 우회하지 않음
  - 기존 PR의 `pull_request` 실행을 전체 재실행(Re-run all jobs)하거나 CI 복구 뒤 PR 이벤트를 다시 일으킴
  - `workflow_dispatch`로는 필수 검사가 복구되지 않음
  - 복구 완료 기준은 대상 PR의 필수 검사 통과
- 급한 복구는 콘솔·런북으로 먼저 조치하고 사후 PR을 올림
  - 기한과 CI 장애 때의 예외는 product-infra `docs/guides/operations.md` 2절 CI 장애 행이 기준임
  - 예외 내용:
    - 동결 기간 포함
    - CI 복구 뒤 24시간
    - 사후 PR 머지 전 이슈 닫지 않음
- 동결 기간 hotfix, drift 점검, state 잠금 해제·복구 상세는 product-infra `docs/guides/operations.md`가 기준. drift 점검 주기는 `docs/guides/operations.md` 4절

### 문서 반영 시점

- 작업에 딸린 문서는 그 작업의 마지막 PR에 함께 넣음
- 운영 문서(season-runbook, operations, 장애 회고)는 코드 머지 직후, 늦어도 시즌 전환 전. 급하면 문서만 담은 PR
- apply 결과 기록(import-log, inventory)처럼 기록만 바꾸는 PR은 따로 올리지 않고 다음 문서 PR에 함께 올림. 코드 없는 문서는 모아서 한 PR
- 문서도 PR로만 머지함(직접 push 없음). 문서 PR의 plan 면제는 보류(2026-11-29). 상세: product-infra README "문서 반영 시점"

## 시즌 전환

| 항목 | 내용 |
|---|---|
| 시점 | 서류 모집 시작 전 season-up, 서류 모집 마감 뒤 24시간 안 season-down |
| 담당 | 인프라를 맡은 Product Engineer가 실행하고 PM이 감시와 원상 복구 판단. Terraform으로 이전한 뒤에는 apply 권한자(PM 포함)가 실행하고 실행과 확인은 다른 사람이 함 |
| 승인 수준 | PM이 일정과 다운타임 승인 |
| Terraform 이전 조건 | 비시즌 리허설 2회 성공. 그 전까지는 product-infra `scripts/season/` 스크립트가 기준이며, 실행 전에 product-infra 최신 `dev`를 받고 `scripts/season/README.md`를 확인함 |
| 릴리스와의 관계 | 전환 작업이 릴리스보다 우선. 상세는 `process/release.md` |
| 기록 | 전환 당일 이슈에 결과 댓글 |
| 시즌 준비 점검 | 인프라 항목(INF, TF)의 통과 기준과 단계는 `process/recruiting-season.md`. 증빙은 저장소 `docs/records/`의 시즌 준비 기록 |

- 전환 중 장애: `process/incident.md`
- 절차 상세: 저장소 `docs/guides/season-runbook.md`

## 동결

- 동결 = 인프라(Terraform) apply 금지. 이 문서가 정의의 기준이고 다른 문서는 여기를 가리킴
- 앱(backend, frontend, frontend_admin) 개발과 배포는 동결과 별개이며 `process/release.md`의 배포 금지 기간 규칙을 따름
- 기간과 그룹별 apply 마감일은 시즌 이슈에 적음(2026-12 시즌 동결 시작 2026-12-07). 동결은 운영진의 서류 평가 종료 이후에 풀며, 그룹별 실제 착수일은 product-infra `docs/records/decisions.md`를 따름(28기: 2026-12-29부터)(`process/release.md` "모집 시즌 전환과 겹칠 때"), season-down apply는 계획된 시즌 전환이라 예외임. 동결 중 예외 처리는 product-infra `docs/guides/operations.md`가 기준

## 보호 리소스 규칙

| 대상 | 규칙 |
|---|---|
| 데이터베이스, 스토리지, CDN | `prevent_destroy`로 보호 |
| plan의 delete·replace | 승인 없이 apply 금지 |
| 확인되지 않은 식별자·설정 | 추정값으로 import·apply 금지 |
| 시크릿 | 코드·변수 파일·plan·로그에 두지 않음. 조회하지 않음 |
| 앱 시크릿 값·타입 변경 | 2인 확인. 값 비출력(타입·버전만 확인). 변경 직후 재시작과 동작 확인. 동결 기간에는 하지 않음(시크릿 유출 대응의 교체는 예외). 변경 이력에 기록. 명령과 경로는 비공개 위치에 둠 |
| 서비스 중단이 있는 작업 | 다운타임 승인과 일정 확정은 PM |

- 앱 시크릿 값·타입 변경: 시크릿 유출 대응의 교체는 `process/incident.md` "시크릿 유출" 절차를 따름(시크릿 권한 보유자 대응, PM 보고)

## 경보와 대응 요약

- 경보는 팀 메신저와 그룹 메일로 수신
- 수신 그룹 소유자 2명 이상: `org/access.md`
- 대응 절차: `process/incident.md`. 명령·위치는 비공개 운영 문서 참조

## 공개 저장소 보안 규칙 요약

| 구분 | 규칙 |
|---|---|
| 절대 금지 | 공인 IP, 허용 IP, 시크릿 값, 키, 개인 계정명 |
| 비공개 기록에만 | 계정 ID, ARN, 자원 ID |
| 허용 | 자원 이름, 사설 대역, 리전 |
| 자동 검사 | push protection, secret scanning, CI 검사, 커밋 전 훅 |

- 검사 우회(`--no-verify`, bypass) 금지
- 실수로 올렸으면 즉시 PM과 인프라 담당에게 알림. git 이력 정리 필요
- 전체 규칙: `conventions/doc-writing.md`, 저장소 `README.md`

## 관련 문서

| 문서 | 경로 |
|---|---|
| 장애 대응 | `process/incident.md` |
| 릴리스·시즌 충돌 | `process/release.md` |
| 모집 시즌 체크리스트 | `process/recruiting-season.md` |
| 접근 권한 | `org/access.md` |
| 인수인계 | `org/handover.md` |

## 미결

| 질문 | 결정 필요 주체 | 필요 시점 |
|---|---|---|
| import 진행 단계(2026-11-25 기준) | Product Engineer(조사) | 문서 검토 시 |
| 비공개 기록 보관 위치 | PM | 인프라 문서 확정 전 |
