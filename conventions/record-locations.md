> 담당 역할: PM | Product Engineer
> 최종 검토일: 2026-12-02
> 적용 범위: BOAZ-website 조직의 모든 저장소와 팀 Notion
> 상태: 확정

# 기록 위치

상황별로 기록을 어디에 만드는지 한 표로 모은 문서. 근거는 `decisions/0010-notion-record-locations.md`. 팀 Notion 페이지 링크는 DB·목록 페이지만 허용하며(장애 기록처럼 비공개 기록이 든 개별 페이지는 이름으로 가리킴. 워크스페이스가 웹 게시를 할 수 없다는 전제, `conventions/doc-writing.md`), 이 전제가 바뀌면 다시 검토함

Notion DB의 속성, 기본 보기, 페이지 템플릿 원문은 `conventions/notion-formats/README.md`의 색인이 가리키는 영역별 문서에 있음. 형식을 바꿀 때는 그 문서를 먼저 고치고 Notion을 그다음에 바꿈

## 원천 규칙

| 대상 | 원천 |
|---|---|
| 규칙·절차 | engineering-playbook. Notion 컨벤션 DB는 이전 기록으로 보관 |
| 개발 작업의 Project·우선순위 | GitHub 이슈. Notion 개발 티켓에는 같은 값을 복사해 두고 스프린트 시작 때 PM이 대조함. 도중에 GitHub 값을 바꾼 사람은 같은 날 Notion 티켓도 고침(`conventions/issue-pr.md` "분류 방식") |
| Epic, Sprint, 개발이 아닌 티켓, 사람·역할 연결 | Notion |
| 장애 공개 기록 | 주관 이슈(engineering-playbook). Notion은 속성, 본문 사본, 비공개 기록 |
| 시크릿 | 비밀번호 관리자에만 둠(`org/access.md`). 어느 문서에도 적지 않음 |
| 자원 ID, IP, AWS 콘솔 링크 | 게스트 공유가 없는 비공개 Notion 페이지에만 적을 수 있음. 공개 저장소에는 계속 금지(`conventions/doc-writing.md`) |

## 기록 위치 표

- Notion 위치 칸은 Notion 실제 이름이며, 링크는 `https://www.notion.so/<페이지 ID>` 형식
- export에서 찾지 못한 페이지는 링크 대신 "(Notion에서 확인 필요)", ID를 찾지 못한 페이지는 "(링크 확인 필요)"로 표시
- 장애 기록 DB와 변경 이력 DB는 playbook 이름(`장애 기록`, `변경 이력`)을 씀

