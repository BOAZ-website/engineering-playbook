# engineering-playbook

> 최종 갱신: 2026-12-26  
> author: @daehyun-bigbread

BOAZ 서비스운영팀이 일하는 방식을 모아 둔 저장소입니다. 브랜치를 어떻게 만들고, PR을 어떻게 올리고, 누가 무엇을 결정하고, 운영에 어떻게 배포하는지를 한곳에서 찾을 수 있습니다.

## 이 저장소가 있는 이유

서비스운영팀은 약 6개월마다 기수가 바뀝니다. 그때마다 규칙이 사람을 따라 사라지거나 저장소마다 달라졌습니다. 이 저장소는 그 문제를 막으려고 만들었습니다.

- 새로 합류한 팀원이 이 저장소만 읽고 첫 작업을 시작할 수 있게 합니다.
- 팀원 누구나 모든 저장소 어디서든 같은 규칙으로 작업할 수 있게 합니다.
- 규칙이 왜 그렇게 정해졌는지를 결정 기록으로 남겨, 이후 기수의 팀원이 이유를 알고 고칠 수 있게 합니다.

## 누가 읽나요

- 서비스운영팀에 새로 합류한 PM과 Product Engineer
- 다른 Product의 작업을 처음 맡는 팀원
- BOAZ 저장소에 기여하려는 사람
- 모집 시즌의 공고·문항·평가·통지 확인에 참여하는 운영진([process/recruiting-season.md](process/recruiting-season.md))

## 어떻게 쓰나요

상황에 맞는 문서를 찾아 읽으면 됩니다.

