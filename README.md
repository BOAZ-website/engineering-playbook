# engineering-playbook

> 최종 갱신: 2027-01-01  
> author: @daehyun-bigbread

BOAZ 서비스운영팀이 일하는 방식을 모아 둔 저장소입니다. 브랜치 생성과 PR 절차, 의사결정 권한, 운영 배포 방법까지 한곳에서 찾을 수 있습니다.

## 이 저장소가 있는 이유

서비스운영팀은 약 6개월마다 기수가 바뀝니다. 그때마다 규칙이 사람을 따라 사라지거나 저장소마다 달라졌습니다. 이 저장소는 그런 문제를 막으려고 만들었습니다.

- 새로 합류한 팀원이 이 저장소만 읽고 첫 작업을 시작할 수 있게 합니다.
- 팀원 누구나 어느 저장소에서든 같은 규칙으로 작업할 수 있게 합니다.
- 규칙을 그렇게 정한 이유를 결정 기록으로 남겨 다음 기수 팀원이 맥락을 알고 고칠 수 있게 합니다.

## 누가 읽나요

- 서비스운영팀에 새로 합류한 PM과 Product Engineer
- 다른 Product 작업을 처음 맡는 팀원
- BOAZ 저장소에 기여하려는 사람
- 모집 시즌의 공고·문항·평가·통지 확인에 참여하는 운영진([process/recruiting-season.md](process/recruiting-season.md))

## 어떻게 쓰나요

상황에 맞는 문서를 찾아 읽으면 됩니다.

| 이런 상황이라면 | 이 문서를 봅니다 |
|---|---|
| 팀에 처음 합류했을 때 | 아래 "처음 읽는 순서"부터 읽습니다. 첫 작업을 따라 하려면 [process/work-guide.md](process/work-guide.md)를 봅니다 |
| 이슈 받기부터 머지·정리, 충돌 해결, 실수 복구까지 따라 할 때 | [process/work-guide.md](process/work-guide.md) |
| 오래 적용하는 근간 규칙을 확인할 때 | [conventions/core-rules.md](conventions/core-rules.md) |
| 모르는 용어(업스트림, 룰셋, 역머지 등)를 찾을 때 | [conventions/glossary.md](conventions/glossary.md) |
| 브랜치, dev→main 흐름, 커밋 원칙을 확인할 때 | [conventions/git.md](conventions/git.md) |
| PR·이슈 제목 `[Type]`, 라벨, 이슈 필수 6값, `Closes`, 템플릿, 검사, 분류 기준을 볼 때 | [conventions/issue-pr.md](conventions/issue-pr.md) |
| 승인·머지 조건과 리뷰 응답 기준을 확인할 때 | [conventions/code-review.md](conventions/code-review.md) |
| 문서·이슈·PR 본문 작성 규칙과 공개 저장소 금지 항목을 볼 때 | [conventions/doc-writing.md](conventions/doc-writing.md) |
| 문서 문체(서술체·평서체), 가독성 기준, AI 문체 점검 절차를 볼 때 | [conventions/doc-style.md](conventions/doc-style.md) |
| AI 도구 사용 규칙을 확인할 때 | [conventions/ai-usage.md](conventions/ai-usage.md) |
| 저장소별 차이(기본 브랜치, 커밋 형식, 검사 현황, 새 저장소 추가)를 볼 때 | [conventions/repos.md](conventions/repos.md) |
| 상황별로 Notion 어느 위치에 무엇을 만들지, 원천이 어디인지 찾을 때 | [conventions/record-locations.md](conventions/record-locations.md) |
| Notion DB 속성, 기본 보기, 페이지 템플릿 형식을 볼 때 | [conventions/notion-formats/README.md](conventions/notion-formats/README.md) |
| 티켓을 만들고 진행 상태를 남길 때 | [process/dev-cycle.md](process/dev-cycle.md) |
| 스프린트 회고·재계획, 개발 계획서, 큰 작업 QA를 진행할 때 | [process/dev-cycle.md](process/dev-cycle.md) |
| 운영에 배포하거나 급한 수정(hotfix)을 할 때 | [process/release.md](process/release.md) |
| PR 검사(repo-rule-keeper) 실패 대응, 체크리스트 처리, 검사 운영을 볼 때 | [process/repo-rule-keeper.md](process/repo-rule-keeper.md) |
| 팀의 문화와 엔지니어링 가치관을 알고 싶을 때 | [org/culture.md](org/culture.md) |
| 누가 결정하고 어떤 권한이 필요한지 확인할 때 | [org/roles-and-authority.md](org/roles-and-authority.md) |
| PM으로서 우선순위·결정·보고를 판단할 때 | [org/pm-guide.md](org/pm-guide.md) |
| 응답 시간, 부재 공유, 막혔을 때 순서 등 팀 기본 규칙을 볼 때 | [org/ground-rules.md](org/ground-rules.md) |
| 백엔드 작업을 처음 맡았을 때 | [products/backend.md](products/backend.md) |
| 웹사이트·관리자 페이지·인프라·디자인 시스템 작업을 처음 맡았을 때 | [products/website.md](products/website.md), [products/admin.md](products/admin.md), [products/infra.md](products/infra.md), [products/design-system.md](products/design-system.md) |
| API 응답 형식, 인증, 배포 순서를 확인할 때 | [contracts/api.md](contracts/api.md), [contracts/auth.md](contracts/auth.md), [contracts/release-order.md](contracts/release-order.md) |
| 장애가 났을 때 | [process/incident.md](process/incident.md) |
| 시크릿이 유출됐을 때 | [process/incident.md](process/incident.md) "시크릿 유출" |
| 운영진이 공고 수정·데이터 정정 등을 요청했을 때 | [process/dev-cycle.md](process/dev-cycle.md) "운영진 요청 접수" |
| 새 저장소를 만들고 공통 환경을 적용할 때 | [process/new-repo.md](process/new-repo.md) |
| 저장소를 보관(archive)할 때 | [conventions/repos.md](conventions/repos.md) "저장소 보관" |
| 모집 시즌을 준비할 때 | [process/recruiting-season.md](process/recruiting-season.md) |
| 저장소·조직·시크릿 등 권한을 요청할 때 | [org/access.md](org/access.md) |
| AWS 계정을 발급하거나 회수할 때 | [org/aws-access.md](org/aws-access.md) |
| 팀에 합류하거나 기수를 인수인계할 때 | [org/onboarding.md](org/onboarding.md), [org/handover.md](org/handover.md) |
| 규칙이 왜 이렇게 정해졌는지 궁금할 때 | [decisions/](decisions/) |
| 규칙을 바꾸고 싶을 때 | 아래 "문서를 고치는 방법" |

