> 담당 역할: PM | Product Engineer
> 최종 검토일: 2026-12-27
> 적용 범위: 팀 Notion "26 & 27기 서비스운영팀" 아래의 모든 DB와 페이지 템플릿
> 상태: 확정(문서 전체의 상태. 개별 항목의 미확정은 "(제안)" 표기로 구분한다)

# Notion 형식

팀 Notion의 DB 속성, 기본 보기, 페이지 템플릿을 정의한 문서 묶음이다. Notion이 바뀌거나 사라져도 이 문서만 보고 DB와 페이지 템플릿을 다시 만드는 것이 목적이다. 어느 위치에 무엇을 만드는지는 `conventions/record-locations.md`에, 근거는 `decisions/0010-notion-record-locations.md`에 있다.

## 원칙

- 형식의 정본은 playbook이다. Notion 템플릿과 보기는 이 문서대로 만든다.
- 형식을 바꿀 때는 playbook PR을 먼저 올리고 Notion을 그다음에 바꾼다. Notion만 바뀌어 이 문서와 다르면 이 문서가 맞다.
- 이미 다른 문서가 정의한 형식(Epic, 티켓, 장애 기록, 서비스 목록, 변경 이력)은 속성 정의를 다시 쓰지 않고 그 문서의 절을 가리킨다. 이 묶음에는 그 형식의 기본 보기, 숨김 속성, 페이지 템플릿 원문만 둔다.
- 규칙 문서와 계산식·절 목록이 겹치면 이 묶음은 규칙 문서를 가리키고 다시 쓰지 않는다. 페이지 템플릿 원문은 Notion에 붙여 넣을 수 있게 이 묶음에 한 벌 둔다.
- 공개 저장소이므로 실명, URL(Notion 링크 포함), 자원 ID, 시크릿은 적지 않는다. Notion은 `conventions/record-locations.md`의 Notion 이름으로 가리킨다(결정 0018).
  - Notion 표의 담당 칸에는 사람 멘션을 쓸 수 있다.
  - 이 묶음에는 역할만 적는다.
- 문체와 날짜 표기는 `conventions/doc-writing.md`를 따른다.
- 템플릿 원문 안의 `>` 인용문은 작성 안내이므로 채운 뒤 지운다.
- 안내문 첫머리의 "(선택)"은 그 절을 필요할 때만 쓴다는 뜻이며 제목에는 넣지 않는다.

## 상태와 표기의 뜻

색인과 각 절의 상태 값은 아래 네 가지다.

| 상태 | 뜻 |
|---|---|
| 사용 중 | 지금 쓰는 형식이다. 새 행과 새 페이지는 이 문서대로 만든다 |
| 이전 기록 | 보관만 하고 새로 만들지 않는다 |
| 신설 | Notion에 없어 이 묶음 또는 다른 playbook 문서가 새로 정의한다 |
| 사용 여부 미정 | 쓸지 정하지 않았다. 정하기 전에는 Notion에 새로 만들거나 값을 옮기지 않는다 |

표기

| 표기 | 뜻 |
|---|---|
| 필수, 선택, 자동, 쓰지 않음 | 속성 표 "필수/선택" 칸의 값이다. 필수와 선택은 새 행·새 페이지를 만들 때의 기준이며 기존 행은 소급하지 않는다. 자동은 Notion이 채우는 값이다. 쓰지 않음은 속성은 있으나 값을 넣지 않는다는 뜻이다 |
| 신규 | Notion에 아직 없어 새로 만드는 속성이나 값 |
| Notion 현재 이름 | Notion에 지금 있는 이름이다. 이 문서가 정한 이름과 다를 때만 적는다 |
| (제안) | PM이 확정하기 전의 값이나 규칙이다. 확정하기 전에는 Notion에 적용하지 않고 확정하면 표기를 지운다 |
| 만드는 방법 | export로 알 수 없어 이 문서가 정의한 롤업·수식·보기의 설정이다. Notion 설정이 다르면 이 문서에 맞춰 고친다 |
| 본문 자유 | 정해진 본문 양식이 없다. 구성은 권장일 뿐이다 |
| `[확인 필요: …]` | Notion export로 확인하지 못한 항목이다. 각 파일 끝 "확인 필요" 표에 모은다 |

보기는 "기본 보기" 표로 정의한다. 열은 이름, 형식(표, 보드, 갤러리, 캘린더, 타임라인), 필터, 정렬, 그룹이며 표의 첫 행이 기본 보기다.

## 문서 DB 공통 속성

