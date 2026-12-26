> 담당 역할: PM | Product Engineer
> 최종 검토일: 2026-12-26
> 적용 범위: 서비스운영팀 신규 합류자
> 상태: 확정

# 온보딩

## 합류 첫날

| 항목 | 담당 | 완료 조건 |
|---|---|---|
| 계정과 권한 받기 | 신규 합류자 | 아래 "받을 계정과 권한" 표의 완료 조건을 모두 확인 |
| 첫 커밋 전 준비 | 신규 합류자 | 아래 "첫 커밋 전 준비" 표를 모두 마침 |
| `README.md` 읽기 | 신규 합류자 | 읽기 완료 |
| `org/culture.md` 읽기 | 신규 합류자 | 팀 문화와 엔지니어링 가치관 숙지 |
| `conventions/doc-writing.md` 읽기 | 신규 합류자 | 공개 저장소 금지 항목 숙지 |
| `conventions/git.md` 읽기 | 신규 합류자 | 브랜치·커밋·PR 제목 형식 숙지 |
| `org/roles-and-authority.md` 읽기 | 신규 합류자 | 역할과 결정 권한 숙지 |

- 온보딩 담당은 PM 대리(서비스운영팀장과 같은 기수의 Product Engineer)입니다. 지정 현황은 Notion 티켓에 기록합니다(2026-12-02 PM 결정).
- 권한은 첫 주에 로컬 실행과 PR을 시작할 수 있도록 합류 첫날 PM에게 요청합니다. 부여 여부를 확인한 뒤 완료 처리합니다(`org/access.md`).
- 첫 커밋과 PR에서 규칙 위반이 생기지 않도록 공개 저장소 금지 항목과 git 규칙을 먼저 읽습니다.
- 문서를 읽다가 이해되지 않는 부분은 아래 "질문하는 곳"에 따라 묻습니다.

### 받을 계정과 권한

| 받을 것 | 주는 사람 | 완료 조건 |
|---|---|---|
| GitHub 조직 초대, 기수 팀 편입 | 조직 Owner(PM 팀) | 초대 수락, 맡은 저장소에 브랜치 push 가능(`org/access.md` "팀별 저장소 권한") |
| AWS 계정(읽기 전용과 Terraform `plan`), MFA 등록 | AWS 관리자 | MFA 등록 뒤 콘솔 로그인과 `aws login` 성공. 두 권한은 같은 그룹으로 함께 받음(`org/aws-access.md` "그룹") |
| Discord 서버, 서비스운영팀·웹사이트 TF 역할 | PM | 두 역할의 채널과 경보 채널이 보임(`org/handover.md` "경보 수신자 갱신") |
| Notion 팀 공간 | PM | 팀 공간의 업무 페이지가 열림 |
| Figma 파일 | PM(`conventions/record-locations.md`) | 디자인 시안 파일이 열림 |
| Google Drive 공유 폴더 | PM | 공유 폴더가 열림 |
| 경보 메일 수신 그룹 | 그룹 소유자 | 그룹 구성원으로 추가됨(`org/handover.md` "경보 수신자 갱신"). 시험 경보 확인 방법은 그 문서의 미결을 따름 |
| 비밀번호 관리자 팀 공유 보관함 | PM | 맡은 Product의 로컬 환경 값을 볼 수 있음(`org/access.md`) |

- 요청은 PM에게 한 번에 하고 주는 사람이 부여한 뒤 합류자가 완료 조건을 직접 확인함(표 구성은 2026-12-26 PM 결정)
- 개인 GitHub 2FA는 권장함. 조직 Owner·`master` 팀 권한을 받을 때는 필수임(`org/access.md` "GitHub 조직 설정")
- 링크와 초대 주소는 이 문서에 적지 않음. PM이 팀 메신저로 전달함
- 이유: 받을 것과 확인 방법이 정해져 있어야 기수 교체 때 후임의 접근을 확인한 뒤 전임자 권한을 회수할 수 있음(`org/handover.md` "접근 권한 이전과 회수")

### 첫 커밋 전 준비

