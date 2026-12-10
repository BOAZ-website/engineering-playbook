> 담당 역할: PM
> 최종 검토일: 2026-12-10
> 적용 범위: BOAZ-website 조직의 모든 저장소와 팀 Notion
> 상태: 확정

# 0010 Notion 기록 위치 표와 운영 실제에 맞춘 규칙 정리

결정 기록 형식은 MADR을 차용함

## 상태

| 항목 | 값 |
|---|---|
| 상태 | 채택(33번, 40번 관리자 부분은 대체됨 → 0017. 3번 복사 방식, 7번, 18번 '이전 기록' 부분은 대체됨 → 0021) |
| 결정일 | 2026-12-01 |
| 결정자(역할) | PM |
| 의견을 준 역할 | 없음 |

- 관련 이슈: #137(#139를 합침)

## 배경

- 팀 Notion과 playbook을 대조한 결과, 기록 위치 이름과 규칙이 Notion 실제 운영과 어긋난 곳이 있었음(DB 이름, 티켓의 Project·우선순위 처리, 스프린트 회의 이름과 주기, 티켓 "분야"의 뜻)
- playbook이 Notion 페이지를 이름으로만 가리켜 상황별 기록 위치를 한 번에 찾을 수 없었음

## 선택지

| 선택지 | 내용 | 장점 | 단점 | 채택 | 탈락 사유 |
|---|---|---|---|---|---|
| A | 규칙만 고치고 Notion 링크는 계속 금지 | 공개 저장소 규칙 변경 없음 | 위치를 찾으려면 Notion 검색이 필요함 | 아니오 | 기록 위치 표의 효용이 줄어듦 |
| B | 팀 Notion 페이지 링크 허용 + 기록 위치 표를 `conventions/`에 신설 + 규칙을 Notion 실제에 맞춤 | 위치를 한 표에서 찾고 규칙과 운영이 일치함 | 링크가 깨지면 갱신해야 함 | 예 | 해당 없음 |

- 이전에 시도한 것: 없음

## 결정

- 팀 Notion 페이지 링크를 playbook에 적을 수 있게 하고, 상황별 기록 위치를 `conventions/record-locations.md` 한 표에 모으며, Notion 개발 티켓의 Project·우선순위, 스프린트 회의와 회고, 티켓 "분야"를 아래 내용으로 정한다

