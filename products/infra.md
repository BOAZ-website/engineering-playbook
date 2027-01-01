> 담당 역할: Product Engineer | PM
> 최종 검토일: 2027-01-01
> 적용 범위: product-infra 저장소
> 상태: 확정

# 인프라

저장소 README에 있는 내용(설치·명령, 폴더 구조)은 복사하지 않고 경로로 가리킵니다. 자원 ID·계정 ID·호스트명·명령 상세는 비공개 운영 문서를 참고합니다.

## 메타

| 항목 | 내용 |
|---|---|
| 담당 역할 | Product Engineer(영역 고정 없음, Terraform apply 권한 보유자 2명 이상), PM(다운타임·시즌 일정 승인) |
| 상태 | 개발 중. 기존 AWS 자원의 Terraform import·apply 완료(2026-12-28), 시즌 전환은 Terraform으로 옮기는 중 |
| 저장소 | https://github.com/BOAZ-website/product-infra |
| 사용자 | Product Engineer, PM |
| 의존하는 Product | 다른 Product에 의존하지 않습니다. 반대로 백엔드 서버, 웹사이트, 관리자 페이지가 이 인프라 위에서 동작합니다 |
| 제공하는 API·산출물 | Terraform 코드(네트워크, 서버, 데이터베이스, 스토리지, CDN, 배포, 권한, 파라미터 모듈), 시즌 전환 런북 |
| 사용하는 API·산출물 | AWS, GitHub Actions(읽기 전용 plan), product-infra `scripts/season/`의 시즌 전환 스크립트(Terraform 전환 전까지) |
| 관련 계약 문서 | 해당 없음. 릴리스·시즌 충돌은 `process/release.md` |

- 상태 상세(2026-12-28 기준): 9개 그룹의 import·apply를 마치고 전체 plan에서 변경이 없음을 확인했습니다(저장소 `docs/records/import-log.md`).
  - 완료: 네트워크·권한·파라미터·스토리지·배포·경보·서버·데이터베이스·CDN
  - 진행 중: 시즌 전환을 Terraform으로 옮기는 작업(저장소 `docs/wbs/40-sea.md`)
  - 시즌 전환은 아직 Terraform으로 하지 않고 `scripts/season/` 스크립트로 합니다.
  - 완료 판정(Phase 5)은 저장소 WBS의 OPS-07 기준을 따릅니다.

## Product 소개

인프라는 BOAZ 홈페이지가 도는 AWS 환경(서버, 데이터베이스, 정적 호스팅, CDN, 배포 파이프라인)을 콘솔·스크립트 대신 Terraform 코드로 관리하는 것을 목표로 하는 Product입니다. 아직 이전하는 중이며 진행 상황은 위 "메타"에 있습니다. 애플리케이션 저장소와 분리되어 인프라만 담당하며 세부 환경 구성은 아래 "환경 구성 개요"에 정리했습니다.