| 항목 | 완료 조건 |
|---|---|
| 저장소별 커밋 훅 설치 | 클론한 저장소마다 `process/work-guide.md` 0절 표의 방법으로 설치하고 형식이 틀린 커밋 메시지가 거부되는지 확인 |
| gh CLI 로그인 | `gh auth status`에 개인 계정이 보이고 `gh auth refresh -s project`로 Project 권한을 더함. 이슈는 `tools/new-issue.sh`로 만듦(`conventions/issue-pr.md`) |
| AWS CLI | `org/aws-access.md` "조사 도구 준비"를 마침(AWS CLI v2, 예전 키 설정 제거, `--profile` 사용) |
| AI 도구를 쓰는 경우 | 작업 공간에 engineering-playbook을 받고 `AGENTS.md`의 확인 명령이 `확인 완료`를 출력함 |
| 개발 도구 | 맡은 Product 문서의 첫 실행 절(backend "처음 하는 작업 순서", website "첫 실행에 필요한 것", admin "첫 실행", design-system "로컬 개발과 미리보기")에 적힌 Node·Java 버전과 Docker를 설치함. 인프라를 맡으면 Terraform도 설치함 |

## 첫 주

| 항목 | 담당 | 완료 조건 |
|---|---|---|
| 맡은 Product의 로컬 실행 | 신규 합류자 | Product 문서의 첫 실행 절(backend "처음 하는 작업 순서", website "첫 실행에 필요한 것", admin "첫 실행", design-system "로컬 개발과 미리보기", infra "변경 절차"의 plan 검토) 완료 |
| `org/ground-rules.md` 읽기 | 신규 합류자 | 응답 시간, 부재 공유, 막혔을 때 순서 숙지 |
| `conventions/code-review.md` 읽기 | 신규 합류자 | 읽기 완료 |
| `process/dev-cycle.md` 읽기 | 신규 합류자 | 읽기 완료 |
| `process/release.md` 읽기 | 신규 합류자 | 읽기 완료 |
| `process/incident.md` 읽기 | 신규 합류자 | 읽기 완료 |
| 이슈 1건 선택, PR 1건 머지 | 신규 합류자 | 이슈에 연결된 PR 머지 |
| 담당 기능의 코드 경로 설명(선택) | 신규 합류자 | 담당 기능의 코드 경로 설명 완료 |
| 로컬 실행 중 어긋난 문서 수정 | 신규 합류자 | 수정 PR 머지 |

- 첫 PR은 작은 변경으로 고릅니다. 문서 수정도 괜찮습니다. 이슈에 연결하고 `conventions/git.md`의 브랜치·커밋·PR 제목 형식을 따릅니다.
- 작은 PR 하나를 끝까지 머지해 보면 이슈 생성부터 머지까지의 흐름과 리뷰 규칙을 직접 확인할 수 있습니다.
- 로컬 환경 값은 첫날 받은 팀 공유 보관함에서 꺼내 씁니다(`org/access.md`). 저장소에 커밋하지 않습니다.
- 로컬 실행 중 문서가 실제와 어긋난 곳을 고치면 다음 합류자가 같은 곳에서 막히지 않습니다(`org/handover.md`의 인수 확인 조건과 같은 방식입니다).

## 저장소와 시작 문서

