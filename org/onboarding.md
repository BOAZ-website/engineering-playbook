> 담당 역할: PM | Product Engineer
> 최종 검토일: 2026-12-09
> 적용 범위: 서비스운영팀 신규 합류자
> 상태: 확정

# 온보딩

## 합류 첫날

| 항목 | 담당 | 완료 조건 |
|---|---|---|
| 저장소 쓰기, AWS 읽기 전용, Terraform `plan` 권한 요청 | 신규 합류자 | 권한 부여 확인(`org/access.md`) |
| 팀 메신저 합류 | PM | 초대 수락 |
| `README.md` 읽기 | 신규 합류자 | 읽음 |
| `conventions/doc-writing.md` 읽기 | 신규 합류자 | 공개 저장소 금지 항목 숙지 |
| `conventions/git.md` 읽기 | 신규 합류자 | 브랜치·커밋·PR 제목 형식 숙지 |
| `org/roles-and-authority.md` 읽기 | 신규 합류자 | 역할과 결정 권한 숙지 |

왜 이렇게 하는지

- 공개 저장소 금지 항목과 git 규칙을 먼저 읽어야 첫 커밋과 PR에서 규칙 위반이 생기지 않음
- 권한은 합류 첫날 요청해야 첫 주에 로컬 실행과 PR을 시작할 수 있음

구체적으로 어떻게 하는지

- 권한 요청은 PM에게 하고, 부여 여부를 확인한 뒤 완료 처리함(`org/access.md`)
- 문서를 읽다가 이해되지 않는 부분은 "질문하는 곳"에 따라 물음

## 첫 주

| 항목 | 담당 | 완료 조건 |
|---|---|---|
| 맡은 Product의 로컬 실행 | 신규 합류자 | Product 문서의 "처음 하는 작업 순서" 완료 |
| `org/ground-rules.md` 읽기 | 신규 합류자 | 응답 시간, 부재 공유, 막혔을 때 순서 숙지 |
| `conventions/code-review.md` 읽기 | 신규 합류자 | 읽음 |
| `process/dev-cycle.md` 읽기 | 신규 합류자 | 읽음 |
| `process/release.md` 읽기 | 신규 합류자 | 읽음 |
| `process/incident.md` 읽기 | 신규 합류자 | 읽음 |
| 이슈 1건 선택, PR 1건 머지 | 신규 합류자 | 이슈에 연결된 PR 머지 |
| 담당 기능의 코드 경로 설명(선택) | 신규 합류자 | 담당 기능의 코드 경로를 한 번 설명함 |
| 로컬 실행 중 어긋난 문서 수정 | 신규 합류자 | 수정 PR 머지 |

- 첫 PR은 작은 변경으로 선택. 문서 수정도 가능
- 로컬 환경 값은 무료 비밀번호 관리자의 팀 공유 보관함에서 수령(`org/access.md`). 저장소에 커밋 금지

왜 이렇게 하는지

- 작은 PR 하나를 끝까지 머지해 보면 이슈 생성부터 머지까지의 흐름과 리뷰 규칙을 직접 확인할 수 있음
- 로컬 실행 중 문서가 실제와 어긋난 곳을 고치면 다음 합류자가 같은 곳에서 막히지 않음(`org/handover.md`의 인수 확인 조건과 같은 방식)

구체적으로 어떻게 하는지

- 이슈에 연결된 PR을 올리고 `conventions/git.md`의 브랜치·커밋·PR 제목 형식을 따름
- Product 문서의 "처음 하는 작업 순서"를 그대로 실행하고, 어긋난 부분은 수정 PR로 올림

## 저장소와 시작 문서