| 상황 | 원천 | Notion 위치(링크) | 만들 것 | 담당 역할 | 규칙 문서 |
|---|---|---|---|---|---|
| 새 스프린트 시작 | Notion | [Sprint 관리](https://www.notion.so/aff6710199ab837cb11d810f411eea75) | `Sprint Week N` 행(기간, 진행 상태, Planning Page 연결) | PM | `process/dev-cycle.md` "스프린트" |
| 스프린트 계획 회의 | Notion | [엔지니어링 회의 (Sprint 회의)](https://www.notion.so/c416710199ab82c39219011eccfda4ed) | `Sprint Week N Planning` 페이지(유형 Sprint Planning) | PM | `process/dev-cycle.md` "스프린트" |
| 스프린트 종료·회고 | Notion | [엔지니어링 회의 (Sprint 회의)](https://www.notion.so/c416710199ab82c39219011eccfda4ed) | `Sprint Week N 회고` 페이지(유형 Sprint 회고). 스프린트 보고와 상시 Epic 점검도 이 페이지에서 함 | PM(진행·기록) | `process/dev-cycle.md` "스프린트 회고" |
| 스프린트 도중 재계획 | Notion | [Sprint 관리](https://www.notion.so/aff6710199ab837cb11d810f411eea75)의 해당 Sprint 페이지 | `변경 기록` 표 한 줄 | PM | `process/dev-cycle.md` "스프린트 도중 재계획" |
| 새 목표·큰 작업 착수 | Notion | [EPIC 로드맵](https://www.notion.so/1716710199ab83f598ec8126c369c13a) | `[영역] 이름` Epic 행. 신규 개발은 `해야 할 일`로 초안을 먼저 만들고 PM(부재 시 PM 대리)이 요구사항 합의와 규모 분류를 보고 승인하면 `진행 중`. 개발 이슈 생성 시점은 규모별로 다름(`process/dev-cycle.md` "신규 개발과 프로젝트의 사전 문서") | PM | `process/dev-cycle.md` "신규 개발과 프로젝트의 사전 문서" |
| 사전 문서(규모별: 이슈 본문, 개편 계획서, 요구사항·WBS·기능 명세·개발(구축) 계획서) | 주 저장소 하나의 `docs/`가 정본이고 다른 저장소는 링크만 둠. 백엔드 기능 명세는 backend-docs. 외부 요구 합의(`요구사항` 유형)는 Notion 기획 문서 DB. Terraform WBS는 product-infra `docs/wbs/`, 디자인 시스템 WBS는 design-system `docs/wbs/`가 정본임. Notion 사본은 PM이 필요할 때 저장소 내용을 옮겨 갱신하며, 내용이 다르면 저장소가 맞음 | [Product Management 문서 (인수인계, 기획)](https://www.notion.so/3ab6710199ab8028bc0de97321df2863)의 [기획 문서](https://www.notion.so/3ab6710199ab80c49384c29ef66954b5) | 저장소 문서는 머리말 상태·기준일을 채우고, Notion `요구사항` 문서는 문서 유형·Epic·확정일·확정 역할 속성을 채움 | PM, 담당 Product Engineer | `process/dev-cycle.md` "신규 개발과 프로젝트의 사전 문서" |
| 개발 작업 1건 | GitHub 이슈(Project·우선순위) | [엔지니어링 (Ticket) 작업](https://www.notion.so/d556710199ab8258b1e001c54848eb03) 또는 [디자인 & FE (Ticket) 작업](https://www.notion.so/ad46710199ab8303b925012f8c010a5e)(해당 Sprint 안) | GitHub 이슈를 먼저 만든 뒤 티켓 행(Epic, Sprint, 이슈 링크, GitHub 값을 복사한 Project·우선순위) | Product Engineer | `conventions/issue-pr.md` "분류 방식", `process/dev-cycle.md` "티켓 생성과 배정" |
| 기획·운영·콘텐츠 작업 | Notion | [엔지니어링 (Ticket) 작업](https://www.notion.so/d556710199ab8258b1e001c54848eb03) | 티켓 행(Epic, Sprint, Project, 우선순위) | PM | `process/dev-cycle.md` "티켓 생성과 배정" |
| 디자인 작업 | Notion | [디자인 & FE (Ticket) 작업](https://www.notion.so/ad46710199ab8303b925012f8c010a5e) | 티켓 행과 Figma 파일 첨부. 디자인만 하는 티켓은 GitHub 이슈를 만들지 않고, 구현과 같은 이슈에서 디자인까지 하면 그 이슈를 링크함 | 해당 티켓 담당, PM | `process/dev-cycle.md` "작업 단위와 연결" |
| 운영진 요청 | Notion(티켓) | 팀 메신저 창구([확인 필요: 창구 이름]) 후 [엔지니어링 (Ticket) 작업](https://www.notion.so/d556710199ab8258b1e001c54848eb03) | 1영업일 안에 티켓 또는 거절 답변 | PM | `process/dev-cycle.md` "운영진 요청 접수" |
| Epic 하나 완료 | Notion | [엔지니어링 문서 (개발 문서 Only)](https://www.notion.so/d8a6710199ab836ab63981fb37ba6526)의 `엔지니어링 문서 (문서화)`([링크](https://www.notion.so/add6710199ab82868c8207b3e3ea347c)) | 설계·스펙·가이드 행(유형, 기능/프로젝트 = Epic). 유형 값은 문서, Infra, Data, 설계, API, 스펙, 제안, 설정 8종(복수 선택). 신규 행은 기능/프로젝트(Epic) 필수이며 기존에 비어 있는 행은 소급하지 않음. 등록 시점은 설계 확정 또는 Epic 완료 중 이른 때 | 담당 Product Engineer | `process/dev-cycle.md` "스프린트 회고" |
| 디자인 시스템 컴포넌트 추가 | Notion. 구현은 design-system 저장소 | [디자인 & FE (Ticket) 작업](https://www.notion.so/ad46710199ab8303b925012f8c010a5e), [디자인 문서](https://www.notion.so/b0e6710199ab8237afae818ba3ba24df) | 컴포넌트형 티켓과 `Components - 이름` 페이지(정본은 design-system 저장소이고 Notion에는 저장소 링크만 둠) | 해당 티켓 담당 | `products/design-system.md` |
| 화면 디자인 요청(인하우스·외주) | Notion | [디자인 문서](https://www.notion.so/b0e6710199ab8237afae818ba3ba24df) > [디자인 변경 요청 사항](https://www.notion.so/3a26710199ab800cb3ccea8caa88e19d) | `디자인 요청사항` 행(`인하우스` 또는 `외주` 템플릿). PM이 티켓을 만듦 | 요청자, PM | `conventions/notion-formats/product-design.md` |
| 디자인 시스템 값 변경·추가·삭제 요청 | GitHub | 없음 | design-system 저장소 이슈(결정 0010 41번) | 해당 티켓 담당, PM | `products/design-system.md` |
| 디자인 산출물(로고, Figma 원본) | 로고는 팀 클라우드 폴더, 원본 디자인은 Figma 팀 프로젝트(링크는 적지 않음, `conventions/doc-writing.md`) | [디자인 문서](https://www.notion.so/b0e6710199ab8237afae818ba3ba24df)의 `BOAZ 로고`, `피그마` 페이지 | 정본 위치 이름만 적음. 소유자는 PM이며 인수인계 때 Figma 편집 권한 이전을 확인함 | PM | `org/handover.md` |
| 파트·팀 회의 | Notion | [회의록 리스트](https://www.notion.so/18f6710199ab822aa235014980561268) | 행(Sprint 관리 연결, 회의 유형, 참석자). 결정 사항은 이슈로 옮김. FE 정기 회의는 두지 않고 스프린트 회의의 고정 안건 `FE·디자인`으로 다룸 | 회의 진행자 | `process/dev-cycle.md` "스프린트" |
| 장애 발생 | 주관 이슈(engineering-playbook) | [SRE & 장애대응](https://www.notion.so/4286710199ab80b1939fc509f08714f7) 아래 `장애 기록`(Notion 현재 이름: Incident (장애 목록), [링크](https://www.notion.so/4286710199ab80b1898df7e381446d39)) | 주관 이슈가 공개 원천. Notion은 속성, 본문 사본, 비공개 기록 영역 | 장애 대응 담당, PM | `process/incident.md` "Notion 장애 기록" |
| 장애 사후 조치 | 주관 이슈의 하위 이슈 | [엔지니어링 (Ticket) 작업](https://www.notion.so/d556710199ab8258b1e001c54848eb03), [디자인 & FE (Ticket) 작업](https://www.notion.so/ad46710199ab8303b925012f8c010a5e) | 파트별 티켓과 `장애 기록` 속성 연결 | 파트별 Product Engineer | `process/incident.md` "Notion 장애 기록" |
| 장애 사후 분석 | 주관 이슈 | `장애 기록` 페이지의 "비공개 기록" 영역([Incident (장애 목록)](https://www.notion.so/4286710199ab80b1898df7e381446d39)) | playbook 양식의 사후 분석 | PM | `process/incident.md` "Notion 장애 기록" |
| 운영 환경 변경(GitHub Actions 운영 배포 제외) | 변경 실행자의 기록 | `변경 이력`([SRE & 장애대응](https://www.notion.so/4286710199ab80b1939fc509f08714f7) 아래. Notion 현재 이름: Production 변경 관련기록, [링크](https://www.notion.so/4286710199ab80c2a809000b6aceb0ac)) | 한 줄 서술과 서비스, 실행 역할, 반영 시각, 유형, 처리, 확인 상태. 결과 기록의 원천은 PR이 없는 실행 작업이면 이슈 댓글이고 `변경 이력`은 한 줄 서술, 티켓 본문은 링크·요약 | 변경 실행자 | `process/incident.md` "Notion 변경 이력" |
| 운영 환경 읽기 전용 조사(경보 분석, 용량 검토) | 해당 GitHub 이슈 댓글 | 없음 | 조회 범위·통계·단위·변경 없음·실행 역할과 사실·`[추정]` 구분. 재사용할 조사만 product-infra `docs/records/`로 옮기고 원본 댓글에 링크 | 조사한 사람 | `process/dev-cycle.md` "읽기 전용 조사" |
| 관리 서비스 추가·Tier·SLO | Notion | [서비스 및 SLO](https://www.notion.so/4286710199ab802abf46fd79a4326b02)(위 변경 이력과 같은 SRE & 장애대응 아래) | 서비스 행(구분, 상태, Tier, 담당자) | PM, Infra 담당 | `process/incident.md` "Notion 서비스 목록" |
| 복구·운영 절차(비공개 상세) | Notion | [Runbook](https://www.notion.so/4286710199ab808c901edc1032928bf6) | Runbook 행. 사용 여부는 시즌 뒤(2026-12-26 이후) 정함 | Infra 담당 | `process/incident.md` |
| 계획된 운영 시험(경보, 부하) | GitHub 시험 이슈 | Notion `테스트` DB는 이전 기록(링크만 둠) | 시험 이슈 1건: 종류·등급, 시작·종료, 결과는 댓글 | 시험 담당 | `process/incident.md` "계획된 운영 시험" |
| 큰 작업의 완료 QA | GitHub 상위 이슈 댓글 | [QA 현황](https://www.notion.so/3a26710199ab801b883cf164a32307b9)은 이전 기록 | 확인 항목 표와 결과. 협력 팀·운영진·대표진 확인은 팀이 필요할 때 요청하고 결과를 모아 댓글로 올림(운영진 요청 창구로 접수하지 않음) | PM, 작성자가 아닌 확인자 | `process/dev-cycle.md` "큰 작업의 완료 QA" |
| 테스트·리서치 결과 문서 | Notion | `테스트, 리서치 문서 (자료 공유)` DB(링크 확인 필요) | 문서 행(유형 문서화, 개발 분야 Test). 설계·조사 산출물은 `엔지니어링 문서 (문서화)`에 둠 | 담당 Product Engineer | `conventions/notion-formats/test-qa.md` "테스트, 리서치 문서 (자료 공유) DB", `process/dev-cycle.md` "Notion 티켓 형식" |
| 모집 시즌 준비 | GitHub 시즌 이슈(정본은 playbook). 기획 문서 `28기 리크루팅`의 PDF는 이전 기록, 정본은 시즌 이슈 | 비공개 시즌 페이지(Notion에서 확인 필요). `Recruiting 시즌 체크리스트`는 [엔지니어링 문서 (문서화)](https://www.notion.so/add6710199ab82868c8207b3e3ea347c)의 사본(링크 확인 필요) | P0~P10 게이트 체크와 단계별 댓글(GitHub). 증빙·역할 연결(Notion) | PM | `process/recruiting-season.md` |
| 기수 교체 | GitHub 인수인계 이슈 | 인수인계 노트(Notion에서 확인 필요) | 7항목 노트 | 퇴임 PM, 신임 PM | `org/handover.md` "인수인계 노트" |
| 신규 합류 | `org/onboarding.md` 체크리스트 | [엔지니어링 (Ticket) 작업](https://www.notion.so/d556710199ab8258b1e001c54848eb03)(Project `온보딩`), [회의록 리스트](https://www.notion.so/18f6710199ab822aa235014980561268)의 `{파트} - 온보딩 N차` | 합류 첫날·첫 주 항목 | PM | `org/onboarding.md` |
| 웹사이트 데이터 업로드(아카이빙, 수료자후기) | Notion | [엔지니어링 (Ticket) 작업](https://www.notion.so/d556710199ab8258b1e001c54848eb03)의 `[운영]` 티켓, [Product Management DB](https://www.notion.so/3ab6710199ab800a9f28e092d95c889d) 가이드 | 정리 가이드 뒤 업로드 가이드 순서. 관리자 콘솔 콘텐츠 탭이 운영에 반영되면 Swagger 업로드 가이드는 이전 기록 | 운영 담당 | `process/dev-cycle.md` "티켓 생성과 배정" |
| 권한 요청·회수 | `org/access.md` | 팀 Notion 권한 보유자 목록(Notion에서 확인 필요), AWS 접근 목록(Notion에서 확인 필요) | 목록 갱신 | PM | `org/access.md`, `org/aws-access.md` |
| 규칙·컨벤션 변경 | engineering-playbook | Notion 아님. `컨벤션` DB([링크](https://www.notion.so/0af6710199ab8305a01881d861d98602))는 보관 | playbook PR. 필요하면 결정 기록 | PM | `README.md` "문서를 고치는 방법" |
| 환경 변수·시크릿 | 비밀번호 관리자 | Notion이 아님. 비밀번호 관리자 | 값은 어느 문서·이슈·PR에도 적지 않음 | PM | `org/access.md`, `conventions/doc-writing.md` |
| 대표진·운영지원팀 요구 수집 | Notion | [기획 문서](https://www.notion.so/3ab6710199ab80c49384c29ef66954b5) DB의 문서 유형 `요구사항`(PRD - TF의 대표진의 요구사항은 이전 기록) | 요구사항 목록 | PM | `process/dev-cycle.md` "신규 개발과 프로젝트의 사전 문서" |
| 외부 요구 합의(대표진, 운영지원팀) | Notion | [기획 문서](https://www.notion.so/3ab6710199ab80c49384c29ef66954b5) DB의 문서 유형 `요구사항` | 요구한 쪽(역할), 받은 날, 요구 요약, 합의 결과, 합의일(`확정일` 속성), 반영할 문서. 대표진의 디자인 요구도 이 유형 한 곳에 기록함 | PM | `org/pm-guide.md` "7. 상태 보고", `process/dev-cycle.md` "신규 개발과 프로젝트의 사전 문서" |