| 저장소 | 역할 | 주요 스택 | 시작 문서 |
|---|---|---|---|
| [frontend](https://github.com/BOAZ-website/frontend) | 웹사이트(공개 홈페이지) | React 19, Vite, Vanilla Extract, TanStack Query, pnpm | `products/website.md` |
| [frontend_admin](https://github.com/BOAZ-website/frontend_admin) | 관리자 페이지(관리자 콘솔). 백엔드와 아직 연동되지 않은 프로토타입 | React 19, Vite, Tailwind v4, npm | `products/admin.md` |
| [backend](https://github.com/BOAZ-website/backend) | 백엔드 서버(사용자·관리자 API) | Java 21, Spring Boot 3.4, JPA, MySQL, Spring Security + JWT + OAuth2 | `products/backend.md` |
| [product-infra](https://github.com/BOAZ-website/product-infra) | 인프라(AWS 인프라의 Terraform 이전) | Terraform | `products/infra.md` |
| [design-system](https://github.com/BOAZ-website/design-system) | 디자인 시스템(토큰과 공용 컴포넌트, `v*` 태그로 배포) | 토큰(DTCG), React 컴포넌트, Storybook | `products/design-system.md` |
| [frontend_recruiting_admin](https://github.com/BOAZ-website/frontend_recruiting_admin) | 28기 서류 평가용 임시 관리자 화면. 28기 모집이 마무리된 뒤 보관(2027-01 예정, 2026-12-26 PM 결정) | React 19 | 저장소 `AGENTS.md` |
| [backend-docs](https://github.com/BOAZ-website/backend-docs)(비공개) | API·DB 명세 문서 | 문서와 생성 스크립트 | 저장소 `AGENTS.md` |
| [engineering-playbook](https://github.com/BOAZ-website/engineering-playbook) | 조직 공통 규칙. 다른 저장소 지침과 다르면 이 저장소가 우선 | 문서, 재사용 워크플로, `tools/new-issue.sh` | 이 문서와 `AGENTS.md` |
| [.github](https://github.com/BOAZ-website/.github)(조직) | 모든 저장소가 함께 쓰는 GitHub 설정 원본. PR 규칙 검사(repo-rule-keeper) 재사용 워크플로, 승인 봇(짧은 문서·장애 hotfix, Dependabot), 커버리지 댓글 액션, PR·이슈 템플릿과 CODEOWNERS 견본, 조직 프로필 | GitHub Actions 워크플로, JavaScript 스크립트 | `process/repo-rule-keeper.md`, `conventions/repos.md` |

- 기본 브랜치, 커밋 형식, 훅, 필수 검사는 저장소마다 다르므로 `conventions/repos.md`를 봅니다.
- 조직에는 이 표 밖의 저장소도 있습니다. backend-load-test(부하 시험에 계속 씀), front_admin·legacy-website-2023(보관됨)입니다. 표준 적용 여부는 `conventions/repos.md`를 봅니다.
- 조직 `.github` 저장소를 고치면 그 워크플로를 부르는 모든 저장소의 PR 검사와 봇 승인이 바뀝니다.
  - repo-rule-keeper를 쓰는 저장소는 대부분 `@v1` 태그를 부르므로(예외는 `conventions/repos.md`) 머지만으로는 반영되지 않고 `v1` 태그를 옮겨야 반영됩니다.
  - 태그는 조직 관리자만 옮길 수 있습니다(`process/repo-rule-keeper.md` "9. 운영").
  - 워크플로·스크립트는 `master` 팀이 code owner입니다.
- Product Engineer는 담당 영역을 고정하지 않고 5개 Product를 모두 다룹니다. 어느 Product의 작업이 배정되어도 시작할 수 있도록 첫 달 안에 각 Product 문서를 한 번씩 읽습니다.
- 작업이 Product 사이에 걸치면 Product 간 약속을 담은 `contracts/` 문서(`contracts/api.md`, `contracts/auth.md`, `contracts/release-order.md`, `contracts/design-system-versioning.md`)를 확인합니다.
- API 형식, 인증, 배포 순서 같은 Product 사이의 약속은 한 Product만 보고는 알 수 없어 별도 문서로 둡니다.

## 질문하는 곳

| 질문 종류 | 위치 |
|---|---|
| 작업 범위, 우선순위 | 해당 이슈 댓글, PM |
| 코드, 구현 | 팀 메신저 또는 PR 댓글 |
| 권한 요청 | PM |
| 장애 | `process/incident.md` 절차 |
| 문서가 실제와 다름 | PR로 직접 수정 |

- 질문과 답은 담당자가 바뀌어도 결정 경위를 찾을 수 있도록 이슈나 PR에 남기는 편을 우선합니다(`process/dev-cycle.md`의 이슈 TO-DO 관리와 같은 취지입니다).
- 메신저에서 끝난 결정을 어디에 옮기는지는 `org/ground-rules.md` "채널과 기록 원칙"을 따릅니다(공개 가능한 개발 결정만 이슈로 옮깁니다).

## 미결

| 질문 | 결정 필요 주체 | 필요 시점 |
|---|---|---|
| 없음 | | |
