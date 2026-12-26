> 담당 역할: PM | Product Engineer
> 최종 검토일: 2026-12-26
> 적용 범위: BOAZ-website 조직의 모든 저장소
> 상태: 확정

# 이슈·PR 공통 규칙

이슈와 PR을 만들고, 머지하고, 닫을 때 모든 저장소에 같이 적용하는 규칙. 브랜치·커밋 원칙은 `conventions/git.md`, 머지·승인 조건은 `conventions/code-review.md`, 저장소마다 다른 값은 `conventions/repos.md`

## 제목과 이슈 연결

### 제목

| 항목 | 규칙 |
|---|---|
| 형식 | 모든 저장소의 PR·이슈 제목은 `[Type] 내용` |
| Type | 9종: `Feat`, `Fix`, `Hotfix`, `Docs`, `Refactor`, `Style`, `Test`, `Release`, `Chore`(작업 종류 라벨 9종과 같음, "라벨"). 이슈 제목에 한해 `Incident` 추가(engineering-playbook 이슈 전용, 장애 주관 이슈에 씀). PR 제목에 한해 `Deps` 추가(Dependabot 의존성 업데이트 PR이 씀, 라벨 `📦 DEPENDENCIES`) |
| 영역 | Type 뒤에 영역 표기를 허용. 예: `[Feat] [서류 평가] 내용` |
| 예 | `[Feat] 로그인 API 구현` |
| 본문 | 저장소 PR 템플릿의 섹션 이름과 순서 유지("템플릿") |
| 검사 | 재사용 워크플로 repo-rule-keeper의 검사 항목. 필수 검사는 커밋 상태 `repo-rule-keeper`이며, 대상이 기본 브랜치가 아니면 이름이 `repo-rule-keeper (<대상>)`("PR 검사 `repo-rule-keeper`") |

- 이유: 제목 형식을 맞춰 두면 어느 저장소에서든 목록만 보고 변경 종류를 알 수 있고, 라벨·Type 자동 지정이 제목의 `[Type]`에 의존함
- 이전 type을 9종으로 정리함: `ci`·`build`는 Chore, `perf`는 Refactor, `revert`는 Chore로 씀. `hotfix`는 커밋 type이 아니라 PR 제목에만 씀
- 커밋 type은 결정 0022의 11종으로 통일하고, 이슈 번호 필수 여부와 훅 유무는 저장소별로 유지함(`conventions/repos.md`, `decisions/0005-title-type-unification.md`, `decisions/0022-commit-type-unification.md`)

### PR 제목과 이슈 연결

- PR 하나 = 이슈 하나. 항상 PR 본문(템플릿의 이슈 줄)에 `Closes #번호`를 1개만 씀
- `Closes #번호`를 쓰면 PR 화면 Development에 이슈가 자동으로 연결되고, 머지하면 이슈가 자동으로 닫힘. 손으로 연결하지 않음
- 하위 이슈(Sub-issue)로 나눈 작업은 기본적으로 하위 이슈마다 PR 하나를 올리고, PR마다 하위 이슈 하나를 `Closes`로 닫음
  - 상위 이슈는 이 PR에 연결하지 않음
  - 하위 이슈가 모두 닫히고, 머지 뒤 확인을 포함한 상위 이슈 체크리스트가 끝나면 상위 이슈를 닫음(`tools/new-issue.sh -p 상위번호`, "체크리스트 완료와 머지·종료")
- "PR 단위 판단" 표의 묶음 조건을 모두 만족하면 상위 이슈를 `Closes`하는 PR 하나로 묶을 수 있음. 묶어도 `Closes`는 1개(repo-rule-keeper 검사 그대로)
- 저장소를 넘는 작업은 저장소마다 이슈를 만들고, 상위 이슈로 묶음. 상위 이슈는 다른 저장소여도 됨(`tools/new-issue.sh -p 저장소#번호`)
- `Refs #번호`는 쓰지 않음. Development에 연결되지 않아 PR과 이슈의 관계를 보드에서 찾을 수 없음. 예외: 릴리스(`dev` → `main`)와 hotfix PR은 `Closes`를 0~1개 허용함(보통 연결하지 않음. 장애 hotfix가 봇 승인을 받으려면 `[Hotfix]` 이슈 1개를 연결함, `conventions/code-review.md` "장애 hotfix PR")
- 키워드는 `Closes`, `Fixes`, `Resolves`. 대소문자는 구분하지 않고 콜론을 써도 됨
- `Closes`는 같은 저장소 이슈만 씀
  - 다른 저장소 이슈는 이슈 댓글·편집 때 PR 재검사가 되지 않아 검사가 실패 처리함. 예: `Closes BOAZ-website/frontend#209`
- 키워드는 PR 본문이나 커밋 메시지에서만 동작함. PR 댓글에서는 동작하지 않음. PR을 올린 뒤 본문을 고쳐도 연결됨
- 키워드는 PR 대상이 저장소 기본 브랜치일 때만 동작함
  - 기능 PR은 기본 브랜치로 보냄
  - 앞 PR 위에 쌓아 올린 PR은 앞 PR 머지 뒤 대상이 기본 브랜치로 바뀌므로 그때부터 동작함(`process/repo-rule-keeper.md` 3절 "앞 PR 위에 쌓아 올린 PR")
  - 기본 브랜치 목록은 `conventions/repos.md`

### PR 단위 판단

PM 결정(2026-12-02, `decisions/0016-bundled-pr-and-review-notice.md`). 하위 이슈로 나눈 작업도 규모를 보고 PR 단위를 고름. 한 줄이라도 왼쪽(하위 이슈마다 PR)에 해당하면 하위 이슈마다 PR을 올림. 애매하면 리뷰어에게 물어 정함

| 기준 | 하위 이슈마다 PR | 상위 이슈 PR 하나로 묶음 |
|---|---|---|
| 저장소 | 다름(묶을 수 없음) | 모두 같음 |
| 합친 변경량 | 400줄 초과(자동 생성 파일 제외, `conventions/code-review.md` "작은 PR" 기준) | 400줄 이하 |
| 하위 작업 수 | 6개 이상 | 2~5개 |
| 리뷰어 | 하위 작업마다 다름 | 같은 리뷰어가 볼 수 있음 |
| 배포·되돌리기 | 따로 배포·되돌려야 함(코드 기능, DB 마이그레이션, Terraform) | 함께 반영해도 됨(문서, 문구, 설정 값) |
| 머지 뒤 확인 | 있음 | 없음 |
| 끝나는 시점 | 다름 | 같은 스프린트에 함께 끝남 |

- 예외: 문서만 바꾸는 묶음(playbook 등)은 400줄을 넘어도 묶을 수 있음. 400줄은 권장 기준이므로 PR 본문 "주요 변경 사항"을 하위 이슈별로 나누고 넘은 이유를 적음
- 묶음 PR은 커밋을 하위 이슈별로 나눠 두면 부분 되돌리기가 쉬움

묶을 때의 절차

