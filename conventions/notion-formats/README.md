> 담당 역할: PM | Product Engineer
> 최종 검토일: 2026-12-02
> 적용 범위: 팀 Notion "26 & 27기 서비스운영팀" 아래의 모든 DB와 페이지 템플릿
> 상태: 확정(문서 전체의 상태. 개별 항목의 미확정은 "(제안)" 표기로 구분함)

# Notion 형식

팀 Notion의 DB 속성, 기본 보기, 페이지 템플릿을 정의한 문서 묶음. Notion이 바뀌거나 사라져도 이 문서만 보고 DB와 페이지 템플릿을 다시 만들 수 있게 하는 것이 목적. 어느 위치에 무엇을 만드는지는 `conventions/record-locations.md`, 근거는 `decisions/0010-notion-record-locations.md`

## 원칙

- 형식의 정본은 playbook. Notion 템플릿과 보기는 이 문서대로 만듦
- 형식을 바꿀 때는 playbook PR을 먼저 올리고 Notion을 그다음에 바꿈. Notion만 바뀌어 이 문서와 다르면 이 문서가 맞음
- 이미 다른 문서가 정의한 형식(Epic, 티켓, 장애 기록, 서비스 목록, 변경 이력, 기획 문서 속성)은 속성 정의를 다시 쓰지 않고 그 문서의 절을 가리킴. 이 묶음에는 그 형식의 기본 보기, 숨김 속성, 페이지 템플릿 원문만 둠
- 규칙 문서와 계산식·절 목록이 겹치면 이 묶음은 규칙 문서를 가리키고 다시 쓰지 않음. 페이지 템플릿 원문은 Notion에 붙여 넣을 수 있게 이 묶음에 한 벌 둠
- 공개 저장소이므로 실명, notion.so 외 URL, 자원 ID, 시크릿은 적지 않음. 링크는 `conventions/record-locations.md`에 있는 DB·목록 페이지 링크만 재사용함(`conventions/doc-writing.md`). Notion 표의 담당 칸에는 사람 멘션을 쓸 수 있고, 이 묶음에는 역할만 적음
- 문체와 날짜 표기는 `conventions/doc-writing.md`를 따름. 템플릿 원문 안의 `>` 인용문은 작성 안내이므로 채운 뒤 지움. 안내문 첫머리의 "(선택)"은 그 절을 필요할 때만 쓴다는 뜻이며 제목에는 넣지 않음

## 상태와 표기의 뜻

색인과 각 절의 상태 값은 아래 네 가지

| 상태 | 뜻 |
|---|---|
| 사용 중 | 지금 쓰는 형식. 새 행과 새 페이지는 이 문서대로 만듦 |
| 이전 기록 | 보관만 하고 새로 만들지 않음 |
| 신설 | Notion에 없어 이 묶음 또는 다른 playbook 문서가 새로 정의함 |
| 사용 여부 미정 | 쓸지 정하지 않음. 정하기 전에는 Notion에 새로 만들거나 값을 옮기지 않음 |

표기

| 표기 | 뜻 |
|---|---|
| 필수, 선택, 자동, 쓰지 않음 | 속성 표 "필수/선택" 칸의 값. 필수와 선택은 새 행·새 페이지를 만들 때의 기준이며 기존 행은 소급하지 않음. 자동은 Notion이 채우는 값. 쓰지 않음은 속성은 있으나 값을 넣지 않는 것 |
| 신규 | Notion에 아직 없어 새로 만드는 속성이나 값 |
| Notion 현재 이름 | Notion에 지금 있는 이름. 이 문서가 정한 이름과 다를 때만 적음 |
| (제안) | PM이 확정하기 전의 값이나 규칙. 확정하기 전에는 Notion에 적용하지 않고, 확정하면 표기를 지움 |
| 만드는 방법 | export로 알 수 없어 이 문서가 정의한 롤업·수식·보기의 설정. Notion 설정이 다르면 이 문서에 맞춰 고침 |
| 본문 자유 | 정해진 본문 양식이 없음. 구성은 권장일 뿐 |
| `[확인 필요: …]` | Notion export로 확인하지 못한 것. 각 파일 끝 "확인 필요" 표에 모음 |