기획 문서 DB, 엔지니어링 문서 (문서화) DB, 디자인 문서 DB는 아래 속성을 같은 이름·같은 옵션으로 쓴다.

- 이 절이 정의의 유일한 위치이며 다른 문서는 이 절을 가리키기만 한다.
- 티켓 DB의 `분야`는 이 절의 `분야`와 별개 속성이며 값은 `process/dev-cycle.md` "Notion 티켓 형식"을 따른다.
- 같은 이름의 값은 같은 뜻으로 쓴다.

| 속성 | 형식 | 필수/선택 | 값 |
|---|---|---|---|
| 제목 | 제목 | 필수 | 보관 사본은 `[보관] ` 접두어 |
| 유형 (종류) | 단일 선택 | 필수 | 요구사항, 기획, 정책, 설계, 명세, 결정, 절차, 가이드, 제안 & 조사, 참고 |
| 분야 | 단일 선택 | 필수 | BE, FE, Infra, Design System, Design, PM, 공통 |
| Epic | 관계(EPIC 로드맵) | Epic에서 나온 신규 행은 필수. 정책·가이드·`[보관]` 행은 비워도 된다 | |
| Project | 관계(Projects DB) | 선택 | 연결하는 행의 이름이 GitHub 조직 Project 필드 옵션과 같다 |
| 비고 | 텍스트 | 선택 | 이관 예정 등. `상태` 속성은 쓰지 않는다 |

엔지니어링 문서 (문서화) DB의 `Project 진행 List` 속성은 `Project`로 이름을 바꾼다.

### 유형 정의

| 유형 | 뜻 |
|---|---|
| 요구사항 | 외부 요구 합의 |
| 기획 | 범위·일정을 정한 문서(WBS·계획서 사본, 작업 정의서) |
| 정책 | 팀 규칙(정본은 playbook) |
| 설계 | 구조·흐름·데이터 모델 |
| 명세 | 동작·값·인터페이스의 기준 사양(API, 기능 명세, 컴포넌트, 토큰) |
| 결정 | 결정 요약(정본은 `decisions/` 또는 저장소) |
| 절차 | 순서대로 실행하는 단계 |
| 가이드 | 사용법·설정·체크리스트 |
| 제안 & 조사 | 결정 전 제안, 현황 조사, 점검 |
| 참고 | 자료·샘플·기타 |

### DB별 허용 유형

옵션은 세 DB 모두 10개를 두고 허용 여부는 이 표의 규칙으로 정한다.

| DB | 쓰는 유형 | 쓰지 않는 유형 |
|---|---|---|
| 엔지니어링 문서 (문서화) | 기획(`[보관]`만), 설계, 명세, 결정, 절차, 가이드, 제안 & 조사, 참고 | 요구사항, 정책(기획 문서 DB에 둔다) |
| 기획 문서 | 요구사항, 기획, 정책, 결정, 절차, 가이드, 제안 & 조사, 참고 | 설계, 명세(엔지니어링·디자인 문서 DB에 둔다) |
| 디자인 문서 | 기획, 설계, 명세, 결정, 가이드, 제안 & 조사, 참고 | 요구사항(기획 문서 DB에 둔다), 정책, 절차 |

### 옛 유형 매핑

옛 유형은 이전 기록이며 아래 표대로 한 번 옮긴다. 다중 선택이던 행은 첫 성격 값 하나를 고른다.

| DB | 옛 유형 | 새 값 |
|---|---|---|
| 기획 문서 | 요구사항 | 유형 요구사항 |
| | 기타 | 유형은 내용대로(자료·샘플은 참고) |
| 엔지니어링 문서 | 문서, 설정 | 유형 가이드 |
| | 설계 | 유형 설계 |
| | 스펙 | 유형 명세 |
| | API | 유형 명세, 분야 BE |
| | 제안 | 유형 제안 & 조사 |
| | Infra | 분야 Infra, 유형은 내용대로 |
| | Data | 분야 BE, 유형은 내용대로 |
| 디자인 문서 | 명세서 | 유형 명세 |
| | 스펙 | 유형 명세(Audit는 제안 & 조사) |
| | 제안 | 작업 정의서는 기획, 규칙 제안은 제안 & 조사 |
| | 업데이트 | 유형 참고(코드 스타일 사본은 `[보관]`) |

### 정본과 보관