- 처음부터 작은 작업이면 하위 이슈를 만들지 않고 이슈 하나의 체크리스트로 적음(권장)
- 이미 하위 이슈가 있으면 상위 이슈 체크리스트에 `- [ ] #번호 내용`으로 하위 이슈를 모두 적음. repo-rule-keeper가 상위 이슈 체크리스트만 보기 때문임
- 하위 이슈 번호는 커밋 끝 `(#번호)`로만 쓰고 `Closes`·`Fixes` 키워드는 쓰지 않음. 브랜치·커밋은 상위 이슈 번호 기준
- 리뷰어는 승인 전에 상위 이슈의 실제 하위 이슈 목록(이슈 화면 Sub-issues)을 체크리스트와 대조하고, 하위 이슈마다 본문 체크리스트가 모두 체크됐는지 확인함
- 머지 뒤 PR 작성자가 하위 이슈를 completed로 직접 닫고 `#PR번호에 묶어 완료(상위 #번호)` 댓글을 남김
  - 작성자가 권한이나 부재 때문에 닫지 못하면 리뷰어가 닫음
  - 둘 다 못 하면 PM(부재 시 PM 대리)에게 알림
- 머지 뒤 확인 항목(배포 뒤 동작 확인 등)이 있는 상위 이슈는 PR로 닫지 않으므로 묶지 않음
- 하위 이슈가 하나라도 끝나지 않았으면 상위 이슈를 `Closes`하는 묶음 PR을 올리지 않음. 상위 이슈가 닫힌 뒤 열린 하위 이슈가 남지 않게 하기 위함
  - 끝난 하위 이슈마다 PR을 올리거나, 남은 하위 이슈를 PR 전에 다른 상위 이슈로 옮기고 체크리스트에서 지운 뒤 묶음
  - 옮길 때는 담당자를 지정하고 `-p`로 다시 연결함
- 이미 하위 이슈별 PR이 열려 있으면 상위 이슈 브랜치를 새로 만들어 합치고 새 PR을 올림
  - 새 PR은 `Closes` 상위 1개를 쓰고, 참고에 기존 PR 링크를 적음
  - 기존 PR은 `통합: #새PR로 묶음` 댓글과 함께 닫음
  - 기존 승인은 넘어오지 않으므로 새 PR에서 다시 리뷰받음
- Notion Ticket: PR을 묶었는지와 관계없이 이슈 구조로 정함. 2단계면 상위 이슈 1개 = Ticket 1개(하위 이슈마다 만들지 않음)이고, 최상위·중간·하위 3단계면 최상위 바로 아래 이슈마다 Ticket 1개(최상위 이슈에는 만들지 않음). 이슈 링크 칸에는 그 Ticket에 속한 이슈를 모두 적음(`process/dev-cycle.md` "작업 단위와 연결")

## 분류 방식

| 무엇을 나누나 | 어디에 기록 | 값 | 필수 |
|---|---|---|---|
| 작업 유형 | 이슈 Type(조직 이슈 유형) | `Feature`(기능 추가), `Bug`(오류 수정), `Task`(문서·설정·운영 작업). 기준은 "분류 기준" | 이슈 작성자 필수 |
| 프로젝트 | 조직 Project "BOAZ-website project"의 Project 필드 | 홈페이지 운영 & 유지보수, 관리자 페이지 개발, Product Management, 온보딩, Terraform Migration, SRE & 장애 대응, Design System 구축, 서비스운영팀 업무 | 이슈 작성자 필수 |
| 우선순위 | 조직 이슈 필드 Priority(이슈 사이드바 "Fields") | `Urgent`·`High`·`Medium`·`Low`(Notion의 긴급·높음·중간·낮음과 차례로 대응함). 기준은 "분류 기준" | 이슈 작성자 필수 |
| 작업 종류 | 작업 종류 라벨(공통 9종, engineering-playbook 이슈는 `🚨 INCIDENT` 추가) | 아래 "라벨" | 이슈 작성자 필수, PR은 제목에서 자동 |
| 기능 영역 | 저장소 기능 라벨 | 저장소가 정함(예: backend의 `auth`, `recruitment`) | 선택 |

- 이유: 한 프로젝트가 여러 저장소에 걸침. 예: 관리자 페이지 개발 = frontend_admin, backend, backend-docs. 저장소별 라벨로는 저장소마다 같은 라벨을 맞춰야 하고 한 곳에서 빠뜨리면 필터에서 빠지므로, 프로젝트는 조직 Project 필드 한 곳에서 정의함
- Project 필드 값은 Notion Projects DB의 행 제목과 글자까지 같은 이름을 씀. 값을 추가·종료할 때 GitHub 옵션과 Projects DB 행을 함께 바꿈(`conventions/notion-formats/README.md` "Project 값 관리")
- 조직 이슈 필드 중 Start date, Target date, Effort와 보드의 Size·Estimate·Iteration 필드는 쓰지 않음. 관리할 값이 늘어나 누락만 생기므로 Priority 하나만 씀
- 개발 작업(코드·설정 변경)은 GitHub 이슈를 먼저 만들고 Notion 티켓을 만듦
  - 예외: Dependabot 취약점(보안 업데이트) PR은 GitHub 이슈와 Notion 티켓을 만들거나 갱신하지 않음. PR이 처리 대상임(`conventions/repos.md` "보안 설정")
  - Project·우선순위의 원천은 GitHub 이슈
  - Notion 티켓에는 Epic·Sprint와 이슈 링크를 적음
  - Project는 GitHub 값과 같은 이름의 Projects DB 행을 연결함. 관계 전환 전에는 `conventions/notion-formats/README.md` "Project 값 관리"를 따름
  - 우선순위는 GitHub 값을 그대로 복사해 둠
- 개발이 아닌 작업(기획, 디자인, 콘텐츠, 운영진 업무)은 Notion 티켓만 만듦. 원천은 Notion
- 두 값이 다르면 원천 쪽 값으로 다른 쪽을 고침. 스프린트 시작 때 PM이 대조함
- 스프린트 도중 GitHub 이슈의 Project·Priority를 바꾼 사람은 연결된 Notion 티켓도 같은 날 고침
- 이유: 개발 작업은 AI로 GitHub 이슈부터 만드는 경우가 많아, 이슈를 만들 때 값을 정하면 입력이 한 번으로 끝남. 계획(Epic·Sprint)은 Notion에서 운영함

저장소 기본값(먼저 확인). 기본값이 있으면 그 값을 쓰고, 아래 판정 표 1~6은 기본값이 없는 저장소와 예외 판정에 씀

| 저장소 | 기본값 |
|---|---|
| frontend | 홈페이지 운영 & 유지보수 |
| frontend_admin, frontend_recruiting_admin | 관리자 페이지 개발 |
| design system 저장소 | Design System 구축 |
| product-infra | Terraform Migration(Phase 5 인수 판정 OPS-07 뒤에는 SRE & 장애 대응) |
| backend, backend-docs, engineering-playbook | 없음(판정 표로 판정) |