보기는 "기본 보기" 표로 정의함. 열은 이름, 형식(표, 보드, 캘린더, 타임라인), 필터, 정렬, 그룹이며 표의 첫 행이 기본 보기

## 영역별 파일

| 파일 | 다루는 것 |
|---|---|
| [product-management.md](product-management.md) | EPIC 로드맵, Sprint 관리, 기획 문서 DB(요구사항 템플릿), Product Management DB, Product Backlog·PRD-TF, 회의록 DB |
| [engineering.md](engineering.md) | 엔지니어링 (Ticket) 작업, 엔지니어링 회의 (Sprint 회의)(Planning·회고 템플릿), 엔지니어링 문서 (문서화) DB, API 명세(BE) |
| [sre.md](sre.md) | SRE & 장애대응 상위 페이지, 장애 기록, 서비스 및 SLO, 변경 이력, Runbook |
| [product-design.md](product-design.md) | 디자인 & FE (Ticket) 작업 본문, 디자인 업무 흐름, 디자인 문서 DB, 컴포넌트·패턴 명세, 작업 정의서, 디자인 스펙, 디자인 변경 요청, 타 팀 협의, FE(디자인)팀 회의록, 웹 페이지 DS |
| [test-qa.md](test-qa.md) | QA 현황, 테스트 DB, 테스트 코드 명세서, 테스트·리서치 문서 DB, 리서치 프로젝트·인터뷰 |

## 형식 색인