- 정본은 규칙·절차가 playbook, 개발 기획과 설계가 주 저장소 `docs/`(비공개이거나 특정 저장소에 속하지 않는 설계는 엔지니어링 문서 DB, 결정 0044), 백엔드 명세가 backend-docs, 디자인 시스템이 design-system이다.
- 저장소로 옮긴 Notion 문서는 지우지 않고 아래대로 처리한다.
  - 제목에 `[보관]`을 붙인다.
  - 본문 맨 위에 "정본은 <저장소> <경로>"를 적는다.
  - 페이지를 잠근다.
  - 갱신하지 않으며 새 사본을 만들지 않는다.
- 예외: 디자인 시스템 그림 문서에는 위 보관 처리(`[보관]` 표시, 잠금, 갱신 금지)를 적용하지 않는다(`product-design.md` "컴포넌트 명세"·"패턴 명세", 결정 0034).
- 보관 위치는 backend-docs·product-infra 문서가 엔지니어링 문서 DB, playbook 문서가 기획 문서 DB, design-system 문서가 디자인 문서 DB다.
- 기획 문서 DB에는 외부 요구 합의, 비개발 기획(콘텐츠·운영), 운영 가이드, playbook 문서의 `[보관]` 사본을 둔다.
  - 노션의 `정책` 행은 `[보관]` 사본이거나 playbook PR 전의 초안이다.
  - 팀을 구속하는 정책의 정본은 playbook이다.
  - 개발 기획 문서(WBS·기능 명세·계획서)는 Notion에 새로 쓰지 않는다.
- 테스트, 리서치 문서 DB는 이 공통 체계 밖이며 `test-qa.md`를 따른다(결정 0010).

### Project 값 관리

- Notion `Project` 관계의 대상 Projects DB 행 제목은 GitHub 조직 Project 필드 옵션과 글자까지 같다.
- 값을 추가하거나 종료할 때 GitHub 옵션과 Projects DB 행을 함께 만들거나 종료로 표시한다. 행은 지우거나 이름을 바꾸지 않는다.
- 개발 티켓은 GitHub 값과 같은 이름의 행을 연결하며 스프린트 시작 때 PM이 대조한다.
- 티켓 DB는 DB마다 관계 전환 검증이 끝날 때까지 기존 선택 속성 `Project`에 같은 이름의 값을 적는다.
- 관계로 전환하는 순서
  1. 기존 선택 속성을 `Project (구)`로 이름을 바꿔 남긴다.
  2. 값을 관계로 옮긴다.
  3. 행마다 대조한다. 개발 티켓은 GitHub 값, 그 밖의 티켓은 `Project (구)` 값과 비교한다.
  4. 대조가 끝난 뒤 입력 절차와 보기를 관계로 바꾼다.

## 영역별 파일

| 파일 | 다루는 것 |
|---|---|
| [product-management.md](product-management.md) | EPIC 로드맵, Sprint 관리, 기획 문서 DB(요구사항 템플릿), Product Backlog·PRD-TF, Product Management DB(이전 기록), 회의록 DB |
| [engineering.md](engineering.md) | 엔지니어링 (Ticket) 작업, 엔지니어링 회의 (Sprint 회의)(Planning·회고 템플릿), 엔지니어링 문서 (문서화) DB, API 명세(BE) |
| [sre.md](sre.md) | SRE & 장애대응 상위 페이지, 장애 기록, 서비스 및 SLO, 변경 이력, Runbook |
| [product-design.md](product-design.md) | 디자인 & FE (Ticket) 작업 본문, 디자인 업무 흐름, 디자인 문서 DB, 컴포넌트·패턴 명세, 작업 정의서, 디자인 스펙, 디자인 변경 요청, 타 팀 협의, FE(디자인)팀 회의록, 웹 페이지 DS |
| [test-qa.md](test-qa.md) | QA 현황, 테스트 DB, 테스트 코드 명세서, 테스트·리서치 문서 DB, 리서치 프로젝트·인터뷰 |

## 형식 색인