판정 순서(위에서부터 먼저 맞는 것을 씀):

1. product-infra WBS ID가 붙은 이전 작업(OPS-07 전): Terraform Migration
2. 그 밖의 배포 워크플로·CI/CD·운영 작업: SRE & 장애 대응
3. 저장소 기본값
4. 아래 판정 표 3~6

- 예: product-infra `DEP-02` 배포 롤 이전은 판정 순서 1로 Terraform Migration. frontend 배포 워크플로 수정은 판정 순서 2로 SRE & 장애 대응
- 이유: backend는 홈페이지·관리자 API, DB 운영, 배포를 함께 담아 한 값으로 정할 수 없음. engineering-playbook은 PM 문서와 SRE 문서가 섞임

Project 값 판정 기준(위에서부터 먼저 맞는 것)

| 순서 | 조건 | 값 |
|---|---|---|
| 1 | product-infra WBS 티켓 ID(STA, NET, IAM, STO, OBS, CMP, RDB, CDN, DEP, SEA)가 붙은 이전 작업과 이전 계획 에픽([테라폼] Migration Planning) 작업 | Terraform Migration |
| 2 | WBS 밖의 인프라 운영: 운영 서비스의 배포·CI/CD와 릴리스(라이브러리 패키지 릴리스는 판정 표 순서 3), DB 운영·업그레이드, 경보·모니터링 운영, 시즌 전환 실행, 권한 정리, 장애 기준과 절차(원복, 마감 연장, 운영 시험) | SRE & 장애 대응 |
| 3 | 제품 코드나 설정을 바꾸는 개발 작업(기능, 버그 원인 수정, 테스트, API 문서)과 그 제품의 기획(기능 명세서, WBS, IA). 운영 DB에 공고·문항을 넣는 등 개발 담당이 하는 데이터 작업 포함 | 그 제품의 값(홈페이지 운영 & 유지보수, 관리자 페이지 개발, Design System 구축) |
| 4 | 코드 변경 없이 운영진이 하는 일: 콘텐츠 정리·업로드(활동사진, 기술블로그, 수료후기, 프로젝트), 업로드 가이드 | 서비스운영팀 업무 |
| 5 | 신규 팀원 합류와 인계 자료(README, 명세 정비 등 온보딩 에픽 작업) | 온보딩 |
| 6 | 어느 프로젝트에도 속하지 않는 PM 일반 업무: 전체 일정, 프로젝트 간 우선순위 조정, 보고, 팀 전체에 적용하는 운영 규칙(R&R, 스프린트, 협업 절차·템플릿, 플레이북). 한 저장소 안의 협업 규칙·CI·템플릿 설정은 판정 표 순서 3(그 저장소 제품의 값) | Product Management |

- SRE & 장애 대응의 정의: 운영 중인 서비스를 안전하게 배포하고, 관측하고, 장애에서 복구하고, 인프라를 유지하는 일
- Product Management의 정의: 여러 프로젝트에 걸친 운영팀 전체의 계획과 관리. 분기·시즌 로드맵, 프로젝트 간 우선순위와 인력 배분, 진행 보고, 회고, 팀 운영 규칙(R&R, 스프린트, 협업 절차). 특정 제품의 기획(명세서, WBS, IA)은 그 제품 값으로 분류함
- Terraform Migration은 끝이 있는 프로젝트. OPS-07 뒤의 분류와 보관은 "새 Project 값 추가"의 종료 항목을 따름
- 한 이슈에 두 성격이 섞이면 이슈를 나누고 상위 이슈로 묶음. 장애는 원인 수정(앱 코드)은 제품 값, 탐지·복구·재발 방지 체계는 SRE & 장애 대응
- 옵션 추가·종료 절차(GitHub 옵션은 웹 화면에서만)는 "새 Project 값 추가"를 따름
- 프로젝트 값에는 기수를 넣지 않음. 기수별 작업 묶음(예: "28기 리크루팅")은 상위 이슈(Parent issue)로 만들고 하위 이슈를 연결함. Notion Epic 링크는 상위 이슈 본문에 둠
- 여러 프로젝트에 걸치는 이슈는 주된 목적의 프로젝트 하나를 고름
- backend의 `/api/v1/admin/**` API는 용도에 따라 값이 다름
  - 관리자 콘솔 프로젝트(2026-08 시작) 이전에 홈페이지 콘텐츠·모집 운영용으로 만든 API: 홈페이지 운영 & 유지보수. 예: FAQ·커리큘럼·후기 CRUD, Admin 계정, 감사 로그, 합격자 승격 등
  - 관리자 콘솔용으로 만든 기능만: 관리자 페이지 개발. 예: 출결, 시스템 계정, 권한 개편, 서류 평가 앱 등
- 작업 유형·우선순위 기준은 이 문서 "분류 기준"(우선순위는 Notion 티켓과 같음, `org/pm-guide.md` "4. 티켓 우선순위")
- PR의 작업 종류 라벨은 제목의 `[Type]`을 보고 자동으로 붙임. 이슈는 만들 때 붙임(`tools/new-issue.sh`가 제목 접두어에서 지정)

## 이슈

| 항목 | 규칙 |
|---|---|
| 담당자(Assignee) | 반드시 지정. 이슈를 만든 사람. 다른 사람이 작업을 맡으면 그 사람을 추가하거나 바꿈 |
| 작업 종류 라벨, Type | 반드시 지정. 제목 `[Type]`에 맞춤("라벨", "분류 방식") |
| Priority, Project | 반드시 지정. Priority는 조직 이슈 필드, Project는 보드 필드("분류 방식") |
| 보드 편입 | 반드시 조직 Project "BOAZ-website project"에 넣음. 권한이 없으면 PM에게 알림 |
| 만드는 방법 | AI·명령줄로 만들 때는 [`tools/new-issue.sh`](../tools/new-issue.sh)를 씀. 6개 값(Assignee, 라벨, Type, Priority, 보드 편입, Project)을 한 번에 지정하고, 하나라도 빠지면 이슈를 만들지 않음 |
| 본문 | 이슈 폼 `task.yml`("템플릿") 사용. `[Incident]`는 `incident.md` 템플릿 사용. 체크리스트(`- [ ]`)에는 머지 전에 확인할 수 있는 완료 조건만 적고, 머지 뒤 확인은 상위 이슈에 둠 |