### 처음 읽는 순서

첫날에는 아래 여섯 문서를 읽습니다. 다 읽고 나면 [process/work-guide.md](process/work-guide.md)를 열어 두고 첫 작업을 따라 합니다. 모르는 용어는 [conventions/glossary.md](conventions/glossary.md)에서 찾으면 됩니다.

1. 이 문서
2. [org/culture.md](org/culture.md): 서비스운영팀의 문화와 엔지니어링 가치관
3. [conventions/doc-writing.md](conventions/doc-writing.md): 공개 저장소에 적으면 안 되는 것
4. [conventions/git.md](conventions/git.md): 브랜치, dev→main 흐름, 커밋 원칙
5. [conventions/issue-pr.md](conventions/issue-pr.md): PR·이슈 제목, 라벨, 이슈 필수 값, `Closes`
6. [org/roles-and-authority.md](org/roles-and-authority.md): 역할과 결정 권한

첫 주에는 아래 문서를 읽고 이슈 하나에 연결된 PR 하나를 머지하는 것을 목표로 합니다.

7. [conventions/code-review.md](conventions/code-review.md)
8. [conventions/repos.md](conventions/repos.md): 맡은 저장소의 차이
9. [process/dev-cycle.md](process/dev-cycle.md)
10. [process/release.md](process/release.md)
11. 맡은 작업의 Product 문서([products/](products/))

## 팀과 Product

### 팀 구성

서비스운영팀은 서비스운영팀장(PM) 1명과 Product Engineer 3명, 총 4명으로 구성됩니다. PM도 Product Engineer로서 개발과 리뷰에 함께 참여합니다. 이 체계는 27&28기부터 적용됩니다(26&27기 서비스운영팀은 이전 체계로 운영합니다).

