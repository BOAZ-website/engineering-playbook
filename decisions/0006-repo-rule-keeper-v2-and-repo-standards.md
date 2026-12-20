> 담당 역할: PM
> 최종 검토일: 2026-12-20
> 적용 범위: BOAZ-website 조직의 모든 저장소
> 상태: 확정

# 0006 repo-rule-keeper v2 구조와 저장소 공통 표준

## 상태

| 항목 | 값 |
|---|---|
| 상태 | 채택 |
| 결정일 | 2026-11-29 |
| 결정자(역할) | PM |
| 의견을 준 역할 | Product Engineer |

## 배경

- repo-rule-keeper를 단일 호출 방식(`v1`)으로 쓰면 PR 검사에서 어느 규칙을 어겼는지 잡 단위로 보이지 않고, 같은 커밋으로 `main`·`dev` PR을 함께 열면 커밋 상태가 서로 덮어쓰임
- 머지 방식, 룰셋, 저장소 CI 필수 검사, 비밀값, AI 도구 사용 규칙이 저장소마다 달라 기준이 문서에 없었음(`conventions/code-review.md` 미결 행)

## 선택지

| 선택지 | 내용 | 장점 | 단점 | 채택 | 탈락 사유 |
|---|---|---|---|---|---|
| A | 원본을 PR용·이슈용 2개로 나누고 잡을 규칙별로 분리해 `v2` 태그로 호출. 커밋 상태 이름은 대상 브랜치별 | 어느 규칙을 어겼는지 잡 이름으로 보이고, main·dev PR 결과가 섞이지 않음 | `v1`과 인터페이스가 달라 호출 파일을 다시 만들어야 함 | 예 | 해당 없음 |
| B | `v1` 단일 호출 유지 | 변경 없음 | 위 두 문제가 남음 | 아니오 | 규칙 위반 위치가 안 보이고 상태가 섞임 |

- 이전에 시도한 것: `v1` 단일 호출(`decisions/0004-issue-pr-check-automation.md`)

## 결정

### 1. repo-rule-keeper v2 구조