| Notion 위치(DB·페이지) | 용도 | 형식 정의 파일·절 | 상태 |
|---|---|---|---|
| [EPIC 로드맵](https://www.notion.so/1716710199ab83f598ec8126c369c13a) | 목표·큰 작업(Epic) | 속성은 `process/dev-cycle.md` "Notion Epic 형식". 보기와 템플릿은 `product-management.md` "EPIC 로드맵" | 사용 중 |
| [Sprint 관리](https://www.notion.so/aff6710199ab837cb11d810f411eea75) | 스프린트(기간, 티켓 연결, 진행률) | `product-management.md` "Sprint 관리" | 사용 중 |
| [Product Management 문서 (인수인계, 기획)](https://www.notion.so/3ab6710199ab8028bc0de97321df2863) > [기획 문서](https://www.notion.so/3ab6710199ab80c49384c29ef66954b5) | 외부 요구 합의(`요구사항` 유형). 개발 기획 문서는 규모별로 저장소 `docs/`에 작성(유형별 상태는 `product-management.md` "기획 문서 DB") | 속성은 `process/dev-cycle.md` "신규 개발과 프로젝트의 사전 문서". 보기와 템플릿은 `product-management.md` "기획 문서 DB" | 사용 중 |
| [Product Management DB](https://www.notion.so/3ab6710199ab800a9f28e092d95c889d) | 웹사이트 데이터 정리·업로드 가이드 | `product-management.md` "Product Management DB" | 사용 중 |
| [PRD - TF](https://www.notion.so/3a26710199ab808ea341c8250686f431)(대표진의 요구사항, IA) | TF 시절 요구사항 수집 | `product-management.md` "Product Backlog와 PRD - TF" | 이전 기록 |
| EPIC 로드맵의 이전 템플릿 `프로덕트 스펙` | 이전 Epic 템플릿 | 새 템플릿 `Epic - 끝이 있는`, `Epic - 상시`로 대체. `product-management.md` "EPIC 로드맵" | 이전 기록 |
| Product Backlog | 애자일 참고 자료 | `product-management.md` "Product Backlog와 PRD - TF" | 이전 기록 |
| 조직 R&R 및 의사결정 권한 정의서 | 26&27기 Lead·PO·파트 PM 체계 | `org/roles-and-authority.md`, `decisions/0002` | 이전 기록 |
| [컨벤션](https://www.notion.so/0af6710199ab8305a01881d861d98602) DB | 이전 규칙 문서 | 규칙은 playbook이 원천 | 이전 기록 |
| [회의록](https://www.notion.so/18f6710199ab822aa235014980561268) > 회의록 리스트 | 파트·팀 회의. `회의 유형` 값 이관은 시즌 뒤 결정 | `product-management.md` "회의록 DB" | 사용 중 |
| [엔지니어링 (Ticket) 작업](https://www.notion.so/d556710199ab8258b1e001c54848eb03) | 엔지니어링·기획·운영 티켓 | 속성은 `process/dev-cycle.md` "Notion 티켓 형식". 보기와 본문은 `engineering.md` "엔지니어링 (Ticket) 작업" | 사용 중 |
| [엔지니어링 회의 (Sprint 회의)](https://www.notion.so/c416710199ab82c39219011eccfda4ed) | Sprint Planning과 Sprint 회고(스프린트 보고 포함) | `engineering.md` "엔지니어링 회의 (Sprint 회의) DB" | 사용 중 |
| [엔지니어링 문서 (개발 문서 Only)](https://www.notion.so/d8a6710199ab836ab63981fb37ba6526) > [엔지니어링 문서 (문서화)](https://www.notion.so/add6710199ab82868c8207b3e3ea347c) | Epic 완료 뒤 설계·스펙·가이드 | `engineering.md` "엔지니어링 문서 (문서화) DB" | 사용 중 |
| 엔지니어링 문서 > 기능 명세서(TF팀 백엔드 기능 명세서), API 레퍼런스 - 예시 | TF 시절 명세 표, Notion 샘플 | `engineering.md` "API 명세(BE)" | 이전 기록 |
| API 명세서 (BE) | TF 시절 API 명세 표 | `engineering.md` "API 명세(BE)" | 이전 기록 |
| 문서(BOAZ 웹 백엔드 온보딩, 웹사이트TF팀 백엔드 DB) | TF 시절 온보딩·백엔드 문서 | 새 형식은 `org/onboarding.md`, `engineering.md` "엔지니어링 문서 (문서화) DB" | 이전 기록 |
| [SRE & 장애대응](https://www.notion.so/4286710199ab80b1939fc509f08714f7) > [Incident (장애 목록)](https://www.notion.so/4286710199ab80b1898df7e381446d39)(playbook 이름 `장애 기록`) | 장애 1건당 페이지 1개 | 속성은 `process/incident.md` "Notion 장애 기록". 보기와 템플릿은 `sre.md` "장애 기록" | 사용 중 |
| SRE & 장애대응 > [서비스 및 SLO](https://www.notion.so/4286710199ab802abf46fd79a4326b02) | 관리 서비스 목록 | 속성은 `process/incident.md` "Notion 서비스 목록". 보기는 `sre.md` "서비스 및 SLO" | 사용 중 |
| SRE & 장애대응 > [Production 변경 관련기록](https://www.notion.so/4286710199ab80c2a809000b6aceb0ac)(playbook 이름 `변경 이력`) | 운영 환경 변경 기록 | 속성은 `process/incident.md` "Notion 변경 이력". 보기는 `sre.md` "변경 이력" | 사용 중 |
| SRE & 장애대응 > Production 변경 이력 | 같은 폴더의 이전 변경 기록 DB(샘플 행만 있음) | 새 기록은 위 `변경 이력`에 씀. `sre.md` "변경 이력" | 이전 기록 |
| SRE & 장애대응 > [Runbook](https://www.notion.so/4286710199ab808c901edc1032928bf6) | 복구·운영 절차 | `sre.md` "Runbook" | 사용 여부 미정(시즌 뒤 결정) |
| 인수인계 노트(만들 예정) | 기수 교체 | `org/handover.md` "인수인계 노트" | 신설 |
| [디자인 & FE (Ticket) 작업](https://www.notion.so/ad46710199ab8303b925012f8c010a5e) | FE·디자인·디자인 시스템 티켓 | 속성은 `process/dev-cycle.md` "Notion 티켓 형식". 보기와 본문은 `product-design.md` "디자인 & FE (Ticket) 작업" | 사용 중 |
| [디자인 문서](https://www.notion.so/b0e6710199ab8237afae818ba3ba24df) | 디자인 시스템 명세, 스펙, 제안 | `product-design.md` "디자인 문서 DB" | 사용 중 |
| 디자인 문서 > `Components - 이름` | 컴포넌트 명세로 가는 링크 페이지(정본은 design-system 저장소) | `product-design.md` "컴포넌트 명세" | 사용 중 |
| 디자인 문서 > `Components - 이름`의 Notion 사본(11절 명세) | 이전에 만든 컴포넌트 명세 사본 | `product-design.md` "컴포넌트 명세", "이전 기록 형식" | 이전 기록 |
| 디자인 문서 > `Patterns - 이름` | 패턴 명세로 가는 링크 페이지(정본은 design-system 저장소) | `product-design.md` "패턴 명세" | 사용 중 |
| 디자인 문서 > `Components - 이름`·`Patterns - 이름`의 Notion 사본(컴포넌트 16, 패턴 4), Foundations·Inventory·Assets·Audit 사본, 작업 정의서 6건, Design System 구축 WBS | 이전에 만든 사본. 정본은 design-system 저장소 | `product-design.md` "컴포넌트 명세", "작업 정의서" | 이전 기록 |
| 디자인 문서 > 디자인 스펙 | Notion 기본 제품 스펙 템플릿 | `product-design.md` "디자인 스펙" | 이전 기록(숨김, 결정 0010 42번) |
| 디자인 문서 > [디자인 변경 요청 사항](https://www.notion.so/3a26710199ab800cb3ccea8caa88e19d) > 디자인 요청사항 | 화면 디자인 요청(인하우스·외주 템플릿) | `product-design.md` "디자인 변경 요청 DB" | 사용 중(결정 0010 41번) |
| 디자인 문서 > [디자인 변경 요청 사항](https://www.notion.so/3a26710199ab800cb3ccea8caa88e19d) > 디자인 시스템 변경 추가 삭제 | 디자인 시스템 값 변경·추가 요청 | `product-design.md` "디자인 변경 요청 DB" | 이전 기록(값 변경은 design-system 저장소 이슈, 결정 0010 41번) |
| 디자인 문서 > 타 팀 간 협의 내용 | 타 팀과 협의한 내용 | `product-design.md` "타 팀 간 협의 내용" | 사용 중 |
| 디자인 문서 > 인터렉션 세부사항, 피그마, BOAZ 로고 | TF 디자인팀 자료 | 정해진 양식 없음. 작성 규칙은 `conventions/doc-writing.md` | 사용 중 |
| 디자인 문서 > 무드 보드, 디자인 브리프(인하우스), 크리에이티브 브리프(아웃소싱), 디자인 RFC | TF 디자인팀 양식 | `product-design.md` "디자인 양식 처리". 브리프 2종은 `디자인 요청사항` 템플릿으로 옮김 | 이전 기록(숨김, 결정 0010 42번) |
| frontend_admin 코드 스타일 Notion 사본 | 코드 스타일 변경 안내 | 정본은 frontend_admin 저장소 `docs/04-code-style.md` | 이전 기록 |
| FE(디자인)팀 회의록 > 서비스운영팀 - FE 회의록 | 회의록 리스트의 FE 회의 보기. 새 회의는 스프린트 회의의 고정 안건 `FE·디자인` | `product-design.md` "FE(디자인)팀 회의록" | 이전 기록 |
| FE(디자인)팀 회의록 > Website Design - TF 회의록 | TF 디자인팀 회의 | `product-design.md` "FE(디자인)팀 회의록" | 이전 기록 |
| 웹 페이지 DS(참고 페이지, Primitive Token, Semantic Token) | 디자인 토큰 초안 | `product-design.md` "웹 페이지 DS" | 사용 여부 미정(작성 중, 추후 반영) |
| [QA 현황](https://www.notion.so/3a26710199ab801b883cf164a32307b9)(1차, 2차, 3차, 28기 서류평가 페이지 QA) | 회차별 QA 표 | `test-qa.md` "QA 현황" | 이전 기록 |
| 테스트(Alarm Test, Spring Test, 부하 테스트와 하위 K6 설정 가능한 값, 일반 테스트, Example Templete) | 시험 기록과 가이드 | `test-qa.md` "테스트 DB" | 이전 기록 |
| 테스트 코드 명세서 | TF 시절 테스트 명세 표 | `test-qa.md` "테스트 코드 명세서" | 이전 기록 |
| 테스트, 리서치 문서 (자료 공유) DB(링크 확인 필요) | 테스트·리서치 문서 보관 | `test-qa.md` "테스트, 리서치 문서 (자료 공유) DB" | 사용 중 |
| 리서치 프로젝트, 인터뷰 | Notion 샘플(행은 모두 삭제 대상, DB는 남김) | `test-qa.md` "리서치 프로젝트와 인터뷰" | 이전 기록 |