| 이런 상황이라면 | 이 문서를 봅니다 |
|---|---|
| 저장소 공통 규칙: 브랜치, dev→main 흐름, 커밋 원칙 | [conventions/git.md](conventions/git.md) |
| 저장소 공통 규칙: PR·이슈 제목 `[Type]`, 라벨, 이슈 필수 6값, `Closes`, 템플릿, 검사, 분류 기준 | [conventions/issue-pr.md](conventions/issue-pr.md) |
| 저장소 공통 규칙: 승인·머지 조건, 리뷰 응답 | [conventions/code-review.md](conventions/code-review.md) |
| 저장소 공통 규칙: 문서·이슈·PR 본문 작성 | [conventions/doc-writing.md](conventions/doc-writing.md) |
| 저장소 공통 규칙: AI 도구 사용 | [conventions/ai-usage.md](conventions/ai-usage.md) |
| 저장소마다 다른 값: 기본 브랜치, 커밋 형식, 검사 적용 현황, 새 저장소 추가 | [conventions/repos.md](conventions/repos.md) |
| 기록 위치: 상황별로 Notion 어느 위치에 무엇을 만드는지, 원천이 어디인지 | [conventions/record-locations.md](conventions/record-locations.md) |
| Notion DB 속성, 기본 보기, 페이지 템플릿 형식 | [conventions/notion-formats/README.md](conventions/notion-formats/README.md) |
| 팀에 처음 합류했다 | 아래 "처음 읽는 순서". 작업 한 건을 따라 하려면 [process/work-guide.md](process/work-guide.md)부터 |
| 이슈 받기부터 머지·정리, 충돌, 실수 복구까지 명령을 따라 한다 | [process/work-guide.md](process/work-guide.md) |
| 모르는 용어(업스트림, 룰셋, 역머지 등)를 찾는다 | [conventions/glossary.md](conventions/glossary.md) |
| 티켓을 만들고 진행 상태를 남긴다 | [process/dev-cycle.md](process/dev-cycle.md) |
| 스프린트 회고·재계획, 개발 계획서, 큰 작업 QA | [process/dev-cycle.md](process/dev-cycle.md) |
| 운영에 배포하거나 급한 수정(hotfix)을 한다 | [process/release.md](process/release.md) |
| PR 검사(repo-rule-keeper)가 실패했다, 체크리스트를 처리한다, 검사를 운영한다 | [process/repo-rule-keeper.md](process/repo-rule-keeper.md) |
| 팀의 문화와 엔지니어링 가치관을 알고 싶다 | [org/culture.md](org/culture.md) |
| 누가 결정하는지, 어떤 권한이 필요한지 알고 싶다 | [org/roles-and-authority.md](org/roles-and-authority.md) |
| PM으로서 우선순위·결정·보고를 판단한다 | [org/pm-guide.md](org/pm-guide.md) |
| 응답 시간, 부재 공유, 막혔을 때 순서 등 팀 기본 규칙을 확인한다 | [org/ground-rules.md](org/ground-rules.md) |
| 백엔드 작업을 처음 한다 | [products/backend.md](products/backend.md) |
| 웹사이트, 관리자 페이지, 인프라, 디자인 시스템 작업을 처음 한다 | [products/website.md](products/website.md), [products/admin.md](products/admin.md), [products/infra.md](products/infra.md), [products/design-system.md](products/design-system.md) |
| API 응답 형식, 인증, 배포 순서를 확인한다 | [contracts/api.md](contracts/api.md), [contracts/auth.md](contracts/auth.md), [contracts/release-order.md](contracts/release-order.md) |
| 장애가 났다 | [process/incident.md](process/incident.md) |
| 시크릿이 유출됐다 | [process/incident.md](process/incident.md) "시크릿 유출" |
| 운영진이 공고 수정·데이터 정정 같은 요청을 했다 | [process/dev-cycle.md](process/dev-cycle.md) "운영진 요청 접수" |
| 저장소를 보관(archive)한다 | [conventions/repos.md](conventions/repos.md) "저장소 보관" |
| 모집 시즌을 준비한다 | [process/recruiting-season.md](process/recruiting-season.md) |
| 권한을 요청한다(저장소, 조직, 시크릿 등) | [org/access.md](org/access.md) |
| AWS 계정을 발급하거나 회수한다 | [org/aws-access.md](org/aws-access.md) |
| 팀에 합류하거나 기수를 인수인계한다 | [org/onboarding.md](org/onboarding.md), [org/handover.md](org/handover.md) |
| 규칙이 왜 이렇게 됐는지 궁금하다 | [decisions/](decisions/) |
| 규칙을 바꾸고 싶다 | 아래 "문서를 고치는 방법" |

### 처음 읽는 순서

첫날에는 아래 여섯 개를 읽습니다. 신입은 읽은 뒤 [process/work-guide.md](process/work-guide.md)를 열어 두고 첫 작업을 따라 합니다. 모르는 용어는 [conventions/glossary.md](conventions/glossary.md)에서 찾습니다.

1. 이 문서
2. [org/culture.md](org/culture.md): 서비스운영팀의 문화와 엔지니어링 가치관
3. [conventions/doc-writing.md](conventions/doc-writing.md): 공개 저장소에 적으면 안 되는 것
4. [conventions/git.md](conventions/git.md): 브랜치, dev→main 흐름, 커밋 원칙
5. [conventions/issue-pr.md](conventions/issue-pr.md): PR·이슈 제목, 라벨, 이슈 필수 값, `Closes`
6. [org/roles-and-authority.md](org/roles-and-authority.md): 역할과 결정 권한

첫 주에는 아래를 읽고, 이슈 하나에 연결된 PR 하나를 머지하는 것을 목표로 합니다.

7. [conventions/code-review.md](conventions/code-review.md)
8. [conventions/repos.md](conventions/repos.md): 맡은 저장소의 차이
9. [process/dev-cycle.md](process/dev-cycle.md)
10. [process/release.md](process/release.md)
11. 맡은 작업의 Product 문서([products/](products/))

## 팀과 Product

### 팀 구성