1. (0018로 대체됨, 2026-12-06: 팀 Notion은 링크하지 않고 이름으로만 가리킴) 팀 Notion 링크 허용: 전제는 워크스페이스가 웹 게시를 할 수 없다는 점이며, 이 전제가 바뀌면 다시 검토함. Google Drive, Figma, AWS 콘솔, Discord 링크는 계속 금지. 링크는 DB·목록 페이지만 적고 비공개 기록이 든 개별 페이지는 이름으로 가리킴
2. 기록 위치 표의 정본은 `conventions/record-locations.md`. 규칙·절차의 원천은 playbook, 개발 작업의 Project·우선순위 원천은 GitHub 이슈, Epic·Sprint·비개발 티켓·사람·역할 연결의 원천은 Notion, 장애 공개 기록의 원천은 주관 이슈, 시크릿은 비밀번호 관리자에만 둠
3. Notion 개발 티켓에는 GitHub 이슈의 Project·우선순위를 그대로 복사해 둠. 스프린트를 시작할 때 PM이 대조하고, 값이 다르면 원천인 GitHub 값으로 고침. 스프린트 도중 GitHub 값을 바꾼 사람은 같은 날 Notion 티켓도 고침
4. 서비스운영팀 Sprint는 2주 단위이고, 정기 회의는 스프린트 회의로 2주마다 같은 날 Sprint Planning과 Sprint 회고를 함. 기록은 Notion "엔지니어링 회의 (Sprint 회의)" DB에 회의 1건당 페이지 1개(유형 Sprint Planning 또는 Sprint 회고)로 남기고, 스프린트 자체(기간, 티켓 연결, 진행률)는 "Sprint 관리" DB가 관리함
5. 티켓의 "분야"는 작업이 어떤 분야인지 구별하는 값이며 담당 영역이나 담당자를 뜻하지 않음. 담당은 엔지니어가 돌아가며 맡음(0002와 같음)
6. Notion Epic 형식: Epic 속성의 필수 값과 끝이 있는 Epic·`[상시]` Epic의 본문 절을 `process/dev-cycle.md` "Notion Epic 형식"에 둠. 진행 상태는 해야 할 일, 진행 중, 완료, 중단. 임팩트, 리소스, 리소스/임팩트 지표는 쓰지 않고 숨기며, 선행·후속 작업과 보고 대상은 남김. 주 분야는 현재 Notion 이름 "담당 파트"와 같은 속성임
7. 기획 문서 DB 속성과 문서 유형별 구성: 새 문서부터 문서 유형, Epic, 확정일, 확정 역할 속성을 적용하고 기존 문서는 소급하지 않음. 유형별 필수 절은 `process/dev-cycle.md` "신규 개발과 프로젝트의 사전 문서"에 둠. 외부 요구(대표진, 운영지원팀)의 합의는 "요구사항" 유형 문서에 기록함
8. 운영진 계정: 관리자 콘솔·API 운영진 계정의 발급과 회수는 서비스운영팀이 맡고, 운영지원팀이 반기마다 명단을 주면 그 명단으로 회수를 점검함(요청은 PM 승인, 비밀번호는 비밀번호 관리자로 전달)
9. 대표진 리뷰 기준: 사용자·운영진 업무 흐름, 개인정보, 시즌 일정에 영향을 주는 Epic만 대표진 리뷰 대상으로 함(`org/pm-guide.md` "7. 상태 보고")
10. GitHub 조직 2단계 인증(2FA): 조직 설정으로 강제하지 않음. 켜면 2FA가 없는 멤버가 조직에서 빠지고 기수마다 설정 안내·확인 절차가 필요해 운영 부담이 큼. 개인 계정 2FA는 권장. 다만 조직 Owner와 `master` 팀은 룰셋·배포 설정을 바꾸거나 룰셋을 우회할 수 있으므로, 권한을 주거나 넘기기 전과 기수 교체 때 개인 2FA를 확인함(`org/access.md`)
11. 동결의 뜻: 동결은 인프라(Terraform) apply 금지만 뜻함. 앱 개발과 배포는 동결과 별개이며 배포 금지 기간 규칙을 따름. 정의는 `products/infra.md` "동결" 한 곳에 둠
12. season-down 시점과 순서: season-down은 서류 모집 마감 직후에 함. 순서는 예상된 경보 공지와 `main` 머지 중지, CDN 원본 복귀와 배포 완료 확인, 수동으로 만든 시즌 전용 경보 삭제(ALB 삭제 전, 시즌 전용 경보만), ALB 삭제이며 전환 중에는 Terraform apply를 하지 않음(`process/recruiting-season.md` TF-12)
13. 28기 서류 평가 앱 배포: 서류 평가 앱은 관리자 콘솔 버킷 루트에 올려 관리자 도메인으로 서비스하고, 서류 평가 기간(~2026-12-25)에는 관리자 콘솔을 그 버킷에 배포하지 않음. 루트를 덮어쓰기 전에 백업함(`process/release.md` "저장소별 환경")
14. apply 실행 주체: apply 권한자 2명 이상(PM 포함 가능)이 실행하고 실행과 확인은 다른 사람이 함. 보호 자원 변경은 PM 사전 승인(`products/infra.md`, `org/pm-guide.md`)
15. 티켓 운영 보강: 담당자가 여럿이면 맨 앞이 책임자, 도중 재계획 조건에 담당자 과부하 이관(PM 결정) 추가, 의사결정 티켓의 5줄 기록, 중단 티켓의 사유·재개 조건 기재(`process/dev-cycle.md`)
16. 자동 AI 리뷰는 승인 수에 포함하지 않고 사람 승인 1명 이상을 요구함(`conventions/code-review.md`)
17. 기록만 바꾸는 PR(apply 결과 기록, 상태 갱신)은 따로 올리지 않고 다음 문서 PR에 함께 올림(`products/infra.md` "문서 반영 시점", `process/incident.md`)
18. Terraform 이전 WBS의 정본은 product-infra 저장소 `docs/wbs/`이며 Notion WBS 기획 문서는 이전 기록으로 저장소 링크로 대체함(`products/infra.md`, `conventions/record-locations.md`, `process/dev-cycle.md`)
19. dev 환경이 없는 신규 앱은 가짜 데이터·시험 계정만 쓰고, 실제 사용 시작 전에 다시 배포하고, 쓰기 확인에 운영 시험 등급 규칙을 적용하고, PM이 승인하면 큰 작업 완료 QA를 운영 배포 뒤에 할 수 있음(`process/dev-cycle.md` "큰 작업의 완료 QA")
20. 우선순위 긴급(Urgent) 예시에 "서류 평가 불가(평가 기간 평가 앱 사용 불가)"를 추가함(`conventions/issue-pr.md` "분류 기준", `org/pm-guide.md`)
21. 배포 금지 기간에 장애가 아닌 필수 기능 변경은 PM 승인, 사유 기록, PR 본문의 "장애 아님"과 필요한 이유 명시를 조건으로 hotfix 경로로 배포할 수 있고 장애 주관 이슈는 만들지 않음(`process/release.md`)
22. 스프린트(14일)보다 긴 티켓은 설계·합의 티켓만 허용하고 이월할 때마다 `비고`에 사유와 남은 단계를 적음. 그 밖의 티켓은 스프린트 안에 끝나도록 나눔(`process/dev-cycle.md`)
23. 비공개 Notion 티켓·문서에는 자원 ID, IP, AWS 콘솔 링크를 적을 수 있음. 시크릿 값과 개인정보는 금지하고 게스트 공유가 없는 페이지에만 적으며 공개 저장소에는 계속 금지함(`conventions/doc-writing.md`, `conventions/record-locations.md`)
24. Notion 형식의 정본은 playbook(`conventions/notion-formats/README.md` 색인과 영역별 파일). 형식 변경은 playbook PR 먼저, Notion은 그 뒤
25. 스프린트 회고의 진행과 기록은 PM이 맡음. Product Engineer 순번제 기록은 하지 않음(`process/dev-cycle.md` "스프린트 회고")
26. 스프린트 회고에서 각자 한 일을 사람별로(그 스프린트 Ticket 기준) 공유함. 지표는 팀 단위로만 집계하고, 공유는 진행 상황을 맞추는 용도이며 평가에 쓰지 않음(`conventions/notion-formats/engineering.md` "Sprint 회고 템플릿")
27. 리스크는 각 페이지(Planning "리스크·장애 요소", Epic "위험과 미결")에 적고 RAID 표는 만들지 않음. 팀 전체 리스크는 PM이 스프린트 회고의 보고에서 짚음(`org/pm-guide.md` "8. 리스크 관리")
28. 스프린트 보고는 스프린트 회고의 보고 절에서 함. 별도 보고 페이지나 DB는 두지 않음(`org/pm-guide.md` "7. 상태 보고")
29. 상시 Epic 점검은 스프린트 회고마다 PM이 함(`process/dev-cycle.md` "Notion Epic 형식")
30. 컴포넌트 명세는 Notion에 사본을 만들지 않고 design-system 저장소 링크만 둠. 이전에 만든 11절 사본 형식은 이전 기록으로 절 이름만 남김(`conventions/notion-formats/product-design.md` "컴포넌트 명세")
31. Epic 종료 회고는 Epic 담당이 마지막 스프린트 회고 전에 초안을 쓰고, 회고에서는 5분만 확인함(`process/dev-cycle.md` "Epic 종료 회고")
32. 디자인 시스템 WBS의 정본은 design-system 저장소 `docs/wbs/`. Notion 작업 정의서와 Design System 구축 WBS는 이전 기록 사본으로 둠. 저장소 쪽 "Notion 기준" 문구를 바꾸는 일은 후속(`products/design-system.md`, `conventions/notion-formats/product-design.md`, `conventions/record-locations.md`)
33. design-system `admin/` 폴더(빈 구조)에는 내용을 채우지 않음. 관리자 콘솔도 `home/` 토큰(패키지의 `home/tailwind-theme.css`(`@boaz/design-system/home/tailwind-theme.css`) 등)을 쓰고 관리자 전용 값은 앱의 `theme.css`에 둠. `admin/` 범위는 관리자 콘솔 오픈 뒤 결정(`products/design-system.md`, `products/admin.md`, `contracts/design-system-versioning.md`). **0017로 대체됨(2026-12-06)**: 공통은 `core/` 글꼴뿐이고 관리자 값·조각은 확정 전까지 `frontend_admin`이 정함
34. "디자인 담당"이라는 역할을 따로 정의하지 않음. 표기는 "해당 티켓 담당"으로 통일하고 0002 체계(PM과 Product Engineer)를 유지함(`conventions/record-locations.md`)
35. 디자인 & FE 진행 상태에 값(시안, 리뷰, 확정)을 추가하지 않음. 디자인 단계는 `conventions/notion-formats/product-design.md` "디자인 업무 흐름"과 티켓 `비고`로 표시함
36. 구현과 같은 GitHub 이슈에서 디자인까지 하는 티켓은 그 이슈를 링크하고 Issue `Feat`로 적음. 디자인만 하는 티켓은 Issue와 Github Issue를 비움(`process/dev-cycle.md` "작업 단위와 연결", "Notion 티켓 형식")
37. FE 정기 회의는 없애고 스프린트 회의의 고정 안건 `FE·디자인`으로 다룸. 비정기 FE 회의만 회의록 DB에 기록함(`conventions/notion-formats/engineering.md` "Sprint Planning 템플릿", `conventions/notion-formats/product-management.md` "회의록 DB")
38. www 코드 스타일의 정본은 지금은 위치만 `conventions/repos.md`에 적고, 시즌이 끝난 뒤 frontend 저장소로 옮김(`products/website.md`)
39. 디자인 변경 가운데 `decisions/`에 결정 기록을 남기는 것은 호환되지 않는 변경, 즉 토큰이나 컴포넌트 이름의 삭제·변경뿐임. 그 밖은 저장소 이슈·PR 본문과 명세·WBS 결정 줄에 기록함(`contracts/design-system-versioning.md`)
40. 접근성 최소 기준 5줄(본문 대비 4.5:1 이상, 포커스 표시 3:1 이상·2px 이상, 색 단독 구분 금지, 오류 표시, `prefers-reduced-motion` 존중)을 `products/website.md`와 `products/admin.md`에 둠. 구체적인 값의 정본은 design-system 저장소. 관리자 값의 정본 부분은 0017로 대체됨(2026-12-06)
41. 디자인 변경 요청의 접수 입구를 요청 종류로 나눔. 토큰·컴포넌트 값 변경은 design-system 저장소 이슈로 받고, 화면 디자인 요청은 Notion `디자인 요청사항`으로 받아 PM이 티켓을 만듦. `디자인 시스템 변경 추가 삭제` DB는 이전 기록으로 둠(`conventions/notion-formats/product-design.md` "디자인 변경 요청 DB", `products/design-system.md` "디자인 변경 요청 흐름")
42. 채운 행이 없던 디자인 양식 5종 가운데 디자인 브리프(인하우스)와 크리에이티브 브리프(아웃소싱)는 `디자인 요청사항`의 `인하우스`, `외주` 템플릿으로 옮기고, 디자인 RFC, 디자인 스펙, 무드 보드는 숨김. 양식별 처리와 이유는 `conventions/notion-formats/product-design.md` "디자인 양식 처리"
43. QA 요청·판정 서식 표는 만들지 않음. 큰 작업 완료 QA의 결과 기록에 제안(결함 아님) 목록과 처리 여부를 한 줄로 더하고, 발견 사항은 먼저 결함 여부를 판정해 결함이면 `[Fix]`로 등록함(`process/dev-cycle.md` "큰 작업의 완료 QA")
44. 협력 팀(디자인, 기획)과 운영진·대표진의 확인은 팀이 필요할 때 요청하고 결과를 모아 상위 이슈 댓글로 올림. 요청 때 확인할 역할·항목, 수집 담당, 회신 기한을 정하고, 기한까지 회신이 없으면 "미검증"으로 적으며 필수 항목이면 PM이 판정을 보류함. 운영진 요청 창구로 접수하는 흐름이 아님(`process/dev-cycle.md` "협력 팀 확인", `conventions/record-locations.md`)
45. QA 캡처·보고서 원본은 게스트 공유 없는 비공개 Notion(해당 티켓·페이지)에 두고 댓글에는 파일 이름, 요약, 결함 이슈 링크만 적음. 캡처는 지원자·계정 정보가 없을 때만 이슈에 첨부함(`process/dev-cycle.md` "협력 팀 확인")
46. 29기 관리자 콘솔 서류 평가 탭은 dev(없으면 로컬)에서 역할별 쓰기 QA 뒤 배포하고, "dev 환경이 없는 신규 앱" 예외를 적용하지 않음. 운영 쓰기 확인이 필요하면 평가 기능을 끈 채 배포한 뒤 별도 시험 이슈로 하고 PM이 사용 개시를 판정함(`process/dev-cycle.md`, `products/admin.md`, `process/recruiting-season.md`)
47. 테스트·리서치 결과 문서는 `테스트, 리서치 문서 (자료 공유)` DB에 둠. 설계·조사 산출물의 엔지니어링 문서 DB 원칙에 대한 예외임(`process/dev-cycle.md` "Notion 티켓 형식", `conventions/record-locations.md`, `conventions/notion-formats/test-qa.md`)
48. 리서치 프로젝트·인터뷰 DB는 이전 기록(샘플)로 유지하고 행은 모두 삭제 대상, DB는 남김(`conventions/notion-formats/test-qa.md` "리서치 프로젝트와 인터뷰", `conventions/notion-formats/README.md`)
49. dev 환경이 없는 신규 앱 예외에서 운영 선배포 승인과 실제 사용 개시를 구분함. 출시 차단 결함이 해소된 수정본을 재확인할 때까지 실제 사용자의 접근·쓰기를 막고 PM이 사용 개시를 승인해 상위 이슈 댓글에 남김(`process/dev-cycle.md` "큰 작업의 완료 QA")
50. 이전 QA의 열린 결함은 이전 기록으로 돌리기 전에 한 번 대조해 기존 이슈에 연결하거나 `[Fix]` 이슈로 옮기고 담당·기한을 적음. 제안은 보류 사유만 남김(`process/dev-cycle.md` "큰 작업의 완료 QA")
51. 평가 기간(~2026-12-25)의 관리자 콘솔 배포 금지에 예외를 두지 않음. 평가 앱 문제는 장애 경로로 다룸(`process/release.md` "저장소별 환경")
52. 시크릿 유출 대응의 폐기·재발급과 교체는 동결 예외이며 `process/incident.md` "시크릿 유출" 절차를 따름(`products/infra.md` "보호 리소스 규칙")