- 만드는 방법: 라벨과 Type은 제목 접두어로 정해지므로 `-T`는 생략할 수 있음. `-T`를 주면 접두어와 맞아야 함
- 이유: 담당자가 없는 이슈는 진행하는 사람 없이 남고, 유형·우선순위·프로젝트가 없으면 보드에서 급한 일을 고를 수 없음. Project 밖의 이슈는 우선순위 목록에서 보이지 않음
- GitHub은 필수 값 없이도 이슈를 만들 수 있어 생성 자체를 막지 못함. 생성 뒤 repo-rule-keeper가 검사함
  - 원본은 조직 `.github` 저장소(`BOAZ-website/.github`)의 재사용 워크플로. PR용은 `.github/workflows/repo-rule-keeper.yml`(비공개 저장소는 `repo-rule-keeper-private.yml`), 이슈·댓글용은 `.github/workflows/repo-rule-keeper-issue.yml`(결정 0027)
  - 화면 표시 이름은 PR용 호출 파일 "🛡️ repo-rule-keeper (PR)", 이슈용 호출 파일 "🛡️ repo-rule-keeper (Issue)"("PR 검사 `repo-rule-keeper`")
  - 이벤트 종류가 달라 실행이 따로 잡히므로 Actions 목록에서 구분되게 이름을 나눔
  - 저장소는 호출 파일 견본을 `.github/workflows/`에 같은 이름으로 복사해 두며 `.github` 저장소의 `@v1` 태그로 고정함. 견본은 `.github` 저장소 `workflow-templates/`의 PR용 `repo-rule-keeper.yml`과 이슈용 `repo-rule-keeper-issue.yml` 2개(Actions "New workflow" 화면에도 보임). playbook도 같은 호출 파일을 씀
  - product-infra는 PR #249가 머지될 때까지 playbook의 옛 원본을 `engineering-playbook@v2`로 부름
  - 원본을 고치면 `.github` 저장소의 `v1` 태그를 옮겨 모든 저장소에 반영하고, 확인을 마친 뒤 고정 태그 `v1.N.M`을 붙임. 태그 이동은 조직 Owner(PM)가 함([process/repo-rule-keeper.md](../process/repo-rule-keeper.md) "운영")
- 동작: 이슈를 만들거나 고치거나 라벨·담당자를 바꿀 때마다 "이슈 정리·연결 PR 찾기" 잡이 실행되어 다음을 수행함
  - 담당자가 비었으면 작성자로 채움
  - 이벤트마다 제목에 맞게 작업 종류 라벨을 교정함. 작업 종류 라벨이 아닌 라벨은 그대로 둠
  - Type이 기대값과 다르면 변경을 시도하고, 실패하면 "Type(X이어야 하는데 지금은 Y)"으로 알림
  - 이슈를 처음 열 때(opened)만 Priority가 채워질 때까지 기다림(15초 간격 확인, 최대 생성 2분 뒤까지)
- 같은 잡이 비어 있는 값(라벨·Type 실패, Priority)을 마커가 붙은 댓글 1개로 갱신해 알림함. 모두 채워지면 그 댓글을 "해결됨"으로 바꾸고 접음
- Priority 조회에 실패하면 누락으로 보고 잡을 실패시킴(조용히 통과하지 않음). 보드 편입·Project는 저장소 권한으로 확인할 수 없어 PM 스프린트 점검에서 확인함
- 이슈를 대신 만들어 준 경우에도 만든 사람을 먼저 지정하고, 작업자가 정해지면 작업자를 추가함. 예: 회의 결정을 PM이 이슈로 옮김
- 장애 대응 예외: 운영 장애로 바로 고쳐야 하면 이슈 없이 hotfix PR을 먼저 올리고 머지할 수 있음. 이때는 봇이 승인하지 않으므로 사람 승인이 필요함
  - 복구 뒤 24시간 안에 이슈를 만들어 PR 링크를 적고 닫음. 이슈 설정: 제목 접두어 `[Hotfix]`, Type Bug, Priority Urgent, Project SRE & 장애 대응 또는 해당 제품
  - 이 이슈는 장애 주관 이슈의 하위 이슈로 연결함(`process/incident.md` "장애 이슈")
  - 장애 절차는 `process/incident.md`
  - 배포 금지 기간에 장애가 아닌 필수 기능 변경 hotfix는 장애 주관 이슈를 만들지 않음(`process/release.md` "hotfix")

### 마일스톤

PM 결정(2026-11-29, `decisions/0006-repo-rule-keeper-v2-and-repo-standards.md`)

| 항목 | 규칙 |
|---|---|
| 필수 여부 | 선택 항목. 이슈 필수 6값에 넣지 않음 |
| 용도 | 한 저장소 안의 WBS Phase 단위로 한정. 스프린트·Epic 용도로 쓰지 않음(팀 Notion에서 관리, `process/dev-cycle.md`) |
| 이름 | `Phase N 내용`. SRE처럼 에픽 단계가 있으면 `SRE P0 내용` 같은 기존 형식 허용 |
| 생성·종료 | Phase를 시작할 때 그 Phase의 마일스톤과 이슈만 만들고, Phase가 끝나면 닫음. 만드는 사람은 그 저장소 담당(리드) 또는 PM |
| 이슈 연결 | Phase를 시작할 때 리드 또는 PM이 그 Phase의 필수 WBS 이슈를 모두 마일스톤에 연결함. 착수 전에 만든 기존 이슈도 포함. 범위가 바뀌면 같은 날 연결을 고침 |
| 종료 조건 | 닫기 전에 리드 또는 PM이 WBS 문서와 마일스톤 이슈 목록을 대조함. 끝나지 않은 항목은 다음 Phase 마일스톤으로 옮기고, 옮긴 항목과 이유를 닫는 마일스톤 설명에 적은 뒤 닫음 |
| 사용 저장소 | product-infra, design-system만 씀(`conventions/repos.md`) |

- 진행률(닫힌 이슈 수/전체)은 연결된 이슈만 셈. 필수 이슈가 빠지면 100%여도 Phase가 끝나지 않았을 수 있어 연결과 종료 대조를 담당에게 맡김
- 이유: 마일스톤은 저장소 단위라 조직 공통 분류(Project, Priority, Type)로 쓸 수 없음. 한 저장소 안의 Phase 진행률(닫힌 이슈 수/전체)을 보는 용도로만 씀

## PR

| 항목 | 규칙 |
|---|---|
| 담당자(Assignee) | 반드시 지정. PR 작성자(작업한 사람) |
| 리뷰어(Reviewer) | 반드시 지정. 작성자가 아닌 사람 1명 이상(PM 또는 해당 Product의 다른 팀원). 리뷰어가 없는 PR은 리뷰를 시작하지 않음. 예외: 봇이 승인한 PR(`conventions/code-review.md` "봇 승인 대상 PR") |
| 이슈 연결 | PR 하나 = 이슈 하나, 본문에 `Closes #번호` 1개로 Development에 연결. 예외: 기본 브랜치가 아닌 곳을 향한 PR과 `dev`(릴리스)·`hotfix/*` 브랜치에서 온 PR은 `Closes` 0~1개 허용, 보통 연결하지 않음. 면제는 브랜치로만 판정하고 제목(`[Release]`·`[Hotfix]`)만으로는 면제되지 않음. `Closes`는 같은 저장소 이슈만("PR 제목과 이슈 연결") |
| 작업 종류 라벨 | 제목의 `[Type]`에 맞는 라벨 1개. 자동으로 붙고, 제목을 고치면 라벨도 바뀜 |
| 본문 | PR 템플릿 사용. "🔍 확인" 공통 항목과 "🧩 저장소별 확인" 항목을 모두 체크함(해당 없는 항목은 확인한 뒤 체크) |