- Product Engineer는 담당 영역을 고정하지 않고 아래 저장소를 모두 다룹니다.
- 저장소마다 관리 주체가 있으며 기수가 바뀌면 새 기수의 담당자로 넘어갑니다. 인계 절차는 [org/handover.md](org/handover.md), 역할과 권한은 [org/roles-and-authority.md](org/roles-and-authority.md)에서 확인합니다.
  - `engineering-playbook`: PM이 관리합니다. 기수가 바뀔 때 새 기수의 PM 팀으로 넘어갑니다.
  - `backend-docs`: 백엔드 작업을 맡은 Product Engineer가 관리합니다.

### 저장소 목록

BOAZ-website 조직의 저장소 8개 전체입니다. 앞의 5개는 Product, 나머지 3개는 Product를 돕는 저장소입니다. 기본 브랜치가 `main`인 저장소에는 `dev` 브랜치가 없습니다.

| 저장소 | 역할 | 공개 여부 | 기본 브랜치 | 관리 | 상세 문서 |
|---|---|---|---|---|---|
| [backend](https://github.com/BOAZ-website/backend) | 사용자·관리자 API 서버(Product: 백엔드 서버) | 공개 | `dev` | Product Engineer | [products/backend.md](products/backend.md) |
| [frontend](https://github.com/BOAZ-website/frontend) | 공개 홈페이지(Product: 웹사이트) | 공개 | `dev` | Product Engineer | [products/website.md](products/website.md) |
| [frontend_admin](https://github.com/BOAZ-website/frontend_admin) | 운영진용 관리자 콘솔(Product: 관리자 페이지) | 공개 | `dev` | Product Engineer | [products/admin.md](products/admin.md) |
| [product-infra](https://github.com/BOAZ-website/product-infra) | AWS 인프라와 Terraform(Product: 인프라) | 공개 | `main` | Product Engineer | [products/infra.md](products/infra.md) |
| [design-system](https://github.com/BOAZ-website/design-system) | 공통 디자인 토큰과 컴포넌트(Product: 디자인 시스템) | 공개 | `dev` | Product Engineer | [products/design-system.md](products/design-system.md) |
| [frontend_recruiting_admin](https://github.com/BOAZ-website/frontend_recruiting_admin) | 28기 서류 평가 앱(관리자 콘솔과 분리) | 공개 | `main` | Product Engineer | [conventions/repos.md](conventions/repos.md) |
| [backend-docs](https://github.com/BOAZ-website/backend-docs) | 백엔드 기능 명세서, ERD, API 명세 저장소 | 비공개 | `main` | Backend 담당 | [products/backend.md](products/backend.md) "비공개 저장소 참조", [conventions/repos.md](conventions/repos.md) |
| [engineering-playbook](https://github.com/BOAZ-website/engineering-playbook) | 모든 저장소의 공통 개발 규칙 원천(이 저장소) | 공개 | `main` | PM | 이 문서, [conventions/repos.md](conventions/repos.md) |

- `frontend_recruiting_admin`은 임시 저장소입니다. 서류 평가 기간(~2026-12-25)이 끝나면 보관(archive)합니다.
- `backend-docs`는 비공개 저장소라 조직 멤버만 볼 수 있습니다. 접근 권한은 PM에게 요청합니다([org/access.md](org/access.md)). 백엔드 코드를 바꾸면 명세도 함께 맞추며(`backend`의 Docs Sync Reminder가 안내합니다), 담당 Product는 백엔드 서버(관리자·홈페이지 API)입니다.
- `engineering-playbook`에는 브랜치·이슈·PR·리뷰·릴리스·장애 절차, playbook 자체 템플릿, `tools/new-issue.sh`를 둡니다. repo-rule-keeper 원본과 다른 저장소용 호출·템플릿 견본은 조직 `.github` 저장소에 있습니다(결정 0027).

저장소별 커밋 형식, 검사 적용 현황, AI 지침 파일은 [conventions/repos.md](conventions/repos.md)에서 확인할 수 있습니다.

## 폴더 구성

| 폴더 | 담는 것 |
|---|---|
| [conventions/](conventions/) | 모든 저장소가 따르는 단일 규칙 원천: git, 이슈·PR, 코드 리뷰, 문서 작성·문체, AI 도구 사용, 저장소별 차이 |
| [process/](process/) | 일하는 절차: 개발 주기, 릴리스와 hotfix, 장애 대응, 모집 시즌 체크리스트, PR 검사(repo-rule-keeper) 사용·운영 |
| [org/](org/) | 문화, 역할, 결정 권한, 접근 권한, 팀 기본 규칙 |
| [products/](products/) | Product별 작업 시작 안내 |
| [contracts/](contracts/) | Product 사이의 약속: API 형식, 인증, 배포 순서, 디자인 시스템 버전 |
| [decisions/](decisions/) | 규칙을 정하거나 바꾼 결정과 그 이유 |

## 여기에 없는 것

이 저장소는 잘 바뀌지 않는 규칙과 절차만 담습니다. 아래 자료는 다른 곳에 있습니다.

| 자료 | 있는 곳 |
|---|---|
| 티켓, 스프린트, 회의록, 로드맵, 기획 문서 | 팀 Notion |
| 팀원 명단과 연락처 | 팀 Notion |
| 실행 방법, 환경 변수, 코드 구조 | 각 Product 저장소의 README |
| 백엔드 기능 명세, API 명세, 테스트 명세, ERD | 비공개 저장소 `backend-docs`(작업 방법은 `products/backend.md`) |
| 시크릿, 키, 계정 정보 | 어디에도 적지 않습니다 |

상황별로 Notion 어느 위치에 무엇을 만드는지는 [conventions/record-locations.md](conventions/record-locations.md)에 있습니다. Notion DB 속성, 기본 보기, 페이지 템플릿 형식은 [conventions/notion-formats/README.md](conventions/notion-formats/README.md)에서 시작하는 영역별 문서를 참고합니다.

## 공개 저장소 규칙

이 저장소는 누구나 볼 수 있으므로 문서를 쓸 때 아래를 지킵니다.

- 사람은 실명이나 계정명 대신 역할명(PM, Product Engineer)으로 적습니다. 단, README 맨 위의 author 표기는 작성자 계정명을 그대로 둡니다.
- 팀 Notion 페이지는 링크하지 않고 이름으로만 가리킵니다(결정 0018). Google Drive, Figma, AWS 콘솔, Discord 링크는 적지 않습니다.
- 시크릿, 계정 ID, 자원 ID, IP, 호스트명을 적지 않습니다.

전체 목록은 [conventions/doc-writing.md](conventions/doc-writing.md)에 있습니다.

## 문서를 고치는 방법

규칙이 실제와 다르거나 바꾸고 싶은 부분이 있으면 직접 고쳐 주세요.

1. 작업 브랜치를 만들어 문서를 고칩니다. 이 저장소는 문서 저장소라 `dev` 없이 `main`만 씁니다.
2. `main` 대상으로 PR을 올리고 1명 이상의 승인을 받아 머지합니다. `main`에 직접 push하지 않습니다.
   - 이 저장소를 관리하는 PM은 2027-01-15까지 승인 없이 PR을 머지할 수 있습니다. 이 저장소에만 두는 예외이며 조건은 [conventions/repos.md](conventions/repos.md) "기간 한정 우회 예외"에 있습니다. 다만 `main` 직접 push는 PM도 할 수 없습니다.
   - 여기서 PM은 해당 기수의 PM 팀입니다. 6개월마다 기수가 바뀔 때 새 기수의 PM 팀으로 관리 주체가 넘어갑니다([org/handover.md](org/handover.md)).
3. 규칙 자체를 바꾸는 경우에는 [decisions/_template.md](decisions/_template.md)로 결정 기록을 함께 추가합니다.
4. 고친 문서 맨 위의 "최종 검토일"을 갱신합니다.
5. 규칙을 바꿨으면 다른 저장소의 `README.md`, `AGENTS.md`, `docs/`에 같은 내용이 있는지 찾습니다. 있으면 그 저장소에서 고치거나 이슈로 남기고 PR 본문에 적습니다.

모든 문서는 6개월마다 기수가 바뀌기 전에 한 번씩 검토합니다.

README에는 문서별 상태나 현황 서술을 적지 않고 갱신 날짜만 남깁니다. 각 문서의 상태는 문서 머리말(담당 역할, 최종 검토일, 적용 범위, 상태)에, 저장소별 적용 현황과 일정은 [conventions/repos.md](conventions/repos.md)에 둡니다.

## 라이선스

Copyright 2026 BOAZ contributors

- 문서(`.md`)는 [CC BY 4.0](LICENSE-docs)으로 배포합니다. 출처를 밝히면 자유롭게 복사하고 고쳐 쓸 수 있습니다.
- 워크플로, 스크립트 같은 코드는 [Apache-2.0](LICENSE)으로 배포합니다.
- BOAZ 이름과 로고는 두 라이선스에 포함되지 않습니다.