## 근거

- 이름과 링크를 함께 적으면 새로 합류한 팀원이 검색 없이 기록 위치를 찾음. 워크스페이스가 웹 게시를 할 수 없으면 링크가 공개되어도 권한 없는 사람은 열 수 없음
- Project·우선순위를 복사하고 대조하면 Notion에서 필터와 보기가 되고, 원천이 하나라 불일치는 대조 때 원천 쪽으로 정리됨
- 실제 운영 값(스프린트 회의 DB, 2주 주기, 분야 값)에 규칙을 맞추면 규칙과 운영이 어긋나 지적받는 일이 없어짐
- 같은 PR의 부수 정리: 개발 티켓 `완료`의 실제 Notion 상태 값 명시(엔지니어링 `작업 완료`, 디자인 & FE `완료`), 장애 타임라인 구분 값 `배경`·`대응` 추가, Notion Epic 우선순위 3단계(`1 - 높음`, `2 - 중간`, `3 - 낮음`)와 이슈 Priority 4단계의 분리 운영, 협력 팀 QA 결과를 상위 이슈 댓글에 모음(요청·수집·정리 방식은 44번)
- 0007 미결 "회고 기록 순번제" 해소: 25번이 회고 진행·기록을 PM으로 정하고 순번제를 하지 않기로 함
- 32~40번 요약: 디자인 시스템 WBS 정본(32), `admin/` 미작성(33, 0017로 대체), 디자인 담당 역할 미정의(34), 디자인 상태 값 미추가(35), 디자인 티켓 이슈 연결(36), FE 회의의 스프린트 회의 통합(37), www 코드 스타일 위치(38), 디자인 변경의 결정 기록 조건(39), 접근성 최소 기준(40, 관리자 정본 부분은 0017로 대체)
- 41~42번 요약: 값 변경은 버전 규칙이 원천이라 저장소 이슈로, 화면 요청은 GitHub를 쓰지 않는 요청자가 있어 Notion으로 받음(41). 자체 디자인 팀 요청과 외주가 예정되어 브리프 2종만 요청 템플릿으로 살리고, 나머지 3종은 저장소 이슈·명세·Figma가 역할을 대신해 숨김(42)
- 43~50번 요약: 서식 표를 늘리지 않고 결함 판정과 제안 목록으로 처리하며(43), 협력 팀 확인은 팀이 요청·수집하고 기한 초과는 미검증으로 보고(44), 증빙 원본은 비공개 Notion에 두고(45), 29기 평가 탭은 신규 앱 예외 없이 dev에서 검증하고(46), 테스트·리서치 문서 위치와 샘플 DB를 현행에 맞추고(47, 48), 선배포와 사용 개시를 구분하며(49) 이전 QA의 열린 결함을 이슈로 옮김(50)
- 51~52번 요약: 평가 앱이 관리자 콘솔 버킷 루트를 쓰므로 평가 기간에는 예외 없이 콘솔 배포를 막고 문제는 장애 경로로 처리하며(51), 시크릿 유출은 미루면 피해가 커지므로 동결 중에도 교체하되 2인 확인·이력 기록 규칙은 유지함(52)
- 24~31번 요약: Notion 형식의 정본을 playbook으로 두고(24), 스프린트 회고의 진행·기록, 각자 한 일 공유, 리스크 기록, 스프린트 보고, 상시 Epic 점검, Epic 종료 회고를 회고 한 곳에서 처리하며(25~29, 31), 컴포넌트 명세는 저장소 링크만 둠(30)