| 저장소 | 역할 | 주요 스택 | 시작 문서 |
|---|---|---|---|
| [frontend](https://github.com/BOAZ-website/frontend) | 웹사이트(공개 홈페이지) | React 19, Vite, Vanilla Extract, TanStack Query, pnpm | `products/website.md` |
| [frontend_admin](https://github.com/BOAZ-website/frontend_admin) | 관리자 페이지(관리자 콘솔). 백엔드와 아직 연동되지 않은 프로토타입 | React 19, Vite, Tailwind v4, npm | `products/admin.md` |
| [backend](https://github.com/BOAZ-website/backend) | 백엔드 서버(사용자·관리자 API) | Java 21, Spring Boot 3.4, JPA, MySQL, Spring Security + JWT + OAuth2 | `products/backend.md` |
| [product-infra](https://github.com/BOAZ-website/product-infra) | 인프라(AWS 인프라의 Terraform 이전) | Terraform | `products/infra.md` |
| [design-system](https://github.com/BOAZ-website/design-system) | 디자인 시스템(토큰과 공용 컴포넌트, `v*` 태그로 배포) | 토큰(DTCG), React 컴포넌트, Storybook | `products/design-system.md` |
| [frontend_recruiting_admin](https://github.com/BOAZ-website/frontend_recruiting_admin) | 28기 서류 평가용 임시 관리자 화면. 서류 평가 기간(~2026-12-25) 뒤 보관 | React 19 | 저장소 `AGENTS.md` |
| [backend-docs](https://github.com/BOAZ-website/backend-docs)(비공개) | API·DB 명세 문서 | 문서와 생성 스크립트 | 저장소 `AGENTS.md` |
| [engineering-playbook](https://github.com/BOAZ-website/engineering-playbook) | 조직 공통 규칙. 다른 저장소 지침과 다르면 이 저장소가 우선 | 문서, 재사용 워크플로, `tools/new-issue.sh` | 이 문서와 `AGENTS.md` |

- 기본 브랜치, 커밋 형식, 훅, 필수 검사는 저장소마다 다르므로 `conventions/repos.md`를 봄
- Product 간 약속: `contracts/api.md`, `contracts/auth.md`, `contracts/release-order.md`, `contracts/design-system-versioning.md`
- Product Engineer는 5개 Product를 모두 다루므로 첫 달 안에 각 Product 문서를 한 번씩 읽음

왜 이렇게 하는지

- 담당 영역을 고정하지 않으므로 어느 Product의 작업이 배정되어도 시작할 수 있어야 함
- Product 사이의 약속(API 형식, 인증, 배포 순서)은 한 Product만 보고는 알 수 없어서 별도 문서로 둠

구체적으로 어떻게 하는지

- 처음 배정받은 Product는 시작 문서의 "처음 하는 작업 순서"로 로컬 실행까지 진행함
- 나머지 Product는 첫 달 안에 시작 문서를 읽고, 작업이 Product 사이에 걸치면 `contracts/` 문서를 확인함

## 질문하는 곳

| 질문 종류 | 위치 |
|---|---|
| 작업 범위, 우선순위 | 해당 이슈 댓글, PM |
| 코드, 구현 | 팀 메신저 또는 PR 댓글 |
| 권한 요청 | PM |
| 장애 | `process/incident.md` 절차 |
| 문서가 실제와 다름 | PR로 직접 수정 |

- 질문과 답은 이슈나 PR에 남기는 것을 우선. 메신저에서 끝난 결정을 어디에 옮기는지는 `org/ground-rules.md` "채널과 기록 원칙"을 따름(공개 가능한 개발 결정만 이슈로)
- 이유: 담당자가 바뀌어도 결정 경위를 이슈에서 찾을 수 있어야 하므로(`process/dev-cycle.md`의 이슈 TO-DO 관리와 같은 취지)

- 온보딩 담당: PM 대리(서비스운영팀장과 같은 기수의 Product Engineer). 지정 현황은 Notion 티켓에 기록(2026-12-02 PM 결정)

## 미결

| 질문 | 결정 필요 주체 | 필요 시점 |
|---|---|---|
| 없음 | | |
