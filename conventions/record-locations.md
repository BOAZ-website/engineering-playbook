> 담당 역할: PM | Product Engineer
> 최종 검토일: 2026-12-27
> 적용 범위: BOAZ-website 조직의 모든 저장소와 팀 Notion
> 상태: 확정

# 기록 위치

상황별로 기록을 어디에 만드는지 한 표로 모은 문서다. 근거: `decisions/0010-notion-record-locations.md`. 팀 Notion 페이지는 링크하지 않고 Notion 이름으로만 적는다(결정 0018). 이 표에 있던 링크는 열리지 않아 2026-12-06에 뺐다.

Notion DB의 속성, 기본 보기, 페이지 템플릿 원문은 `conventions/notion-formats/README.md`의 색인이 가리키는 영역별 문서에 있다. 형식을 바꿀 때는 그 문서를 먼저 고치고 Notion을 그다음에 바꾼다.

## 원천 규칙

| 대상 | 원천 |
|---|---|
| 규칙·절차 | engineering-playbook. Notion에는 읽기용 요약만 두며(결정 0041) 내용이 다르면 playbook을 따른다. Notion 컨벤션 DB는 이전 기록으로 보관한다 |
| 개발 작업의 Project·우선순위 | GitHub 이슈. Notion 개발 티켓은 GitHub 값과 같은 이름의 Projects DB 행을 `Project`로 연결하고 우선순위는 같은 값을 둔다 |
| 개발 티켓의 진행 상태 | GitHub 이슈와 PR. Notion 티켓이 다르면 티켓을 고친다(`process/dev-cycle.md`) |
| 설계 문서 | 그 코드나 인프라가 있는 저장소의 `docs/`. 백엔드 기능 명세는 backend-docs. 그 밖에 비공개 내용이 있거나 특정 저장소에 속하지 않으면 Notion `엔지니어링 문서 (문서화)` DB(결정 0044) |
| Epic, Sprint, 개발이 아닌 티켓, 사람·역할 연결 | Notion |
| 장애 공개 기록 | 주관 이슈(engineering-playbook). Notion은 속성, 본문 사본, 비공개 기록 |
| API 계약 | 구현된 API는 Swagger(backend가 만드는 OpenAPI 스펙), 구현 전 합의와 설계 근거는 backend-docs 명세서(`contracts/api.md`) |
| DB 스키마 | backend 엔티티와 Flyway 마이그레이션(`src/main/resources/db/migration`, `dev` 기준). backend-docs의 `erd/`에는 구현 전 설계(`[설계 중]`)를 먼저 적고, 구현된 테이블은 코드를 따른다 |
| 관리자 기본 권한 | backend `DefaultPermissions`. frontend_admin의 권한 표와 코드, backend-docs의 권한 문서는 사본이다 |
| 시크릿 | 비밀번호 관리자에만 둔다(`org/access.md`). 어느 문서에도 적지 않는다 |
| 자원 ID, IP, AWS 콘솔 링크 | 게스트 공유가 없는 비공개 Notion 페이지에만 적을 수 있다. 공개 저장소에는 계속 금지한다(`conventions/doc-writing.md`) |

- 원천을 정하는 기준
  - 정보마다 원천은 한 곳이다.
  - 값을 바꿀 때는 원천을 먼저 고친다. 원천과 사본이 다르면 원천을 따른다.
  - 다른 문서에는 내용을 옮겨 적지 않고 원천의 위치를 적는다.
- 사본을 둘 수 있는 경우
  - 원천에서 자동으로 만든다(예: frontend `schema.d.ts`).
  - 실행에 필요한 값이다(예: 커밋 훅과 검사 코드의 type 목록, 저장소 `AGENTS.md`의 표식 블록).
  - 읽기나 화면 개발에 필요하고, 사본이라는 표시와 원천의 위치를 함께 적는다.