- 서비스운영팀은 서비스운영팀장(PM) 1명과 엔지니어 3명, 총 4명임. 팀장도 Product Engineer로 개발과 리뷰에 참여함. 이 구성은 27&28기부터 적용되고, 26&27기 서비스운영팀은 이전 체계로 운영함
- Product Engineer는 담당 영역을 고정하지 않고 아래 저장소를 모두 다룸
- 저장소마다 관리 주체가 있으며 기수가 바뀌면 새 기수의 담당자로 넘어감. 절차는 [org/handover.md](org/handover.md), 역할과 권한은 [org/roles-and-authority.md](org/roles-and-authority.md)에 있음
  - engineering-playbook: PM이 관리함. 관리 주체는 기수마다 새 PM 팀으로 교체함
  - backend-docs: Backend 담당이 관리함(backend 작업을 맡은 Product Engineer)

### 저장소 목록

BOAZ-website 조직의 저장소 8개 전부임. 앞의 5개는 Product, 나머지 3개는 Product를 돕는 저장소임. 기본 브랜치가 `main`인 저장소는 `dev`가 없음.

| 저장소 | 역할 | 공개 여부 | 기본 브랜치 | 관리 | 상세 문서 |
|---|---|---|---|---|---|
| [backend](https://github.com/BOAZ-website/backend) | 사용자·관리자 API 서버(Product: 백엔드 서버) | 공개 | `dev` | Product Engineer | [products/backend.md](products/backend.md) |
| [frontend](https://github.com/BOAZ-website/frontend) | 공개 홈페이지(Product: 웹사이트) | 공개 | `dev` | Product Engineer | [products/website.md](products/website.md) |
| [frontend_admin](https://github.com/BOAZ-website/frontend_admin) | 운영진용 관리자 콘솔(Product: 관리자 페이지) | 공개 | `dev` | Product Engineer | [products/admin.md](products/admin.md) |
| [product-infra](https://github.com/BOAZ-website/product-infra) | AWS 인프라와 Terraform(Product: 인프라) | 공개 | `dev` | Product Engineer | [products/infra.md](products/infra.md) |
| [design-system](https://github.com/BOAZ-website/design-system) | 공통 디자인 토큰과 컴포넌트(Product: 디자인 시스템) | 공개 | `dev` | Product Engineer | [products/design-system.md](products/design-system.md) |
| [frontend_recruiting_admin](https://github.com/BOAZ-website/frontend_recruiting_admin) | 28기 서류 평가 앱. 관리자 콘솔과 분리함 | 공개 | `main` | Product Engineer | [conventions/repos.md](conventions/repos.md) 행 |
| [backend-docs](https://github.com/BOAZ-website/backend-docs) | 백엔드 기능 명세서, ERD, API 명세 저장소 | 비공개 | `main` | Backend 담당 | [products/backend.md](products/backend.md) "비공개 저장소 참조", [conventions/repos.md](conventions/repos.md) 행 |
| [engineering-playbook](https://github.com/BOAZ-website/engineering-playbook) | 모든 저장소의 공통 개발 규칙 원천. 이 저장소 자체임 | 공개 | `main` | PM | 이 문서, [conventions/repos.md](conventions/repos.md) 행 |

- frontend_recruiting_admin은 임시 저장소로, 서류 평가 기간(~2026-12-25)이 끝나면 보관(archive)함
- backend-docs는 backend 코드를 바꾸면 명세를 함께 동기화함(backend의 Docs Sync Reminder가 알림). 담당 Product는 backend(관리자·홈페이지 API)
- backend-docs는 비공개라 조직 멤버만 볼 수 있으며 접근 권한은 PM에게 요청함([org/access.md](org/access.md))
- engineering-playbook이 담는 것: 브랜치·이슈·PR·리뷰·릴리스·장애 절차, playbook 자신의 템플릿, `tools/new-issue.sh`. repo-rule-keeper 원본과 다른 저장소용 호출·템플릿 견본은 조직 `.github` 저장소에 있음(결정 0027)

저장소별 커밋 형식, 검사 적용 현황, AI 지침 파일은 [conventions/repos.md](conventions/repos.md)에 있음

## 폴더 구성

| 폴더 | 담는 것 |
|---|---|
| [conventions/](conventions/) | 모든 저장소가 따르는 단일 규칙 원천: git, 이슈·PR, 코드 리뷰, 문서 작성, AI 도구 사용, 저장소별 차이 |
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
| 백엔드 기능 명세, API 명세, 테스트 명세, ERD | 비공개 저장소 backend-docs(작업 방법은 `products/backend.md`) |
| 시크릿, 키, 계정 정보 | 어디에도 적지 않습니다 |

상황별로 Notion의 어느 위치에 무엇을 만드는지는 [conventions/record-locations.md](conventions/record-locations.md)에 있습니다. Notion DB 속성, 기본 보기, 페이지 템플릿의 형식은 [conventions/notion-formats/README.md](conventions/notion-formats/README.md)에서 시작하는 영역별 문서에 있습니다.

## 공개 저장소 규칙

이 저장소는 누구나 볼 수 있습니다. 문서를 쓸 때 아래를 지킵니다.

- 사람은 실명이나 계정명 대신 역할명(PM, Product Engineer)으로 적습니다. 예외: README 맨 위의 author 표기는 작성자 계정명을 그대로 둡니다.
- 팀 Notion 페이지는 링크하지 않고 이름으로만 가리킵니다(결정 0018). Google Drive, Figma, AWS 콘솔, Discord 링크는 적지 않습니다.
- 시크릿, 계정 ID, 자원 ID, IP, 호스트명을 적지 않습니다.

전체 목록은 [conventions/doc-writing.md](conventions/doc-writing.md)에 있습니다.

## 문서를 고치는 방법

규칙이 실제와 다르거나 바꾸고 싶은 부분이 있으면 직접 고쳐 주세요.

1. 작업 브랜치를 만들어 문서를 고칩니다. 이 저장소는 문서 저장소라 `dev` 없이 `main`만 씁니다.
2. `main` 대상으로 PR을 올리고, 1명 이상의 승인을 받아 머지합니다. `main`에 직접 push하지 않습니다.
   - 이 저장소를 관리하는 PM은 승인 없이 PR을 머지할 수 있습니다. 이 저장소에만 두는 예외이고, `main` 직접 push는 PM도 할 수 없습니다.
   - 여기서 PM은 그 기수의 PM 팀입니다. 이 저장소의 관리 주체는 6개월마다 기수가 바뀔 때 새 기수의 PM 팀으로 넘어갑니다. 절차는 [org/handover.md](org/handover.md)를 봅니다.
3. 규칙 자체를 바꾸는 경우에는 [decisions/_template.md](decisions/_template.md)로 결정 기록을 함께 추가합니다.
4. 고친 문서 맨 위의 "최종 검토일"을 갱신합니다.

모든 문서는 6개월마다, 기수가 바뀌기 전에 한 번씩 검토합니다.

## 라이선스

Copyright 2026 BOAZ contributors

- 문서(`.md`)는 [CC BY 4.0](LICENSE-docs)으로 배포합니다. 출처를 밝히면 자유롭게 복사하고 고쳐 쓸 수 있습니다.
- 워크플로, 스크립트 같은 코드는 [Apache-2.0](LICENSE)으로 배포합니다.
- BOAZ 이름과 로고는 두 라이선스에 포함되지 않습니다.

기준은 [결정 0037](decisions/0037-public-repo-license.md)입니다.

README에는 문서별 상태나 현황 서술을 넣지 않고 갱신 날짜만 적습니다. 문서별 상태는 각 문서 머리말(담당 역할, 최종 검토일, 적용 범위, 상태)에 둡니다. 저장소별 적용 현황과 일정은 [conventions/repos.md](conventions/repos.md)에 있습니다.