- Dependabot PR 예외(결정 0027): 이슈 연결과 리뷰어 지정을 면제함(승인 1명은 룰셋이 요구함). 담당자는 면제하지 않음: 처리를 맡은 팀원이 자기를 담당자로 지정해야 머지할 수 있음(2026-12-22 PM 결정). minor·patch PR은 봇이 승인하고 처리 담당이 직접 머지함. major PR은 처리 담당이 리뷰어를 지정함. Actions 업데이트 PR은 minor·patch여도 `master` 팀 승인이 따로 필요해 처리 담당이 `master` 팀을 리뷰어로 추가함. 설정과 처리 기한은 `conventions/repos.md` "보안 설정"
- 이슈 연결: 여러 PR로 나뉘는 작업은 하위 이슈로 나누고, PR 단위는 "PR 단위 판단"으로 정함. 묶음 PR도 `Closes`는 상위 이슈 1개
- PR을 올리고 리뷰어를 지정하면 작성자가 팀 소통 채널(카카오톡)에서 그 리뷰어에게 리뷰를 요청함. 알림 규칙은 `conventions/code-review.md` "응답 기준"
- Fix PR(`[Fix]`, `[Hotfix]`)에는 재현 테스트나 확인 절차를 PR 본문에 적음. 같은 오류가 다시 나지 않는다는 근거를 리뷰어가 볼 수 있게 하기 위함

## 체크리스트 완료와 머지·종료

| 대상 | 규칙 |
|---|---|
| PR 머지 | PR 본문의 체크리스트가 모두 체크되어 있어야 머지함 |
| 이슈 종료 | 이슈 본문의 체크리스트가 모두 체크되어 있어야 닫음 |
| 끝내지 못한 항목 | 체크하지 않은 채 두지 않음. 해당 없는 항목은 `→ 해당 없음(사유: …)`, 끝내지 못한 일은 후속 이슈를 만든 뒤 `→ 후속 #번호(사유: …)`, 다른 곳에서 끝낸 일은 `→ #번호에서 처리`를 항목 뒤에 적고 체크함. 사유 댓글은 쓰지 않음(결정 0019). 리뷰어는 `→`가 붙은 항목의 후속 이슈가 있는지 확인함 |
| `Closes`로 자동 종료되는 이슈 | 리뷰어가 승인 전에 연결된 이슈를 열어 모든 항목이 체크됐는지 확인함. 봇이 승인한 PR은 작성자가 확인함 |
| 머지 뒤에만 할 수 있는 확인 | 운영 배포 뒤 동작 확인처럼 머지 전에 체크할 수 없는 항목은 `Closes`로 닫히는 이슈에 넣지 않음. 상위 이슈 체크리스트에 두고, 하위 이슈가 모두 닫히고 확인이 끝나면 상위 이슈를 닫음. 이런 확인이 있는 상위 이슈는 PR 하나로 묶어 닫지 않음("PR 단위 판단") |
| 직접 닫는 이슈 | 닫는 사람이 같은 내용을 확인함 |

- `Closes`로 자동 종료되는 이슈: 일부만 처리했다면 PR을 머지하기 전에 남은 일을 하위 이슈로 나눔. 묶음 PR이면 상위 이슈 체크리스트에 적힌 하위 이슈(`- [ ] #번호`)도 함께 확인함("PR 단위 판단")
- 이유: 체크리스트는 완료 조건이므로, 체크하지 않은 채 머지·종료하면 무엇이 빠졌는지 나중에 알 수 없음. 미룬 일은 댓글이 아니라 후속 이슈로 남겨야 보드에서 추적됨

### PR 검사 `repo-rule-keeper`

- 워크플로 구성
  - 원본은 조직 `.github` 저장소의 재사용 워크플로. PR용은 `.github/workflows/repo-rule-keeper.yml`(비공개 저장소는 `repo-rule-keeper-private.yml`), 이슈·댓글용은 `.github/workflows/repo-rule-keeper-issue.yml`
  - 화면 이름은 호출 파일의 이름과 원본 잡 이름이 합쳐져 보임. PR용은 "🛡️ repo-rule-keeper (PR)", 이슈용은 "🛡️ repo-rule-keeper (Issue)"
  - 저장소는 `.github` 저장소 `workflow-templates/`의 `repo-rule-keeper.yml`, `repo-rule-keeper-issue.yml`을 `.github/workflows/`에 같은 이름으로 복사해 `@v1`로 고정함
  - 이 워크플로가 제목 검사(title-guard), 자동 라벨(auto-label), 작성자 자동 지정(auto-assign), 대상 브랜치 경고(pr-base-guard)를 모두 맡으므로 저장소에 이 기능의 별도 워크플로를 두지 않음