- 시즌 전환은 `season_capacity`, `api_origin` 두 Terraform 변수로 관리하는 방향입니다.
  - Terraform 이전 전까지는 product-infra 저장소의 `scripts/season/season-up.sh`, `season-down.sh`가 전환을 수행합니다(2026-12-23 backend `infra/scripts/`에서 이관, product-infra#266).
- 데이터베이스, 스토리지, CDN은 삭제·교체 시 데이터 손실 위험이 있어 보호 대상입니다(아래 "보호 리소스 규칙").
- 모집 시즌 시작과 종료가 가장 중요한 운영 시기입니다.
  - season-up은 서류 모집 시작 전에, season-down은 서류 모집 마감 뒤 24시간 안에 진행합니다.
  - 면접 기간에는 시즌 구성을 유지하지 않습니다.
  - 2026-12 시즌은 2026-11-27에 season-up, 2026-12-21에 season-down했습니다.

## 목적과 범위

| 항목 | 내용 |
|---|---|
| 목적 | 운영 AWS 인프라를 Terraform으로 코드 관리 |
| 저장소 | product-infra |
| 범위 In | 네트워크, 서버, 데이터베이스, 정적 호스팅, CDN, 배포, 권한 설정, 시즌 전환 |
| 범위 Out | 애플리케이션 코드(backend, frontend, frontend_admin) |
| 현황 | 기존 자원의 Terraform import·apply 완료(2026-12-28), 시즌 전환은 Terraform으로 옮기는 중(위 "메타" 절 참고) |

| 자료 | 위치 |
|---|---|
| 사전 준비, 명령, 폴더 구조 | product-infra 저장소 `README.md` |
| 문서 지도, 역할별 읽기 순서 | `docs/README.md` |
| Terraform 이전 WBS(정본) | `docs/wbs/` |
| 그룹 import 공통 절차 | `docs/guides/import-procedure.md` |
| 시즌 전환 런북 | `docs/guides/season-runbook.md` |
| 운영 절차(hotfix, drift 점검, state 잠금·복구) | `docs/guides/operations.md` |
| 작업 규칙 | `CLAUDE.md` |
| 조사·결정·import 기록 | 저장소 `docs/records/`. 식별자가 있어 이 문서에서는 요약하지 않습니다 |

- WBS 정본은 개발 기획 문서를 저장소에 둔다는 결정 0014를 따릅니다. 팀 Notion의 WBS·명세서 사본은 `[보관]` 처리하고 갱신하지 않습니다(결정 0021).
- 읽기 전용 조사는 이슈 댓글이 원천입니다(`process/dev-cycle.md` "읽기 전용 조사").
  - 재사용할 조사(결정·변경의 근거, 재발 대비)만 다음 문서 PR에서 `docs/records/`로 옮깁니다.
  - 옮긴 뒤에는 원본 댓글에 기록 파일 링크를 붙입니다.

## 환경 구성 개요

| 구성 | 역할 |
|---|---|
| 웹사이트·관리자 페이지 | 정적 호스팅 + CDN |
| 백엔드 서버 | 서버(EC2) + CodeDeploy 배포, systemd 서비스로 실행 |
| 평시 | 단일 API 서버 1대 + 데이터베이스 |
| 모집 시즌 | 로드밸런서 + API 서버 2대 + 데이터베이스 Multi-AZ |
| API 앞단 | CDN. 평시와 시즌에 요청 대상이 다릅니다 |

- 기존 구성과 이전 계획은 `docs/overview/`에 있습니다.
- 백엔드 dev 서버는 없습니다. 백엔드 검증은 로컬, Testcontainers, PR CI로 합니다.
- 일회용 dev 환경은 제안·결정 대기 상태이며 채택하면 `decisions/`에 올립니다.
- 여기서 dev는 서버 환경을 뜻합니다. 이 저장소에는 `dev` 브랜치가 없습니다.

## 변경 절차

| 순서 | 단계 | 의미 |
|---|---|---|
| 1 | 이슈 생성 | 변경 이유와 범위 기록. 티켓과 1:1 |
| 2 | 브랜치·PR | `main` 대상 PR. 제목 `[Type] 내용`, 커밋은 `(#이슈번호)` 필수 |
| 3 | CI 검사 | 민감 정보 검사, 포맷, 검증, 린트, 테스트. Terraform 보안 설정 검사(IaC Scan)도 실행하지만 머지를 막지 않습니다 |
| 4 | plan 검토 | PR 코멘트의 plan 요약을 확인합니다. 의도하지 않은 변경이 없어야 합니다 |
| 5 | plan 게이트 | 보호 자원의 삭제·교체 등 금지 변경을 plan에서 찾아 실패 처리합니다 |
| 6 | 리뷰 | 리뷰어 1명 이상에게 요청합니다(짧은 문서 PR은 예외, `conventions/code-review.md` "봇 승인 대상 PR"). import·보호 자원 변경은 리뷰 후 머지합니다 |
| 7 | 머지 | 필수 검사 `Apply Ready` 통과 필요 |
| 8 | apply | 머지하면 바로 `main`에서 적용합니다. apply 권한자(2명 이상, PM 포함 가능)가 한 번에 한 그룹씩 실행합니다. 실행과 확인은 다른 사람이 맡고 보호 자원 변경은 PM 사전 승인을 받습니다. 실행 후 plan 변경 0건을 확인합니다 |
| 9 | (QA 대상만) 완료 QA | 큰 작업의 완료 QA 대상(`process/dev-cycle.md` "큰 작업의 완료 QA")이면 마지막 그룹 apply 뒤 QA하고 결과를 상위 이슈 댓글에 남깁니다 |

- 완료 QA 기준(9단계): 확인은 읽기 위주로 진행하며 쓰기 확인이 필요하면 `process/incident.md` "계획된 운영 시험"을 따릅니다.
  - 완료 조건은 `process/dev-cycle.md`의 출시 조건과 같습니다(출시 차단 결함 0건, 모든 항목 실행).
  - 출시 차단 결함이 있거나 필수 항목이 실패·미검증·결과 없음이면 상위 이슈를 닫지 않고 다음 작업으로 넘어가지 않습니다. 수정 PR로 고친 뒤 다시 QA합니다.
- 이 저장소는 `main` 하나만 씁니다. `dev` 브랜치와 릴리스 PR(`dev` → `main`)은 없습니다(결정 0049).
- 머지한 변경을 적용하지 못하면 되돌리는 PR을 올립니다. 동결 기간은 아래 "동결"을 따릅니다.
- apply workflow는 `production` environment의 승인자가 approve해야 운영에 적용합니다. 승인자는 `process/release.md` "운영 배포 승인"의 기수별 승인자입니다(26&27기 `2nd-PMO`).
  - `iam`·`database`·`obs`·`bootstrap`은 관리자가 직접 적용합니다. 그 밖의 예외는 product-infra `docs/wbs/11-sta.md` STA-11을 따릅니다.
  - workflow를 켜기 전(product-infra#373)에는 apply 권한자가 `scripts/apply-group.sh`로 적용합니다.
- 읽기 전용 권한자는 plan과 PR까지 수행하고 머지·apply는 apply 권한자에게 요청합니다.
- 관리자도 코드·Terraform·스크립트 변경은 PR로 머지합니다.
- 문서도 PR로만 머지합니다. 직접 push는 2026-11-29에 폐지했습니다(아래 "룰셋과 머지 게이트", product-infra `docs/guides/operations.md` 1절).
  - 일반 경로는 룰셋이 승인 1명을 강제합니다.
  - 짧은 문서 PR은 봇 승인으로 머지할 수 있으며(`conventions/code-review.md` "봇 승인 대상 PR") `master` 우회는 2026-12-26 결정으로 폐지했습니다(결정 0036).

## 룰셋과 머지 게이트

PM 결정(2026-11-29, 이슈 #82, 룰셋 분리 개정 #86)에 따라 룰셋을 둘로 나눴습니다. 공통 표준은 `conventions/repos.md` "룰셋 표준"에 있으며 여기서는 이 저장소의 예외만 적습니다.

| 룰셋 | 대상 | 내용 | 우회 |
|---|---|---|---|
| `main 리뷰` | main | 공통 표준과 같음(PR 필수, 승인 1명, 새 커밋 시 승인 무효화, 대화 해결, merge commit만, 강제 push·삭제 금지). code owner 리뷰 필수. 필수 검사 `repo-rule-keeper` | 없음 |
| `main plan 게이트` | main | 필수 검사 `Apply Ready`(plan + `plan_gate.py`, 출처 GitHub Actions), strict 켬(최신 `main` 기준), code owner 리뷰 필수(승인 수 0, code owner만), 강제 push·삭제 금지 | 없음(`master`·Owner 포함) |
| code owner 범위 | 문서와 `*.tf`를 뺀 파일 | CODEOWNERS의 `*`는 현 기수 엔지니어 팀. `*.tf`·`/docs/`·`*.md`·`.terraform.lock.hcl`은 code owner 없음. `/bootstrap/`(`.terraform.lock.hcl` 제외), `versions.tf`, `/.github/`(md 포함)는 다시 보호 | - |

- code owner 범위
  - `*.tf`는 봇이 승인한 장애 hotfix가 머지되도록 뺐습니다. GitHub는 hotfix에서만 code owner를 뺄 수 없어 모든 PR에 적용됩니다.
  - `bootstrap/`(CI·apply 역할과 state)과 `versions.tf`(provider 버전)는 계속 엔지니어 팀 승인이 필요합니다.
  - `*`의 현 기수 엔지니어 팀: 26&27기 `2nd-infra`, 27&28기 `3rd-engineer`, 28&29기 `4th-engineer`
  - 다른 저장소는 `master`가 code owner이지만 product-infra는 현 기수 엔지니어 팀이 맡습니다.
  - `.terraform.lock.hcl`은 `bootstrap/` 안의 파일도 code owner에서 뺍니다(2026-12-22 PM 결정, product-infra#260, `conventions/repos.md` "보안 설정").
    - lock 파일만 바뀐 Dependabot minor·patch PR(provider 묶음 PR)은 엔지니어 팀 승인 없이 봇 승인과 `Apply Ready`로 머지합니다.
    - `bootstrap/.terraform.lock.hcl`이 바뀌면 처리 담당이 로컬 bootstrap plan 결과를 PR 댓글에 남긴 뒤 머지합니다.
    - code owner가 있는 파일이 함께 바뀌거나 major 업데이트면 엔지니어 팀이 승인합니다.

### code owner 리뷰와 비상 절차

- code owner 리뷰
  - 모든 팀원은 승인 1명과 `Apply Ready` 통과가 필요합니다.
  - code owner가 있는 파일(`scripts/`, `tests/`, 검사 설정, `bootstrap/`, `versions.tf`, `*.tfvars`, `.github/` 등)을 고친 PR은 `master`도 우회하지 않고 엔지니어 팀 다른 구성원 승인 1명이 필요합니다. 작성자 본인 승인은 인정되지 않습니다.
  - `pull_request` 검사는 PR의 `ci.yml`·scripts로 실행되어 게이트를 약하게 고친 PR이 스스로 통과할 수 있습니다.
  - `Apply Ready`를 무력화할 수 있는 변경 대상(2026-11-29, product-infra #144)
    - Terraform 코드(`data "external"`은 plan 때 임의 프로그램을 실행할 수 있습니다). `.tf`는 code owner가 없으므로 리뷰어가 확인합니다.
    - `scripts/` 새 파일과 `tests/`·`pyproject.toml`·`pytest.ini`·`.gitleaks.toml`·`.tflint.hcl`·lock 파일 변경
  - 머지 뒤 감사 로그 확인은 유지합니다.
  - 시즌 뒤 후속 과제는 게이트를 기준 브랜치 코드로 실행하는 신뢰된 실행 경로로 옮겨 기술적으로 강제하는 일입니다. 아직 하지 않았으며 완료돼도 code owner 범위는 더 좁히지 않습니다. Terraform 코드는 plan과 apply 때 직접 실행되므로 리뷰가 계속 필요합니다.
- 동작: `master`를 포함한 모든 팀원은 승인 1명과 `Apply Ready`가 필요합니다. 장애 hotfix는 봇 승인으로 대신할 수 있습니다. CI 장애로 `Apply Ready`가 돌지 못하면 누구도 머지할 수 없습니다.
- 비상 시(`conventions/repos.md` "룰셋 표준") Owner는 리뷰 룰셋만 잠시 고치고 plan 게이트 룰셋은 고치지 않습니다.
  - 그래서 code owner가 있는 파일을 고친 PR은 비상 때도 엔지니어 팀 승인이 필요합니다. 승인할 사람이 없으면 아래 "인프라 hotfix 경로"처럼 콘솔·런북으로 먼저 복구하고 사후 PR을 올립니다.

### 인프라 hotfix 경로

| 순서 | 작업 |
|---|---|
| 1 | `hotfix/*` 브랜치에서 `main` 대상 PR을 올립니다. `Apply Ready`를 통과해야 합니다 |
| 2 | `main` 머지 후 바로 `main`에서 적용합니다(apply workflow 또는 `scripts/apply-group.sh`). apply 직전 재plan·게이트를 거쳐 저장된 plan을 적용합니다 |
| 3 | 지정된 리뷰어가 복구 뒤 24시간 안에 사후 리뷰합니다(`conventions/code-review.md` "장애 hotfix PR") |

- 승인
  - 봇 승인만으로 머지할 수 있는 파일은 `.tf`(`bootstrap/`·`versions.tf` 제외)와 `.md`입니다.
  - `bootstrap/`, `versions.tf`, `*.tfvars`, `scripts/`, `tests/`, 검사 설정, `.github/`를 고쳤으면 엔지니어 팀이 승인합니다.
- `main` → `dev` 역머지는 없습니다.
- CI 장애 시 우회하지 않습니다.
  - 기존 PR의 `pull_request` 실행을 전체 재실행(Re-run all jobs)하거나 CI 복구 뒤 PR 이벤트를 다시 일으킵니다.
  - `workflow_dispatch`로는 필수 검사가 복구되지 않습니다.
  - 복구 완료 기준은 대상 PR의 필수 검사 통과입니다.
- 급한 복구는 콘솔·런북으로 먼저 조치하고 사후 PR을 올립니다.
  - 기한과 CI 장애 때의 예외는 product-infra `docs/guides/operations.md` 2절 CI 장애 행이 기준입니다.
  - 예외 기준: 동결 기간을 포함하며 기한은 CI 복구 뒤 24시간입니다. 사후 PR을 머지하기 전에는 이슈를 닫지 않습니다.
- 동결 기간 hotfix, drift 점검, state 잠금 해제·복구 상세는 product-infra `docs/guides/operations.md`가 기준입니다. drift 점검 주기는 `docs/guides/operations.md` 4절에 있습니다.

### 문서 반영 시점

- 작업에 딸린 문서는 그 작업의 마지막 PR에 함께 넣습니다.
- 운영 문서(season-runbook, operations, 장애 회고)는 코드 머지 직후, 늦어도 시즌 전환 전에 반영합니다. 급하면 문서만 담은 PR을 올립니다.
- apply 결과 기록(import-log, inventory)처럼 기록만 바꾸는 PR은 따로 올리지 않고 다음 문서 PR에 함께 올립니다. 코드 없는 문서는 모아서 한 PR로 올립니다.
- 문서도 PR로만 머지하며 직접 push는 하지 않습니다. 문서 PR의 plan 면제는 보류 상태입니다(2026-11-29). 상세는 product-infra README "문서 반영 시점"을 참고합니다.

## 시즌 전환

| 항목 | 내용 |
|---|---|
| 시점 | 서류 모집 시작 전 season-up, 서류 모집 마감 뒤 24시간 안 season-down |
| 담당 | 인프라를 맡은 Product Engineer가 실행하고 PM이 감시와 원상 복구를 판단합니다. Terraform 이전 뒤에는 apply 권한자(PM 포함)가 실행하며 실행과 확인은 다른 사람이 합니다 |
| 승인 수준 | PM이 일정과 다운타임을 승인합니다 |
| Terraform 이전 조건 | 비시즌 리허설 2회 성공이 조건입니다. 그 전까지는 product-infra `scripts/season/` 스크립트가 기준이며 실행 전에 product-infra 최신 `main`을 받고 `scripts/season/README.md`를 확인합니다 |
| 릴리스와의 관계 | 전환 작업이 릴리스보다 우선합니다. 상세는 `process/release.md`에 있습니다 |
| 기록 | 전환 당일 이슈에 결과 댓글을 남깁니다 |
| 시즌 준비 점검 | 인프라 항목(INF, TF)의 통과 기준과 단계는 `process/recruiting-season.md`에 있습니다. 증빙은 저장소 `docs/records/`의 시즌 준비 기록에 둡니다 |

- 전환 중 장애는 `process/incident.md`를 따릅니다.
- 절차 상세는 저장소 `docs/guides/season-runbook.md`에 있습니다.

## 동결

- 동결은 인프라(Terraform) apply 금지를 뜻합니다. 이 문서가 정의의 기준이고 다른 문서는 여기를 가리킵니다.
- `main` 머지는 운영 적용으로 이어지므로 동결 기간에는 머지도 하지 않습니다. 승인받은 긴급 수정, 계획된 season-down, 운영에 영향이 없는 문서 변경은 예외입니다.
- 앱(backend, frontend, frontend_admin) 개발과 배포는 동결과 별개이며 `process/release.md`의 배포 금지 기간 규칙을 따릅니다.
- 기간과 그룹별 apply 마감일은 시즌 이슈에 적습니다(2026-12 시즌 동결 시작 2026-12-07).
  - 동결은 운영진의 서류 평가 종료 이후에 풉니다. 그룹별 실제 착수일은 product-infra `docs/records/decisions.md`를 따릅니다(28기: 2026-12-28부터, `process/release.md` "모집 시즌 전환과 겹칠 때").
  - season-down apply는 계획된 시즌 전환이라 예외이며 동결 중 예외 처리는 product-infra `docs/guides/operations.md`가 기준입니다.

## 보호 리소스 규칙

| 대상 | 규칙 |
|---|---|
| 데이터베이스, 스토리지, CDN | `prevent_destroy`로 보호합니다 |
| plan의 delete·replace | 승인 없이 apply하지 않습니다 |
| 확인되지 않은 식별자·설정 | 추정값으로 import·apply하지 않습니다 |
| 시크릿 | 코드·변수 파일·plan·로그에 두지 않고 조회하지 않습니다 |
| 앱 시크릿 값·타입 변경 | 2인 확인을 거치며 값은 출력하지 않습니다(타입·버전만 확인). 변경 직후 재시작과 동작을 확인하고 변경 이력에 기록합니다. 동결 기간에는 하지 않으며(시크릿 유출 대응 교체는 예외) 명령과 경로는 비공개 위치에 둡니다 |
| 서비스 중단이 있는 작업 | 다운타임 승인과 일정 확정은 PM이 맡습니다 |
| 서버·공인 IP·로드밸런서·CDN 배포 제거(고정 IP가 없는 서버의 중지 포함) | 어느 저장소의 작업에서 정리하든 그 자원을 가리키는 DNS 레코드와 CDN 원본을 먼저 정리합니다. 절차는 product-infra `docs/guides/operations.md` 11절이 기준입니다 |

- 앱 시크릿 값·타입 변경 가운데 시크릿 유출 대응 교체는 `process/incident.md` "시크릿 유출" 절차를 따릅니다(시크릿 권한 보유자 대응, PM 보고).

## 경보와 대응 요약

- 경보는 팀 메신저와 그룹 메일로 수신합니다.
- 수신 그룹 소유자는 2명 이상으로 둡니다(`org/access.md`).
- 대응 절차는 `process/incident.md`를 따르고 명령·위치는 비공개 운영 문서를 참고합니다.

## 공개 저장소 보안 규칙 요약

| 구분 | 규칙 |
|---|---|
| 절대 금지 | 공인 IP, 허용 IP, 시크릿 값, 키, 개인 계정명 |
| 비공개 기록에만 | 계정 ID, ARN, 자원 ID |
| 허용 | 자원 이름, 사설 대역, 리전 |
| 자동 검사 | push protection, secret scanning, CI 검사, 커밋 전 훅 |

- 검사 우회(`--no-verify`, bypass)는 금지입니다.
- 실수로 올렸으면 즉시 PM과 인프라 담당에게 알립니다. git 이력 정리가 필요합니다.
- 전체 규칙은 `conventions/doc-writing.md`와 저장소 `README.md`에 있습니다.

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
| 비공개 기록 보관 위치 | PM | 인프라 문서 확정 전 |