- 개발 작업의 Project·우선순위
  - 스프린트 시작 때 PM이 대조한다.
  - 도중에 GitHub 값을 바꾼 사람은 같은 날 Notion 티켓도 고친다.
  - 기준은 `conventions/issue-pr.md` "분류 방식"이다. 관계 전환 전에는 `conventions/notion-formats/README.md` "Project 값 관리"를 따른다.

## 기록 위치 표

- Notion 위치 칸은 Notion 실제 이름이다.
- export에서 찾지 못한 페이지는 "(Notion에서 확인 필요)"로 표시한다.
- 장애 기록 DB와 변경 이력 DB는 playbook 이름(`장애 기록`, `변경 이력`)을 쓴다.

| 상황 | 원천 | Notion 위치 | 만들 것 | 담당 역할 | 규칙 문서 |
|---|---|---|---|---|---|
| 새 스프린트 시작 | Notion | Sprint 관리 | `Sprint Week N` 행(기간, 진행 상태, Planning Page 연결) | PM | `process/dev-cycle.md` "스프린트" |
| 스프린트 계획 회의 | Notion | 엔지니어링 회의 (Sprint 회의) | `Sprint Week N Planning` 페이지(유형 Sprint Planning) | PM | `process/dev-cycle.md` "스프린트" |
| 스프린트 종료·회고 | Notion | 엔지니어링 회의 (Sprint 회의) | `Sprint Week N 회고` 페이지(유형 Sprint 회고). 스프린트 보고와 상시 Epic 점검도 이 페이지에서 한다 | PM(진행·기록) | `process/dev-cycle.md` "스프린트 회고" |
| 스프린트 도중 재계획 | Notion | Sprint 관리의 해당 Sprint 페이지 | `변경 기록` 표 한 줄 | PM | `process/dev-cycle.md` "스프린트 도중 재계획" |
| 새 목표·큰 작업 착수 | Notion | EPIC 로드맵 | `[영역] 이름` Epic 행 | PM | `process/dev-cycle.md` "신규 개발과 프로젝트의 사전 문서" |
| 사전 문서(규모별: 이슈 본문, 개편 계획서, 요구사항·WBS·기능 명세·개발(구축) 계획서) | 주 저장소 하나의 `docs/`가 정본이고 다른 저장소는 링크만 둔다 | Product Management 문서 (인수인계, 기획)의 기획 문서 | 저장소 문서는 머리말 상태·기준일을 채우고 Notion `요구사항` 문서는 공통 속성과 확정일·확정 역할을 채운다 | PM, 담당 Product Engineer | `process/dev-cycle.md` "신규 개발과 프로젝트의 사전 문서" |
| 개발 작업 1건 | GitHub 이슈(Project·우선순위) | 엔지니어링 (Ticket) 작업 또는 디자인 & FE (Ticket) 작업(해당 Sprint 안) | GitHub 이슈를 먼저 만든 뒤 티켓 행(Epic, Sprint, 이슈 링크, GitHub 값과 같은 Project 연결, 같은 값의 우선순위) | Product Engineer | `conventions/issue-pr.md` "분류 방식", `process/dev-cycle.md` "티켓 생성과 배정" |
| 기획·운영·콘텐츠 작업 | Notion | 엔지니어링 (Ticket) 작업 | 티켓 행(Epic, Sprint, Project, 우선순위) | PM | `process/dev-cycle.md` "티켓 생성과 배정" |
| 디자인 작업 | Notion | 디자인 & FE (Ticket) 작업 | 티켓 행과 Figma 파일 첨부. 디자인만 하는 티켓은 GitHub 이슈를 만들지 않고 구현과 같은 이슈에서 디자인까지 하면 그 이슈를 링크한다 | 해당 티켓 담당, PM | `process/dev-cycle.md` "작업 단위와 연결" |
| 운영진 요청 | Notion(티켓) | 팀 메신저 창구([확인 필요: 창구 이름]) 후 엔지니어링 (Ticket) 작업 | 1영업일 안에 티켓 또는 거절 답변 | PM | `process/dev-cycle.md` "운영진 요청 접수" |
| Epic 하나 완료 | 저장소 `docs/`. 비공개이거나 특정 저장소에 속하지 않는 문서는 Notion | 정본이 Notion인 문서만 엔지니어링 문서 (개발 문서 Only)의 `엔지니어링 문서 (문서화)` | 설계·명세·가이드의 정본 위치를 Epic 본문에 기록. 정본이 Notion이면 행 | 담당 Product Engineer | `process/dev-cycle.md` "스프린트 회고" |
| 디자인 시스템 컴포넌트 추가 | 명세와 구현은 design-system 저장소, 티켓은 Notion | 디자인 & FE (Ticket) 작업, 디자인 문서 | 컴포넌트형 티켓과 `Components - 이름` 페이지(정본은 design-system 저장소이고 Notion에는 그림 문서를 둔다, 결정 0034) | 해당 티켓 담당 | `products/design-system.md` |
| 화면 디자인 요청(인하우스·외주) | Notion | 디자인 문서 > 디자인 변경 요청 사항 | `디자인 요청사항` 행(`인하우스` 또는 `외주` 템플릿). PM이 티켓을 만든다 | 요청자, PM | `conventions/notion-formats/product-design.md` |
| 디자인 시스템 값 변경·추가·삭제 요청 | GitHub | 없음 | design-system 저장소 이슈(결정 0010 41번) | 해당 티켓 담당, PM | `products/design-system.md` |
| 디자인 산출물(로고·Figma 원본) | 로고는 팀 클라우드 폴더, 원본 디자인은 Figma 팀 프로젝트(링크는 적지 않는다, `conventions/doc-writing.md`) | 디자인 문서의 `BOAZ 로고`, `피그마` 페이지 | 정본 위치 이름만 적는다. 소유자는 PM이며 인수인계 때 Figma 편집 권한 이전을 확인한다 | PM | `org/handover.md` |
| 파트·팀 회의 | Notion | 회의록 리스트 | 행(Sprint 관리 연결, 회의 유형, 참석자). 결정 사항은 이슈로 옮긴다 | 회의 진행자 | `process/dev-cycle.md` "스프린트" |
| 장애 발생 | 주관 이슈(engineering-playbook) | SRE & 장애대응 아래 `장애 기록`. Notion 현재 이름: Incident (장애 목록) | 주관 이슈가 공개 원천. Notion은 속성, 본문 사본, 비공개 기록 영역 | 장애 대응 담당, PM | `process/incident.md` "Notion 장애 기록" |
| 장애 사후 조치 | 주관 이슈의 하위 이슈 | 엔지니어링 (Ticket) 작업, 디자인 & FE (Ticket) 작업 | 파트별 티켓과 `장애 기록` 속성 연결 | 파트별 Product Engineer | `process/incident.md` "Notion 장애 기록" |
| 장애 사후 분석 | 공개 가능한 내용은 주관 이슈, 비공개 내용은 Notion `장애 기록` | `장애 기록` 페이지의 "비공개 기록" 영역(Incident (장애 목록)) | playbook 양식의 사후 분석 | PM | `process/incident.md` "Notion 장애 기록" |
| 운영 환경 변경(GitHub Actions 운영 배포 제외) | 변경 실행자의 기록 | SRE & 장애대응 아래 `변경 이력`. Notion 현재 이름: Production 변경 관련기록 | `변경 이력` 행(한 줄 서술, 서비스, 실행 역할, 반영 시각, 유형, 처리, 확인 상태) | 변경 실행자 | `process/incident.md` "Notion 변경 이력" |
| 운영 환경 읽기 전용 조사(경보 분석, 용량 검토) | 해당 GitHub 이슈 댓글 | 없음 | 조사 결과 댓글(조회 범위, 통계, 단위, 변경 없음, 실행 역할, 사실과 `(추정)` 구분) | 조사한 사람 | `process/dev-cycle.md` "읽기 전용 조사" |
| 관리 서비스 추가·Tier·SLO | Notion | 서비스 및 SLO(위 변경 이력과 같은 SRE & 장애대응 아래) | 서비스 행(구분, 상태, Tier, 담당자) | PM, Infra 담당 | `process/incident.md` "Notion 서비스 목록" |
| 복구·운영 절차(비공개 상세) | Notion | Runbook | Runbook 행. 사용 여부는 시즌 뒤(2026-12-26 이후) 정한다 | Infra 담당 | `process/incident.md` |
| 계획된 운영 시험(경보, 부하) | GitHub 시험 이슈 | Notion `테스트` DB는 이전 기록(링크만 둔다) | 시험 이슈 1건: 종류·등급, 시작·종료, 결과는 댓글 | 시험 담당 | `process/incident.md` "계획된 운영 시험" |
| 큰 작업의 완료 QA | GitHub 상위 이슈 댓글 | QA 현황은 이전 기록 | 확인 항목 표와 결과 | PM, 작성자가 아닌 확인자 | `process/dev-cycle.md` "큰 작업의 완료 QA" |
| 테스트·리서치 결과 문서 | Notion | `테스트, 리서치 문서 (자료 공유)` DB | 문서 행(유형 문서화, 개발 분야 Test) | 담당 Product Engineer | `conventions/notion-formats/test-qa.md` "테스트, 리서치 문서 (자료 공유) DB", `process/dev-cycle.md` "Notion 티켓 형식" |
| 모집 시즌 준비 | GitHub 시즌 이슈(정본은 playbook). 기획 문서 `28기 리크루팅`의 PDF는 이전 기록, 정본은 시즌 이슈 | 비공개 시즌 페이지(Notion에서 확인 필요). `Recruiting 시즌 체크리스트`는 엔지니어링 문서 (문서화)의 사본 | P0~P10 게이트 체크와 단계별 댓글(GitHub). 증빙·역할 연결(Notion) | PM | `process/recruiting-season.md` |
| 기수 교체 | GitHub 인수인계 이슈 | 인수인계 노트(Notion에서 확인 필요) | 7항목 노트 | 퇴임 PM, 신임 PM | `org/handover.md` "인수인계 노트" |
| 신규 합류 | `org/onboarding.md` 체크리스트 | 엔지니어링 (Ticket) 작업(Project `온보딩`), 회의록 리스트의 `{파트} - 온보딩 N차` | 합류 첫날·첫 주 항목 | PM | `org/onboarding.md` |
| 웹사이트 데이터 업로드(아카이빙, 수료자후기) | Notion | 엔지니어링 (Ticket) 작업의 `[운영]` 티켓, 기획 문서 DB의 유형 `가이드`(분야 PM) | 정리 가이드 뒤 업로드 가이드 순서. 관리자 콘솔 콘텐츠 탭이 운영에 반영되면 Swagger 업로드 가이드는 이전 기록 | 운영 담당 | `process/dev-cycle.md` "티켓 생성과 배정" |
| 권한 요청·회수 | `org/access.md` | 팀 Notion 권한 보유자 목록(Notion에서 확인 필요), AWS 접근 목록(Notion에서 확인 필요) | 목록 갱신 | PM | `org/access.md`, `org/aws-access.md` |
| 규칙·컨벤션 변경 | engineering-playbook | 기획 문서 DB의 유형 `가이드`에 있는 컨벤션 요약. `컨벤션` DB는 보관한다 | playbook PR. 필요하면 결정 기록. 머지 뒤 요약을 고친다 | PM | `README.md` "문서를 고치는 방법", `conventions/notion-formats/README.md` "컨벤션 요약" |
| 저장소로 이관된 노션 문서 | 정본 저장소 | 노션 사본은 제자리에서 `[보관]` 처리. 보관 위치는 `conventions/notion-formats/README.md` "정본과 보관" | `conventions/notion-formats/README.md` "정본과 보관"의 보관 표시 | PM | `conventions/notion-formats/README.md` "정본과 보관", `decisions/0021-notion-document-classification.md` |
| 환경 변수·시크릿 | 비밀번호 관리자 | Notion에 두지 않는다. 비밀번호 관리자에 둔다 | 값은 어느 문서·이슈·PR에도 적지 않는다 | PM | `org/access.md`, `conventions/doc-writing.md` |
| 대표진·운영지원팀 요구 수집 | Notion | 기획 문서 DB의 유형 `요구사항`(PRD - TF의 대표진의 요구사항은 이전 기록) | 요구사항 목록 | PM | `process/dev-cycle.md` "신규 개발과 프로젝트의 사전 문서" |
| 외부 요구 합의(대표진, 운영지원팀) | Notion | 기획 문서 DB의 유형 `요구사항` | 합의 기록 행(요구한 쪽(역할), 받은 날, 요구 요약, 합의 결과, 합의일(`확정일` 속성), 반영할 문서) | PM | `org/pm-guide.md` "7. 상태 보고", `process/dev-cycle.md` "신규 개발과 프로젝트의 사전 문서" |