- 결과 표시
  - 결과는 커밋 상태로 기록됨. 이름은 PR 대상이 저장소 기본 브랜치이면 `repo-rule-keeper`, 아니면 `repo-rule-keeper (<대상>)`. 예: `dev`가 기본 브랜치인 저장소에서 `main` 대상 릴리스·hotfix PR은 `repo-rule-keeper (main)`. 같은 커밋으로 `main`·`dev` PR을 함께 열어도 결과가 서로 덮어쓰이지 않게 하기 위함
  - 필수 검사는 이 커밋 상태이며 화면 이름과 무관함. 머지 기준은 잡 표시가 아니라 이 상태임
  - 검사는 "규칙 검사" 잡 하나가 아래 단계를 차례로 실행함(#224). 공개 저장소는 규칙별 결과를 커밋 상태 `repo-rule-keeper / <검사 이름>`(대상이 기본 브랜치가 아니면 `repo-rule-keeper (<대상>) / <검사 이름>`)으로도 기록해 PR 검사 목록에서 어느 규칙을 어겼는지 바로 보임. 목록에는 잡 1줄, 규칙별 상태 5줄, 최종 상태 1줄이 보임
  - 규칙별 상태는 표시용이며 필수 검사가 아님. 비공개 저장소는 규칙별 상태 없이 잡 1줄과 최종 상태 1줄만 보임(#218)
- 실행 시점
  - PR을 만들거나 고칠 때, 리뷰가 달릴 때, PR 본문·리뷰·연결 이슈 본문이 바뀔 때마다 다시 검사함
  - 이슈나 PR에 댓글이 달리거나 연결된 이슈를 고칠 때는 이슈용 호출 파일이 연결된 열린 PR을 찾아 PR 검사를 다시 실행함("PR 재검사" 잡)
  - 기본 브랜치가 아닌 곳을 향한 열린 PR은 Development 연결에 잡히지 않으므로 본문의 `Closes #번호`로 찾음

| 단계 | 하는 일 | 자동 수정·검사 |
|---|---|---|
| PR 정리 | PR을 한 번 조회해 검사 입력을 만듦. 커밋 상태를 `pending`("규칙을 검사하고 있습니다.")으로 기록 | 자동 수정: 제목 `[Type]`에 맞는 작업 종류 라벨 1개만 남기고 나머지 작업 종류 라벨은 뗌. Assignee가 비면 PR 작성자를 지정. 대상 브랜치를 바꾼 PR은 같은 커밋에 남은 이전 대상 이름의 실패·검사 중 상태를 성공으로 덮음(같은 커밋으로 그 대상에 열린 다른 PR이 있으면 제외) |
| 제목 | `[Type] 내용`이고 Type이 9종 중 하나("제목") | 검사 |
| 대상 브랜치 | 기본 브랜치가 아닌 곳을 향한 PR은 `dev`(릴리스)나 `hotfix/*` 브랜치에서 올 때만 허용("브랜치 흐름", [git.md](git.md)) | 검사 |
| 이슈 연결 | `Closes` 이슈 정확히 1개. 기본 브랜치가 아닌 곳을 향한 PR과 `dev`·`hotfix/*`에서 온 PR은 0~1개 허용(브랜치로 판정, 제목만으로는 면제 안 됨). `Closes`는 같은 저장소 이슈만 허용(다른 저장소 이슈는 실패). 번호가 PR이거나 없는 번호면 실패 | 검사 |
| 담당자·리뷰어 | Assignee가 있음. Reviewer가 지정됐거나(요청·취소 기록의 최종 상태 기준, 팀 지정 포함) 작성자가 아닌 사람의 리뷰가 있음 | 검사 |
| 체크리스트 | PR 본문과, `Closes` 이슈가 1개이면 그 이슈 본문에 미체크 항목(`- [ ]`)이 없음. 주석과 코드 블록 안의 줄은 제외함. 사유 댓글은 인정하지 않음(결정 0019) | 검사 |
| 최종 판정 | 앞의 검사 결과를 모아 커밋 상태 `repo-rule-keeper`를 `success`("모든 규칙을 지켰습니다.") 또는 `failure`(위반 문구 140자)로 기록. 같은 커밋으로 같은 대상 브랜치에 열린 PR이 여럿이면 모두 `failure`로 기록 | 공개 저장소는 이때 규칙별 상태 5개도 함께 기록함. 위반이 있으면 "규칙 검사" 잡도 실패로 표시됨 |

- 검사(제목, 대상 브랜치, 이슈 연결, 담당자·리뷰어, 체크리스트)는 규칙을 어기면 공개 저장소에서 그 규칙별 상태가 실패로 표시되고, 잡 요약에 상세가 남음. 규칙별 상태 이름은 `<최종 상태 이름> / <단계 이름>`이며(예: `repo-rule-keeper / 체크리스트`, 기본 브랜치가 아닌 `main` 대상 PR은 `repo-rule-keeper (main) / 체크리스트`), 이 5개 단계에만 있음(PR 정리와 최종 판정은 규칙별 상태가 없는 단계)
- 규칙별 상태는 기록에 실패해도 경고만 남기고 검사를 계속하므로 같은 커밋의 이전 값이 남을 수 있음. 머지 판단은 최종 상태(`repo-rule-keeper` 또는 `repo-rule-keeper (main)`)로 함
- 공개 저장소는 룰셋의 필수 검사로 지정해 머지를 막음("룰셋 표준" 절, [repos.md](repos.md))
  - 기본 브랜치 룰셋은 `repo-rule-keeper`, `dev`가 기본인 저장소의 `main` 룰셋은 `repo-rule-keeper (main)`
  - backend-docs(비공개)는 무료 플랜이라 룰셋을 강제할 수 없어 표시만 함. 리뷰어가 상태를 확인하고 머지
- 재검사 표시, 오래된 결과 방지, 실패 시 다시 실행, Actions 사용 분, 태그(`.github`의 `v1`·고정 태그, playbook의 `v2`) 등 자세한 사용법과 운영은 [process/repo-rule-keeper.md](../process/repo-rule-keeper.md)

## 프로젝트 값과 저장소 추가

### 새 Project 값 추가

- 기준: "분류 방식"의 판정 표 1~6에 맞는 행이 있으면 기존 값을 씀. 새 값은 아래 셋을 모두 만족할 때만 만듦
  - 기존 정의로 판정할 수 없음
  - 이슈가 5개 이상 생길 예정
  - 기수 묶음이 아님(기수 묶음은 상위 이슈나 Notion Epic으로 만듦)
- 순서
  1. 제안 이슈(Type `Task`, Project 값 Product Management)에 값의 정의 한 줄과 판정 표에 넣을 행을 적음
  2. PM이 승인함
  3. 변경 전 기존 배정을 내보냄(이슈 번호와 Project 값 목록을 저장)
  4. GitHub 조직 Project 필드에 옵션을 추가하고, Notion Projects DB에 같은 이름의 행을 추가함
     - 관계 전환 전인 티켓 DB는 `Project` 선택 속성에도 같은 이름의 옵션을 추가함
     - GitHub 옵션은 웹 화면에서만 추가함
     - 기존 옵션과 행은 지우거나 이름을 바꾸지 않음
  5. GitHub Project 필드, Projects DB, 관계 전환 전인 티켓 DB의 `Project` 선택 속성, 이 세 곳에 옵션이 생긴 것을 확인함. 그 뒤 이 문서의 판정 표와 정의를 고치는 PR을 머지함
  6. 기존 티켓을 판정 표로 다시 분류함
- 중간에 멈추면 어디까지 했는지 제안 이슈 댓글에 기록함
- 이유: API로 옵션 목록을 덮어쓰면 기존 값이 지워질 수 있음(2026-11 실제로 발생). 그래서 3단계에서 배정을 내보내 둠
- 종료(보관): 옵션을 삭제하지 않고 세 곳에 남김
  - 정의에 "신규 사용 중단일"과 "이후 작업을 넘길 값"을 적음
  - 판정 표에서 그 행에 종료 표시를 함
  - 다른 값과 합치지 않음. 이전 이력을 보존하기 위함
- Terraform Migration은 OPS-07 뒤 WBS ID가 붙은 후속 작업도 SRE & 장애 대응으로 분류함. 종료 기준이 판정 표 순서 1보다 우선함

### 새 저장소 추가

체크리스트는 `conventions/repos.md` "새 저장소 추가"에 있음([repos.md](repos.md))

### 필수 값과 누락 점검

- 이슈 작성자 필수 값은 Assignee, 작업 종류 라벨, Type, Priority, 보드 편입, Project("이슈" 절)
- Notion 티켓 필수 값: `process/dev-cycle.md` "Notion 티켓 형식"의 속성 표. 개발 티켓의 Project는 GitHub 값과 같은 이름의 행 연결, 우선순위는 GitHub 값 복사
- Notion Epic의 우선순위는 `1 - 높음`, `2 - 중간`, `3 - 낮음` 3단계이며, 이슈 Priority 4단계와 따로 운영함. 서로 값을 맞추지 않음
- 누락 점검: 스프린트 시작 때 PM이 확인함
  - 핵심: 저장소별 `is:issue is:open no:project` 검색. 보드 밖 이슈는 보드 안 빈 값 뷰에 보이지 않고, 자동 편입 규칙은 1개 저장소만 대상이므로 이 검색이 필요함
  - 보드 안: Project가 빈 항목 뷰. Priority는 조직 이슈 필드라 보드 밖 이슈도 저장소 이슈 검색으로 빈 값을 찾음
  - Notion 두 DB: 개발 티켓 중 GitHub 링크가 없는 것, 개발이 아닌 티켓 중 Project가 빈 것
  - 반대 방향: 이번 스프린트에 열린 GitHub 이슈 중 Notion 티켓에 링크되지 않은 것(이슈만 만들고 티켓을 빠뜨린 경우)
  - 대조: 이번 스프린트 Notion Ticket의 Project(연결한 행의 이름)·우선순위를 연결 이슈의 GitHub 값과 대조하고, 다르면 원천 쪽 값으로 고침(원천은 개발 작업이면 GitHub, 그 밖은 Notion)
  - repo-rule-keeper의 누락 알림 댓글이 달린 이슈
- 빈 값 필터는 저장 뷰로 만들어 둠
- 이유: Project 값이 비면 프로젝트 필터 화면에서 빠져 누락을 알아채기 어려움

## 분류 기준

### 작업 종류 라벨과 Type

| 제목 접두어 | 라벨 | Type | 언제 쓰나 | 애매할 때 예 |
|---|---|---|---|---|
| `[Feat]` | `⭐️ FEAT` | `Feature` | 사용자·운영진이 쓸 수 있는 기능이 새로 생기거나 바뀜 | API 필드 추가·화면 추가는 Feat. 기존 기능 문구만 바꾸면 Fix 또는 Style |
| `[Fix]` | `🐛 FIX` | `Bug` | 의도와 다르게 동작하던 것을 고침(설정값 오류 포함) | 잘못된 환경 변수 값 수정은 Fix, 새 환경 변수 추가는 Chore |
| `[Hotfix]` | `🚑 HOTFIX` | `Bug` | 운영 중 장애·모집 차단을 main에서 바로 고침(`process/incident.md`) | 운영 영향이 없으면 Fix |
| `[Docs]` | `✏️ DOCS` | `Task` | 문서·주석·README·명세만 바꿈 | 코드와 문서를 함께 바꾸면 코드 쪽 접두어 |
| `[Refactor]` | `🛠️ REFACTOR` | `Task` | 동작 변경 없는 구조 개선 | 성능 개선도 동작이 같으면 Refactor |
| `[Style]` | `🧁 STYLE` | `Task` | 포맷팅·린트·UI 미세 조정처럼 동작 변경 없음 | 화면 배치가 바뀌어 사용 흐름이 달라지면 Feat |
| `[Test]` | `🔎 TEST` | `Task` | 테스트 코드만 추가·수정 | 버그 수정과 그 테스트는 Fix 하나 |
| `[Release]` | `🚀 RELEASE` | `Task` | `dev` → `main` 릴리스 PR(이슈 없음) | - |
| `[Chore]` | `🧹 CHORE` | `Task` | 빌드·CI·의존성·설정·저장소 관리 | 의존성 버전 올리기, 워크플로 추가는 Chore. 배포 파이프라인 변경의 Project 값은 "분류 방식"의 판정 순서를 따름 |
| `[Incident]` | `🚨 INCIDENT` | `Incident` | 장애 주관 이슈 | 장애 대응 hotfix·사후 조치는 기존 접두어를 쓰고 주관 이슈의 하위 이슈로 연결 |

- 장애 1건을 묶는 주관 이슈에만 쓰고 하위 작업 이슈에는 쓰지 않음(`process/incident.md` "장애 이슈")
- `[Incident]`는 engineering-playbook 이슈 전용. PR 제목 검사는 `Incident`를 허용하지 않음
- 제목 접두어 하나로 라벨과 Type의 기대값이 정해짐
  - `tools/new-issue.sh`는 접두어로 Type을 정함. `-T`는 생략 가능하고, 주면 접두어와 맞아야 함
  - repo-rule-keeper도 같은 대응을 씀
- repo-rule-keeper의 이슈 규칙은 라벨을 자동으로 붙이고 Type 변경을 시도함. 저장소 토큰 권한이 없어 Type 변경에 실패하면 "Type(X이어야 하는데 지금은 Y)"으로 누락 댓글에 알림
  - 2026-11-28 시험에서 playbook #47의 지정 실패를 확인함. 이 시험 기록은 그대로 둠
- 두 성격이 섞이면 주된 변경 하나를 고르고, 크면 하위 이슈로 나눔

### Priority

- 4단계 하나만 씀. GitHub 조직 이슈 필드 값과 Notion 값 대응: Urgent=긴급, High=높음, Medium=중간, Low=낮음

| GitHub | Notion | 기준 | 처리 | 예 |
|---|---|---|---|---|
| `Urgent` | 긴급 | 심각도 높음 장애, 모집·운영이 막힘(`process/incident.md` 심각도 기준과 같음) | 즉시 착수, 다른 일보다 먼저 | 접수 기간 중 지원서 제출 오류, 운영 서버 다운, 서류 평가 불가(평가 기간 평가 앱 사용 불가) |
| `High` | 높음 | 이번 스프린트 목표 | 이번 스프린트 안에 끝냄 | 접수 시작 전 공고 반영, 스프린트 목표 기능 |
| `Medium` | 중간 | 다음 스프린트 대상 | 다음 스프린트 계획 때 배정 | 운영에 영향 없는 버그, 개선 작업 |
| `Low` | 낮음 | 여유가 있을 때 | 기한 없음 | 리팩터링, 문서 보완 |

- 높음과 중간 사이에서 애매하면 중요성(목표·사용자 영향)과 시급성(기한)을 함께 봄. 둘 다 높으면 High, 하나만 높으면 Medium. 아래 보조 표로 판단함

높음과 중간 사이를 판단할 때 쓰는 보조 표

| 우선순위 | 중요성 | 시급성 | 처리 |
|---|---|---|---|
| 높음(High) | 높음 | 높음 | 이번 스프린트 안에 끝냄. 지연 시 프로젝트 전반 영향 |
| 중간(Medium) | 높음 | 낮음·중간 | 다음 스프린트 계획 때 배정 |
| 중간(Medium) | 낮음·중간 | 높음 | 빠른 해결 필요. 일정 영향 방지 |
| 낮음(Low) | 낮음 | 낮음 | 여유가 있을 때 처리 |

- 긴급(Urgent)은 이 표로 정하지 않음. 장애·모집 차단일 때만 씀
- 방법: 작업마다 중요성과 시급성을 보고 표에서 같은 조합의 우선순위를 찾음. 둘 다 높으면 높음, 둘 다 낮으면 낮음, 그 밖의 조합은 중간. 예: 하나만 높음, 둘 다 중간
- 최종 결정은 PM. 스프린트 중 긴급 장애가 생기면 Urgent로 올리고 PM에게 바로 알림

## 라벨

| 작업 종류 라벨 | 색 | 설명(라벨에 그대로 적음) |
|---|---|---|
| `⭐️ FEAT` | `#A2EEEF` | `[Feat] 새로운 기능` |
| `🐛 FIX` | `#D73A4A` | `[Fix] 버그 수정` |
| `🚑 HOTFIX` | `#B60205` | `[Hotfix] 운영 긴급 수정(main 머지 뒤 dev에 역머지)` |
| `✏️ DOCS` | `#0075CA` | `[Docs] 문서` |
| `🛠️ REFACTOR` | `#FBCA04` | `[Refactor] 동작 변경 없는 구조 개선` |
| `🧁 STYLE` | `#F9D0C4` | `[Style] 포맷팅 등 동작 변경 없음` |
| `🔎 TEST` | `#C5DEF5` | `[Test] 테스트 코드` |
| `🚀 RELEASE` | `#0E8A16` | `[Release] dev → main 릴리스` |
| `🧹 CHORE` | `#BFD4F2` | `[Chore] 빌드·CI·의존성·설정 등 부수 작업` |
| `🚨 INCIDENT` | `#5319E7` | `[Incident] 장애 주관 이슈` |
| `📦 DEPENDENCIES` | `#D876E3` | `[Deps] Dependabot 의존성 버전 업데이트(Dependabot이 붙임)` |

- 이름·색·설명은 모든 저장소에서 위 표와 같게 둠. 저장소에서 바꾸지 않음
  - 2026-11-28에 8개 저장소에 일괄 적용함
  - `🚨 INCIDENT`는 engineering-playbook 저장소에만 둠(2026-11-30)
- repo-rule-keeper의 제목 검사와 자동 라벨은 이 표를 대응표로 씀. 제목 검사가 허용하는 접두어는 모두 이 표에 있어야 함
- `📦 DEPENDENCIES`: Dependabot을 쓰는 저장소에만 둠. 제목이 `[Deps]`인 PR에 이 라벨 하나만 붙음(`🧹 CHORE`는 붙지 않음, 결정 0027). 사람이 의존성을 올리는 PR은 `[Chore]`를 씀
- 업데이트 종류 라벨: Dependabot PR 목록에서 major·minor·patch를 구별하려고 조직 `.github` 저장소의 승인 워크플로(`dependabot-approve`)가 붙임(2026-12-22 PM 결정, `.github` `v1.7.0`). 승인 워크플로를 부르는 저장소(backend, frontend, frontend_admin, design-system)에만 둠

  | 이름 | 색 | 설명 |
  |---|---|---|
  | `🔴 MAJOR` | `#D73A4A` | `Dependabot major 업데이트. 봇이 승인하지 않아 사람이 리뷰함(dependabot-approve가 붙임)` |
  | `🟡 MINOR` | `#FBCA04` | `Dependabot minor 업데이트(dependabot-approve가 붙임)` |
  | `🟢 PATCH` | `#0E8A16` | `Dependabot patch 업데이트(dependabot-approve가 붙임)` |

  - PR마다 하나만 붙음. 묶음 PR은 묶인 업데이트 중 가장 큰 종류. 다시 만들어져 종류가 바뀌면 이전 라벨을 뗌
  - Actions 업데이트에도 붙음. Actions minor·patch 업데이트도 봇이 승인하지만, 워크플로 파일 변경이라 `master` 팀 승인이 따로 필요함
  - repo-rule-keeper는 이 라벨을 정리하지 않음
- 기능 라벨은 저장소가 쓰고 싶을 때만 만들고 붙임. 예: backend의 `auth`, `recruitment`, `monitoring`
  - 조직 공통 규칙이 아님
  - 프로젝트 구분에 쓰지 않음. 프로젝트는 Project 필드로 구분함
- 사람 이름 라벨은 쓰지 않음(담당자는 Assignee). frontend의 사람 이름 라벨 3개는 2026-11-28 삭제함
- GitHub 기본 라벨(bug, documentation, enhancement, duplicate 등)은 쓰지 않음. 작업 종류 라벨과 겹치므로 2026-11-28 모든 저장소에서 삭제함
- 새 저장소를 만들면 기본 라벨을 지우고 9종을 만듦. `🚨 INCIDENT`는 만들지 않음

## 템플릿

일반 업무용 이슈 템플릿 1종과 PR 템플릿 1종을 모든 저장소에서 같은 모양으로 씀. 섹션 이름과 순서가 같고, 저장소에만 필요한 확인 항목은 정해진 칸("저장소별 확인")에만 넣음

| 템플릿 | 섹션(순서 고정) |
|---|---|
| 이슈 | 작업 내용(무엇을 왜) / 작업 상세 내용(체크리스트, 완료 조건) / 참고 |
| PR | 개요(`Closes #` 이슈 연결 줄) / 주요 변경 사항 / 상세 내용 / 확인(공통 체크리스트) / 저장소별 확인 / 참고 |

- 원본 위치
  - playbook의 `.github/`: playbook 자신이 쓰는 파일이며 장애 주관 이슈 원본 `ISSUE_TEMPLATE/incident.md`를 포함함
  - 조직 `.github` 저장소의 `templates/`: 다른 저장소용 견본. `task.yml`, `config.yml`, `PULL_REQUEST_TEMPLATE.md`, `CODEOWNERS`(결정 0027)
  - 저장소는 견본을 복사해 쓰고, 원본을 고치면 각 저장소 복사본을 함께 고침
- 일반 이슈는 이슈 폼 `task.yml`로 만듦. 빈 이슈는 만들 수 없게 `config.yml`에서 막음(`blank_issues_enabled: false`)
- PR 공통 체크리스트: Closes 1개로 이슈를 연결했다, Assignee와 Reviewer를 지정했다, 연결된 이슈의 체크리스트를 모두 체크했다
- 저장소별 확인 예
  - backend: 마이그레이션 파일
  - product-infra: Terraform plan과 보호 리소스
  - engineering-playbook: 최종 검토일, 결정 기록, 문서 간 어긋남, 공개 저장소 확인(실명·계정 ID·시크릿 없음)
- 견본의 저장소별 확인 칸은 `해당 없음(저장소별 항목으로 바꿈)`으로 두고 저장소가 바꿈
- 예외: 특정 절차 전용 이슈 템플릿(예: engineering-playbook의 모집 시즌 체크리스트 `recruiting-season.md`, 장애 주관 이슈 `incident.md`)은 일반 업무용 이슈 폼과 따로 둠
- 모양은 이 문서가 기준. 저장소 템플릿을 바꿀 때 이 문서를 먼저 고침

## 미결

| 질문 | 결정 필요 주체 | 필요 시점 |
|---|---|---|
| 없음 | | |