- 원본은 PR용 `.github/workflows/repo-rule-keeper.yml`과 이슈·댓글용 `.github/workflows/repo-rule-keeper-issue.yml` 2개
- PR 검사는 잡을 규칙별로 분리함. 최종 판정이 커밋 상태를 기록함
  - 잡: PR 정리, 제목, 대상 브랜치, 이슈 연결, 담당자·리뷰어, 체크리스트 사유, 최종 판정
  - "체크리스트 사유"는 결정 0019(2026-12-06)로 사유 댓글 예외를 없애고 "체크리스트"로 바뀜
  - 잡 하나 실행과 규칙별 커밋 상태(2026-12-20 추가, PM 결정, 이슈 #224): 잡 7개를 3단계로 차례로 실행해 실행 1번에 약 45초가 걸렸고 대부분이 잡 시작·준비 시간이었음. 공개 저장소도 잡 하나("규칙 검사")로 실행하고, 규칙별 결과는 커밋 상태 `<최종 상태 이름> / <검사 이름>`으로 기록해 어느 규칙을 어겼는지 PR 검사 목록에 계속 보이게 함. 규칙별 상태는 표시용이며 필수 검사는 최종 상태 하나로 그대로임. 호출 파일은 바꾸지 않음
  - 비공개 저장소 예외(2026-12-20 추가, 이슈 #213): 비공개 저장소는 같은 검사를 잡 하나("규칙 검사")로 실행함. 비공개 저장소의 Actions 사용 시간은 잡마다 1분 단위로 올림해 조직 무료 사용량(Free 플랜 월 2,000분)에서 빠지고, 2026-12-20 `backend-docs`에서 사용량을 다 써 검사가 시작되지 않았음. 커밋 상태 이름·설명과 판정은 공개 저장소와 같음. 비공개 저장소 호출 파일은 이 잡 하나만 있는 비공개 저장소용 원본(`repo-rule-keeper-private.yml`)을 불러 PR 체크 목록에 건너뛴 잡이 보이지 않게 함(2026-12-20 추가, 이슈 #218)
- 커밋 상태 이름은 PR 대상이 저장소 기본 브랜치이면 `repo-rule-keeper`, 아니면 `repo-rule-keeper (<대상>)`
  - 룰셋 필수 검사: 기본 브랜치 룰셋은 `repo-rule-keeper`, `dev`가 기본인 저장소의 `main` 룰셋은 `repo-rule-keeper (main)`
- `Closes`는 같은 저장소 이슈만 인정함
  - 다른 저장소 이슈는 재검사가 되지 않아 실패 처리함
  - 저장소를 넘는 작업은 저장소마다 이슈를 만들고 상위 이슈로 묶음

### 2. 되돌리기

- 오탐이나 장애가 나면 PM이 `v2` 태그를 마지막 정상 커밋으로 옮김. 태그 이동 전후 커밋은 아래 표에 남김
- 긴급 완화가 필요하면 해당 저장소 룰셋의 필수 검사만 잠시 빼고, 승인 규칙은 유지함
- `v1` 태그는 잡 분리 전 단일 호출 방식이라 `v2`를 쓰는 저장소에는 효과가 없음. `v1`로 되돌리려면 호출 파일도 함께 되돌려야 함

마지막 정상 커밋

| 날짜 | 커밋 | 확인한 시험 PR |
|---|---|---|
| 2026-11-29 | `472ea98` | playbook #57, #59 |
| 2026-11-29 | `f3e56be`(이전 `472ea98`에서 이동. PR #65 recheck 경로, #67 pending 잔류, #69 이슈 실행 취소 수정) | playbook #67·#71 PR 검사 통과, 7개 저장소 PR 재검사 통과 |
| 2026-11-29 | `d2112e5`(이전 `f3e56be`에서 이동. PR #92 이슈 Type을 REST로 지정, 실패 시 GraphQL 재시도) | 이동 당시 시험 PR 기록 없음(2026-11-29 소급 기록) |
| 2026-11-29 | `688b88f`(이전 `d2112e5`에서 이동. PR #105의 변경 내용) | 시나리오 QA(일반 개발·hotfix·릴리스)와 Codex 리뷰, 8개 저장소 PR 검사 통과 |
| 2026-11-30 | `0b21832` | playbook #129(시험 이슈) |
| 2026-11-30 | `7e78394` | playbook #132(`[Chore] 장애 ` 호환 규칙 삭제, 장애 주관 이슈 템플릿) |
| 2026-12-20 | `99449f9`(이전 `7e78394`에서 이동. #142 이전 대상 상태 정리, #175 사유 댓글 예외 삭제, #181 실패 문구, #212 쌓아 올린 PR 안내, #213 비공개 저장소 PR 검사·모든 저장소 이슈 검사를 잡 하나로 실행) | playbook #214 PR 검사, #217 시험 이슈, backend-docs #60·#64(비공개 경로 "규칙 검사" 잡 1개) |
| 2026-12-20 | `e34b351`(이전 `99449f9`에서 이동. #218 비공개 저장소용 원본 `repo-rule-keeper-private.yml` 추가) | playbook #219 PR 검사, backend-docs #66(체크 목록에 "규칙 검사" 1개만 표시) |
| 2026-12-20 | `907cc3e`(이전 `e34b351`에서 이동. #224 공개 저장소 PR 검사 잡 하나 실행·규칙별 커밋 상태, #222 체크리스트 실패 문구, 문구 전체 정비. #225 브랜치의 코드 마지막 커밋으로 이 기록 커밋의 바로 앞 커밋) | playbook #225 PR 검사(규칙별 상태 5개 기록, 제목·체크리스트 위반 시 해당 규칙만 실패, 새 문구 표시) |

- `688b88f`, PR #105의 변경 내용
  - 사유 댓글 형식과 미체크 항목 일대일 대응
  - 같은 커밋 PR 중복 실패
  - 브랜치 기준 면제
  - 없는 이슈·PR 번호 `Closes` 실패
  - 닫힌 PR 상태 미기록

### 3. 저장소 공통 표준

- 머지 방식: 모든 저장소 merge commit만 허용, squash·rebase는 끔
  - 이유: 커밋마다 `type: 설명 (#이슈)`가 남고 `dev` → `main` 릴리스·hotfix 역머지에서 이력이 갈라지지 않음
  - PR을 작게 유지해 이력을 읽기 쉽게 함. PR 하나에는 이슈 하나만 연결함(`conventions/code-review.md`)
- 릴리스 PR 승인 수: 일반 PR과 같이 1명
- 룰셋 표준(`conventions/repos.md` "룰셋 표준")
  - 대상: 기본 브랜치. `dev`가 기본이면 `main`도 포함
  - 삭제·강제 push 금지
  - PR 필수: 승인 1, 새 커밋 시 이전 승인 무효화, 리뷰 대화 모두 해결
  - 필수 검사: `repo-rule-keeper`(main 룰셋은 `repo-rule-keeper (main)`)와 저장소 CI 검사. 출처는 GitHub Actions로 고정
  - merge commit만 허용
  - playbook에는 `v*` 태그 보호 룰셋을 둠(조직 Owner만 태그 이동)
  - backend-docs는 비공개라 무료 플랜에서 강제할 수 없어 표시만 함
- 저장소 CI 필수 검사:
  - backend `CI`, frontend `CI`, frontend_admin `build`·`format`·`lint`·`typecheck`
  - product-infra `Apply Ready`, design-system `CI`, backend-docs `Generated Files`
  - engineering-playbook 없음. frontend_recruiting_admin 없음(임시 저장소라 도입하지 않음)
  - 실제 체크 이름은 잡 이름이라 룰셋 설정 시 Actions 화면의 체크 이름으로 확인함
  - Fix PR에는 재현 테스트나 확인 절차를 PR 본문에 적음
- 비밀값: 공개 저장소 전부 secret scanning과 push protection을 켬. 시크릿은 코드, 문서, PR, 이슈, AI 도구에 넣지 않음
- AI 도구(`conventions/ai-usage.md`)
  - 책임은 PR 작성자에게 있음
  - 직접 확인한 내용만 "확인"에 적음
  - 시크릿·개인정보·비공개 명세는 외부 AI 도구에 넣지 않음
  - AI로 이슈를 만들 때는 `tools/new-issue.sh`를 씀
  - 저장소 AI 지침 파일에 playbook 포인터를 둠

- 룰셋 우회(2026-11-29 추가, 이슈 #62)
  - 변경 경위: 아래 "우회 주체와 워크플로 code owner"에서 조직 Owner로 바뀜
  - PO 팀(`2nd-po`)만 PR 머지 때 우회 가능
  - `main` 직접 push는 계속 금지
  - 우회하면 PR에 사유 댓글을 남기고 리뷰어가 사후 리뷰함
  - 이유: 리뷰어 3명이 모두 응답하지 못할 때 규칙·자동화 수정이 막히지 않게 하되, 우회 주체를 한 팀으로 좁히고 기록을 남김

- recheck 경로(2026-11-29 추가, 이슈 #64)
  - 이슈용 원본의 "PR 재검사" 잡은 PR 원본을 `@v2` 태그 경로로 부름
  - 이유: `./` 상대 경로는 다른 저장소가 호출할 때 호출한 저장소를 가리킬 수 있음
  - 두 원본이 같은 태그로 움직이므로 버전 차이는 태그 이동 순간뿐임
  - playbook 자체 시험은 로컬 호출 파일(`-run.yml`)로 함

- 우회 주체와 워크플로 code owner(2026-11-29 추가, 이슈 #72)
  - 룰셋 우회를 `2nd-po` 팀에서 조직 소유자(Owner)로 바꿈
  - Owner는 각 기수 PM 팀 구성원만 두고 나머지는 Member로 내림. 조직 기본 권한이 Write라 개발 작업에 영향이 없음
  - repo-rule-keeper 호출 파일 2개는 고정 팀 `master`의 code owner 승인을 필수로 함
  - 이유: 쓰기 권한자가 PR에서 호출 파일을 고쳐 검사를 건너뛰는 것을 막기 위함
  - 저장소 고유 CI·배포 워크플로까지 넣으면 엔지니어의 CI 수정이 PO 승인에 묶이므로 범위를 호출 파일 2개로 좁힘

- 검사 신뢰 보강(2026-11-29 추가, Codex 검토)
  - code owner 범위를 호출 파일 2개에서 `.github/workflows/` 전체와 `.github/CODEOWNERS`로 넓힘
  - 이유: 필수 검사는 이름과 GitHub Actions 출처만 확인하므로 다른 워크플로도 같은 출처로 통과 상태를 쓸 수 있음. CODEOWNERS를 보호하지 않으면 PR로 보호 줄을 지울 수 있음
  - 저장소 CI 수정도 서비스운영팀장 승인이 필요해짐. 부재 시에는 Owner가 룰셋을 임시로 변경함(아래 "우회 주체를 master로 좁힘")
  - backend-docs는 무료 플랜이라 직접 push를 막을 수 없어 감지 워크플로와 점검으로 보완함. 유료 플랜 전환은 별도 결정

- 마일스톤(2026-11-29 추가, PM 결정)
  - 선택 항목으로, 한 저장소 안의 WBS Phase 진행률을 보는 용도로만 씀(product-infra, design-system)
  - 저장소 단위라 조직 공통 분류로 쓸 수 없고, 스프린트·Epic은 팀 Notion에서 관리함
  - 규칙은 `conventions/issue-pr.md` "마일스톤"
- 팀 규칙 7가지 추가(이슈 #76)
  - 시크릿 유출 대응
  - 로그·오류 응답 개인정보
  - Dependabot
  - 변경 종류별 테스트 기준
  - 운영진 요청 접수
  - 외부·유료 서비스 도입
  - 저장소 보관
- 우회 주체를 master로 좁힘(2026-11-29 추가, 이슈 #80, PM 결정)
  - 룰셋 우회를 조직 Owner에서 고정 팀 `master`(서비스운영팀장 1명)로 좁힘(bypass mode: pull_request)
  - 이유: 우회 권한자를 1명으로 하고, 이전 기수 PM Owner의 우회를 막음
  - 서비스운영팀장 부재 시 비상 절차: 다른 Owner가 룰셋을 잠시 고쳐 머지하고 바로 되돌림. 룰셋 변경은 감사 로그에 남음(`conventions/repos.md` "룰셋 표준")
- product-infra 룰셋 예외(2026-11-29 추가, PM 결정, 이슈 #82)
  - 우회 없음(`master` 포함)
  - 필수 검사: `repo-rule-keeper`(main은 `repo-rule-keeper (main)`)와 `Apply Ready`
  - dev strict는 켜고 main strict는 끔. apply 직전 재plan·게이트가 대신함
  - 인프라 hotfix 경로는 `products/infra.md`
- product-infra 룰셋 분리(2026-11-29 추가, PM 결정, 이슈 #86, 위 "product-infra 룰셋 예외"의 "우회 없음(`master` 포함)"을 개정)
  - 리뷰 룰셋(dev·main, `master` 팀 우회)과 plan 게이트 룰셋(dev·main, 필수 검사 `Apply Ready`, 우회 없음, strict는 dev만)으로 나눔
  - `master`는 승인 없이 머지할 수 있으나 `Apply Ready`는 통과해야 함
  - 게이트 변경 PR(`.github/**`, `scripts/plan_gate.py`, `scripts/plan_summary.py`, `scripts/apply-group.sh`)은 `master`도 승인 1명을 받음
  - 이유: `pull_request` 검사가 PR의 `ci.yml`·scripts로 실행되어 게이트를 약하게 고친 PR이 스스로 통과할 수 있음
  - 비상 시 다른 Owner는 리뷰 룰셋만 잠시 고침
  - 상세는 `products/infra.md`
- product-infra 게이트 변경 통제를 GitHub 강제로 바꿈(2026-11-29 추가, PM 결정)
  - `/.github/`, `scripts/plan_gate.py`, `scripts/plan_summary.py`, `scripts/apply-group.sh`의 code owner를 현 기수 엔지니어 팀으로 둠
  - 팀 이름: 26&27기는 `2nd-infra`, 27&28기부터는 `nth-engineer`
  - plan 게이트 룰셋에 code owner 리뷰 필수(승인 수 0)를 추가함
  - 게이트 PR은 `master`도 그 팀 구성원의 승인 없이는 머지할 수 없음
  - 신뢰된 실행 경로는 후속 과제로 유지
- product-infra code owner 범위 확대(2026-11-29 추가, PM 결정, product-infra #144)
  - 위 "product-infra 게이트 변경 통제를 GitHub 강제로 바꿈"의 게이트 파일 4종을 문서를 뺀 모든 파일로 넓힘
  - CODEOWNERS 구성: `*`가 현 기수 엔지니어 팀(`2nd-infra`, `3rd-engineer`, `4th-engineer`), `/docs/`·`*.md`는 code owner 없음, `/.github/`는 md 포함 보호
  - 이유: Terraform 코드의 `data "external"`, `scripts/` 새 파일, 테스트·검사 설정, lock 파일 변경으로도 `Apply Ready`를 무력화할 수 있음
  - 인프라 코드·설정 PR은 `master`도 엔지니어 팀 다른 구성원의 승인이 필요함. `master` 우회는 문서만 바꾼 PR에서만 실질적임
  - 신뢰된 실행 경로가 완료돼도 Terraform 코드는 plan과 apply 때 직접 실행되므로 범위는 유지함
- 저장소 CI 필수 검사 이름 정정(2026-11-29 추가, 이슈 #102, backend #260 리뷰)
  - 위 "저장소 CI 필수 검사"의 backend·frontend·design-system `CI`는 워크플로 이름임
  - 룰셋에 지정한 실제 체크 이름: backend `Gradle Build`, frontend `Lint & Type Check`(`dev` 룰셋만), design-system `Tokens Build`
  - 현황은 `conventions/repos.md` 표를 따름
- backend 우회 대상 추가 제안 미채택(2026-11-29 추가, PM 결정, 이슈 #102, backend #260 리뷰)
  - backend `main` 룰셋 우회 대상에 백엔드 PM을 추가하자는 제안(운영 장애 hotfix로 한정)을 채택하지 않고 우회는 `master`만 유지함
  - 이유: 팀이 4명이라 우회 권한을 1명이 맡아야 기록과 책임이 분명함. GitHub 룰셋은 hotfix일 때만으로 우회를 나눌 수 없어 한정이 문서상 약속에 그침
  - 서비스운영팀장 부재 시 비상 절차가 있음. 다른 Owner가 룰셋을 잠시 고쳐 머지하고 되돌림(`conventions/repos.md` "룰셋 표준")
  - 장애로 `cd.yml` 등 워크플로를 고쳐야 할 때도 같은 경로를 씀
  - 다음 기수에서 인원이 늘면 다시 검토함
- repo-rule-keeper 최종 보강(2026-11-29, 이슈 #104): Codex 검토와 시험 저장소 QA 지적을 반영함
  1. 같은 커밋으로 같은 대상에 열린 PR이 여럿이면 최종 판정을 실패로 기록함. 커밋 상태 공유로 한 PR의 성공이 다른 PR의 실패를 덮지 않게 함
  2. `Closes` 0~1개 면제를 제목이 아니라 브랜치로 판정함. 면제 대상은 기본 브랜치가 아닌 대상, 또는 소스 `dev`·`hotfix/*`임
  3. 연결 이슈를 고치거나 사유 댓글을 달 때, 기본 브랜치가 아닌 곳을 향한 열린 PR도 본문 `Closes`로 찾아 재검사함
  4. `Closes`가 PR 번호이거나 없는 번호면 실패
  5. `Closes` 개수와 사유 형식을 실패 문구에 안내함(`conventions/issue-pr.md` "사유 댓글 형식")
  6. `tools/new-issue.sh -r`이 Type ID를 찾지 못하면 멈추고, 생성·재개 모두 지정 뒤 실제 Type을 확인함
  7. 같은 커밋·대상 PR 판정이 동시에 돌 때를 위해, 성공을 쓴 뒤 중복을 다시 조회해 실패로 다시 씀
  8. 사유 줄에 ` / <이유>`가 비어 있으면 인정하지 않음
  - 필수 상태를 다른 워크플로가 같은 이름으로 쓸 수 있는 한계는 GitHub App 도입(#91)에서 다룸
- `master` 2명으로 확대(2026-11-30 추가, PM 결정, 이슈 #124)
  - 위 "우회 주체를 master로 좁힘"과 "backend 우회 대상 추가 제안 미채택"의 "우회 권한자 1명"을 개정함
  - `master`는 서비스운영팀장과 같은 기수 서비스운영팀원 1명, 2명으로 둠
  - 이유: 2026-11-29 www 장애 때 접수 기간 `main` hotfix가 워크플로 파일을 바꿔 code owner 승인이 필요했음. 유일한 구성원이 작성자라 승인하지 못하고 우회로 머지함(frontend#236, #238)
  - 2명이면 작성자가 아닌 구성원이 승인해 우회 없이 머지함
  - 감수하는 점: 우회 권한자도 2명이 됨. 우회 사유 댓글과 사후 리뷰 규칙은 그대로 둠
  - 한 기수 서비스운영팀이 보통 2명이라 기수 교체 때 함께 바꿈

## 근거

- 잡을 나누면 PR 검사 목록에서 위반 규칙이 바로 보이고, 대상 브랜치별 상태 이름으로 같은 커밋의 `main`·`dev` PR 결과가 섞이지 않음
- 같은 저장소 `Closes`만 인정하면 PR 재검사가 이슈 변경을 따라갈 수 있음
- 룰셋과 머지 방식을 한 표준으로 두면 저장소마다 기준을 따로 기억하지 않아도 됨
- 필수 검사 출처를 GitHub Actions로 고정하면 임의의 커밋 상태로 검사를 통과시킬 수 없음

## 후속

| 항목 | 담당 | 기한 | 완료 조건 |
|---|---|---|---|
| 저장소별 v2 호출 파일 PR 재작성(열린 PR 7개) | [담당 미정] | [담당 미정] | `conventions/repos.md` 표의 "repo-rule-keeper 적용"이 적용으로 바뀜 |
| 저장소별 룰셋과 머지 방식 설정 | PM | [담당 미정] | `conventions/repos.md` "룰셋 표준"과 같음 |
| 공개 저장소 secret scanning과 push protection 켜기 | PM | [담당 미정] | 모든 공개 저장소에서 켜짐 확인 |
| playbook `v*` 태그 보호 룰셋 | PM | 2026-11-29(완료) | 조직 Owner만 태그 이동 가능 |

- 되돌림 조건: 검사 오탐이 반복되거나 룰셋 필수 검사로 머지가 막히는 문제가 생기면 위 "되돌리기"를 따름
- 이 결정은 `decisions/0004-issue-pr-check-automation.md`, `decisions/0005-title-type-unification.md`의 갱신 한 줄로 연결됨

## 미결

| 질문 | 결정 필요 주체 | 필요 시점 |
|---|---|---|
| 없음 | | |