### 기획·사전 문서 보충

- 새 목표·큰 작업 착수
  - 신규 개발은 `해야 할 일`로 초안을 먼저 만든다.
  - PM(부재 시 PM 대리)이 요구사항 합의와 규모 분류를 보고 승인하면 `진행 중`으로 바꾼다.
  - 개발 이슈 생성 시점은 규모별로 다르다(`process/dev-cycle.md` "신규 개발과 프로젝트의 사전 문서").
- 사전 문서
  - 백엔드 기능 명세는 backend-docs에 둔다.
  - 외부 요구 합의(`요구사항` 유형)는 Notion 기획 문서 DB에 둔다.
  - Terraform WBS는 product-infra `docs/wbs/`, 디자인 시스템 WBS는 design-system `docs/wbs/`가 정본이다.
  - 이미 만든 Notion 사본은 `[보관]` 처리하고 갱신하지 않는다("저장소로 이관된 노션 문서" 행).
  - Notion `요구사항` 문서의 공통 속성은 `conventions/notion-formats/README.md` "문서 DB 공통 속성"을 따른다.

### Epic·회의·운영·QA 보충

- Epic 하나 완료
  - 공통 속성은 `conventions/notion-formats/README.md` "문서 DB 공통 속성"을 따른다.
  - 신규 행은 Epic이 필수이며 기존에 비어 있는 행은 소급하지 않는다.
  - 등록 시점은 설계 확정 또는 Epic 완료 중 이른 때다.
- 파트·팀 회의: FE 정기 회의는 두지 않고 스프린트 회의의 고정 안건 `FE·디자인`으로 다룬다.
- 운영 환경 변경: PR이 없는 실행 작업이면 결과 기록의 원천은 이슈 댓글이다. `변경 이력`에는 한 줄 서술을 두고 티켓 본문에는 링크·요약을 둔다.
- 운영 환경 읽기 전용 조사: 재사용할 조사만 product-infra `docs/records/`로 옮기고 원본 댓글에 링크한다.
- 큰 작업의 완료 QA: 협력 팀·운영진·대표진 확인은 팀이 필요할 때 요청하고 결과를 모아 댓글로 올린다. 운영진 요청 창구로 접수하지 않는다.
- 테스트·리서치 결과 문서: 이 DB는 공통 속성 체계 밖이며 설계·조사 산출물은 `엔지니어링 문서 (문서화)`에 둔다.
- 외부 요구 합의(대표진, 운영지원팀): 대표진의 디자인 요구도 이 유형 한 곳에 기록한다.