| Notion 위치(DB·페이지) | 용도 | 형식 정의 파일·절 | 상태 |
|---|---|---|---|
| EPIC 로드맵 | 목표·큰 작업(Epic) | 속성은 `process/dev-cycle.md` "Notion Epic 형식". 보기와 템플릿은 `product-management.md` "EPIC 로드맵" | 사용 중 |
| Sprint 관리 | 스프린트(기간, 티켓 연결, 진행률) | `product-management.md` "Sprint 관리" | 사용 중 |
| Product Management 문서 (인수인계, 기획) > 기획 문서 | 외부 요구 합의, 비개발 기획, 운영 가이드(웹사이트 데이터 정리·업로드 가이드 포함), playbook 문서의 `[보관]` 사본. 개발 기획 문서는 규모별로 저장소 `docs/`에 작성한다 | 속성은 이 문서 "문서 DB 공통 속성". 보기와 템플릿은 `product-management.md` "기획 문서 DB" | 사용 중 |
| Product Management DB | 웹사이트 데이터 정리·업로드 가이드(기획 문서 DB로 이관) | `product-management.md` "Product Management DB" | 이전 기록 |
| PRD - TF(대표진의 요구사항, IA) | TF 시절 요구사항 수집 | `product-management.md` "Product Backlog와 PRD - TF" | 이전 기록 |
| EPIC 로드맵의 이전 템플릿 `프로덕트 스펙` | 이전 Epic 템플릿 | 새 템플릿 `Epic - 끝이 있는`, `Epic - 상시`로 대체한다. `product-management.md` "EPIC 로드맵" | 이전 기록 |
| Product Backlog | 애자일 참고 자료 | `product-management.md` "Product Backlog와 PRD - TF" | 이전 기록 |
| 조직 R&R 및 의사결정 권한 정의서 | 26&27기 Lead·PO·파트 PM 체계 | `org/roles-and-authority.md`, `decisions/0002` | 이전 기록 |
| 컨벤션 DB | 이전 규칙 문서 | 규칙은 playbook이 원천 | 이전 기록 |
| 회의록 > 회의록 리스트 | 파트·팀 회의. `회의 유형` 값 이관은 시즌 뒤 결정 | `product-management.md` "회의록 DB" | 사용 중 |
| 엔지니어링 (Ticket) 작업 | 엔지니어링·기획·운영 티켓 | 속성은 `process/dev-cycle.md` "Notion 티켓 형식". 보기와 본문은 `engineering.md` "엔지니어링 (Ticket) 작업" | 사용 중 |
| 엔지니어링 회의 (Sprint 회의) | Sprint Planning과 Sprint 회고(스프린트 보고 포함) | `engineering.md` "엔지니어링 회의 (Sprint 회의) DB" | 사용 중 |
| 엔지니어링 문서 (개발 문서 Only) > 엔지니어링 문서 (문서화) | Epic 완료 뒤 설계·명세·가이드와 backend-docs·product-infra 문서의 `[보관]` 사본 | `engineering.md` "엔지니어링 문서 (문서화) DB" | 사용 중 |
| 엔지니어링 문서 > 기능 명세서(TF팀 백엔드 기능 명세서), API 레퍼런스 - 예시 | TF 시절 명세 표, Notion 샘플 | `engineering.md` "API 명세(BE)" | 이전 기록 |
| API 명세서 (BE) | TF 시절 API 명세 표 | `engineering.md` "API 명세(BE)" | 이전 기록 |
| 문서(BOAZ 웹 백엔드 온보딩, 웹사이트TF팀 백엔드 DB) | TF 시절 온보딩·백엔드 문서 | 새 형식은 `org/onboarding.md`, `engineering.md` "엔지니어링 문서 (문서화) DB" | 이전 기록 |
| SRE & 장애대응 > Incident (장애 목록)(playbook 이름 `장애 기록`) | 장애 1건당 페이지 1개 | 속성은 `process/incident.md` "Notion 장애 기록". 보기와 템플릿은 `sre.md` "장애 기록" | 사용 중 |
| SRE & 장애대응 > 서비스 및 SLO | 관리 서비스 목록 | 속성은 `process/incident.md` "Notion 서비스 목록". 보기는 `sre.md` "서비스 및 SLO" | 사용 중 |
| SRE & 장애대응 > Production 변경 관련기록(playbook 이름 `변경 이력`) | 운영 환경 변경 기록 | 속성은 `process/incident.md` "Notion 변경 이력". 보기는 `sre.md` "변경 이력" | 사용 중 |
| SRE & 장애대응 > Production 변경 이력 | 같은 폴더의 이전 변경 기록 DB(샘플 행만 있다) | 새 기록은 위 `변경 이력`에 쓴다. `sre.md` "변경 이력" | 이전 기록 |
| SRE & 장애대응 > Runbook | 복구·운영 절차 | `sre.md` "Runbook" | 사용 여부 미정(시즌 뒤 결정) |
| 인수인계 노트(만들 예정) | 기수 교체 | `org/handover.md` "인수인계 노트" | 신설 |
| 디자인 & FE (Ticket) 작업 | FE·디자인·디자인 시스템 티켓 | 속성은 `process/dev-cycle.md` "Notion 티켓 형식". 보기와 본문은 `product-design.md` "디자인 & FE (Ticket) 작업" | 사용 중 |
| 디자인 문서 | 디자인 시스템 명세, 제안, design-system 문서의 `[보관]` 사본 | `product-design.md` "디자인 문서 DB" | 사용 중 |
| 디자인 문서 > `Components - 이름`·`Foundations - 이름`·`Assets - 이름`·`Audit - 이름` | 디자인 시스템 그림 문서(Audit은 그림이 없으며 정본은 design-system 저장소다) | `product-design.md` "컴포넌트 명세" | 사용 중 |
| 디자인 문서 > `Patterns - 이름` | 패턴 그림 문서(정본은 design-system 저장소) | `product-design.md` "패턴 명세" | 사용 중 |
| 디자인 문서 > 작업 정의서 6건, Design System 구축 WBS | 이전에 만든 사본. 정본은 design-system 저장소 | `product-design.md` "작업 정의서" | 이전 기록 |
| 디자인 문서 > 디자인 스펙 | Notion 기본 제품 스펙 템플릿 | `product-design.md` "디자인 스펙" | 이전 기록(숨김, 결정 0010 42번) |
| 디자인 문서 > 디자인 변경 요청 사항 > 디자인 요청사항 | 화면 디자인 요청(인하우스·외주 템플릿) | `product-design.md` "디자인 변경 요청 DB" | 사용 중(결정 0010 41번) |
| 디자인 문서 > 디자인 변경 요청 사항 > 디자인 시스템 변경 추가 삭제 | 디자인 시스템 값 변경·추가 요청 | `product-design.md` "디자인 변경 요청 DB" | 이전 기록(값 변경은 design-system 저장소 이슈, 결정 0010 41번) |
| 디자인 문서 > 타 팀 간 협의 내용 | 타 팀과 협의한 내용 | `product-design.md` "타 팀 간 협의 내용" | 사용 중 |
| 디자인 문서 > 인터렉션 세부사항, 피그마, BOAZ 로고 | TF 디자인팀 자료 | 정해진 양식이 없다. 작성 규칙은 `conventions/doc-writing.md` | 사용 중 |
| 디자인 문서 > 무드 보드, 디자인 브리프(인하우스), 크리에이티브 브리프(아웃소싱), 디자인 RFC | TF 디자인팀 양식 | `product-design.md` "디자인 양식 처리". 브리프 2종은 `디자인 요청사항` 템플릿으로 옮겼다 | 이전 기록(숨김, 결정 0010 42번) |
| frontend_admin 코드 스타일 Notion 사본 | 코드 스타일 변경 안내 | 정본은 frontend_admin 저장소 `docs/04-code-style.md` | 이전 기록 |
| FE(디자인)팀 회의록 > 서비스운영팀 - FE 회의록 | 회의록 리스트의 FE 회의 보기. 새 회의는 스프린트 회의의 고정 안건 `FE·디자인` | `product-design.md` "FE(디자인)팀 회의록" | 이전 기록 |
| FE(디자인)팀 회의록 > Website Design - TF 회의록 | TF 디자인팀 회의 | `product-design.md` "FE(디자인)팀 회의록" | 이전 기록 |
| 웹 페이지 DS(참고 페이지, Primitive Token, Semantic Token) | 디자인 토큰 초안 | `product-design.md` "웹 페이지 DS" | 사용 여부 미정(작성 중, 추후 반영) |
| QA 현황(1차, 2차, 3차, 28기 서류평가 페이지 QA) | 회차별 QA 표 | `test-qa.md` "QA 현황" | 이전 기록 |
| 테스트(Alarm Test, Spring Test, 부하 테스트와 하위 K6 설정 가능한 값, 일반 테스트, Example Templete) | 시험 기록과 가이드 | `test-qa.md` "테스트 DB" | 이전 기록 |
| 테스트 코드 명세서 | TF 시절 테스트 명세 표 | `test-qa.md` "테스트 코드 명세서" | 이전 기록 |
| 테스트, 리서치 문서 (자료 공유) DB | 테스트·리서치 문서 보관 | `test-qa.md` "테스트, 리서치 문서 (자료 공유) DB" | 사용 중 |
| 리서치 프로젝트, 인터뷰 | Notion 샘플(행은 모두 삭제 대상이며 DB는 남긴다) | `test-qa.md` "리서치 프로젝트와 인터뷰" | 이전 기록 |