## 후속

| 항목 | 담당 | 기한 | 완료 조건 |
|---|---|---|---|
| backend PR 템플릿 체크 항목 추가("프론트 타입 재생성 필요", `contracts/api.md`) | 백엔드 담당 | 시즌 뒤(2026-12-26 이후) | 템플릿에 항목 존재 |
| Notion에서 확인 필요로 표시된 페이지(비공개 시즌 페이지, 권한 보유자 목록, AWS 접근 목록, 인수인계 노트)의 실제 이름 또는 신설 여부 확인. 운영진 요청 창구 이름 기재 | PM | 2026-12-20(서류 평가 시작 전) | 표에 실제 이름이 들어가거나 만들 예정 표시가 사라짐(링크는 넣지 않음, 0018) |

- 되돌림 조건: 워크스페이스가 웹 게시를 할 수 있게 되면 링크 허용을 재검토함

## 미결

| 질문 | 결정 필요 주체 | 필요 시점 |
|---|---|---|
| 장애 기준 수치(판정표, 복구 한도, 마감 연장 72시간, 가용성 99.5%)와 시즌 중 기준(시즌 원복 기준, "접수 불가" 정의와 누적 기록, 접수 중 배포 금지 때의 종료 조건, 502/504 경보 심각도와 공지 시점)을 확정함 | PM | 시즌 뒤. 별도 결정 기록으로 올림 |
| 개인정보처리방침: 방침 내용과 실제 처리 방식(암호화 범위, 보관 기간, 자동 수집 정보)의 일치 점검 항목, 방침·동의 문구의 확정 주체, 개인정보 보호책임자 교체의 인수인계 항목 | PM, 대표진 | 시즌 뒤 |
| repo-rule-keeper 되돌리기 담당·대체 담당 지정과 되돌리기 연습 규정을 둘지 | PM | 시즌 뒤 |
| 회의록 `회의 유형` 값 이관과 Runbook DB 사용 여부(Notion 형식의 "사용 여부 미정" 절) | PM | 시즌 뒤(2026-12-26 이후) |
| 상시 Sprint 속성의 정의(상시 Epic을 어느 스프린트에 연결하는지) | PM | `process/dev-cycle.md` "Notion Epic 형식"을 적용하기 전 |
| Epic 진행 상태 값 통일(해야 할 일, 진행 중, 완료, 중단) 적용 | PM | Epic 소급 입력 시작 전 |
