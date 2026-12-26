> 담당 역할: Product Engineer | PM
> 최종 검토일: 2026-12-26
> 적용 범위: design-system 저장소
> 상태: 확정

# 디자인 시스템

저장소 README와 CONTRIBUTING에 있는 내용은 복사하지 않고 경로로 가리킴. 아래 사실은 2026-11-24 기준 저장소의 `README.md`, `CONTRIBUTING.md`, `package.json`에서 확인함

## 메타

| 항목 | 내용 |
|---|---|
| 담당 역할 | Product Engineer(영역 고정 없음), PM(우선순위·승인) |
| 상태 | 개발 중. `v0.2.0` 릴리스 완료(2026-12-26, Button과 `home/` 경로), 컴포넌트 구현 진행 중. 구현 컴포넌트 1종(Button), 명세 16종 `review`, 앱 적용 0건(2026-12-26 기준) |
| 저장소 | https://github.com/BOAZ-website/design-system |
| 사용자 | 웹사이트와 관리자 페이지를 개발하는 Product Engineer |
| 의존하는 Product | 없음 |
| 제공하는 API·산출물 | CSS 변수(`--boaz-*`), Tailwind v4 테마, 토큰 참조 객체와 타입, React 컴포넌트, 컴포넌트·패턴 명세 |
| 사용하는 API·산출물 | 없음(Style Dictionary로 빌드) |
| 관련 계약 문서 | `contracts/design-system-versioning.md` |

## Product 소개

디자인 시스템은 웹사이트와 관리자 페이지의 디자인 기준을 한 저장소에서 앱별 폴더로 관리하는 Product. 두 앱이 함께 쓰는 것은 글꼴뿐임(결정 0017). 두 앱은 git 태그로 설치해 사용함

| 영역 | 내용 |
|---|---|
| 토큰 | 색, 타이포그래피, radius, spacing. 원본은 DTCG 형식 JSON |
| 명세 | 컴포넌트와 패턴(feedback, form, accessibility, voice & tone) 명세 |
| 구현 | 명세를 구현한 React 컴포넌트. Storybook으로 미리보기 |

- 이 저장소는 기준을 만들고, 두 앱 코드는 각 앱 저장소에서 고침(저장소 `AGENTS.md`)
- `core/`는 두 앱 공통 글꼴(글꼴 스택, 굵기)만 둠. `home/`은 웹사이트, `admin/`은 관리자 콘솔의 정본이며 서로 참조하지 않음(결정 0017)
- 관리자 콘솔 값과 화면 조각은 확정 전까지 `frontend_admin`(`docs/05-design-system.md`, `theme.css`, `src/shared/ui/`)이 정하고, 확정된 명세·토큰부터 `admin/`으로 옮김. 관리자 컴포넌트 코드는 `frontend_admin` `src/shared/ui/`에 두고 design-system으로 옮기지 않음(결정 0039)
- 토큰 이름 삭제·변경은 그 폴더를 쓰는 앱(`core/`는 두 앱, `home/`은 웹사이트, `admin/`은 관리자 콘솔)을 깨뜨리는 호환되지 않는 변경이라 버전 규칙이 중요함(`contracts/design-system-versioning.md`)

## 역할과 범위

| 항목 | 내용 |
|---|---|
| 목적 | 웹사이트 토큰·컴포넌트·패턴 명세·React 컴포넌트(`home/`), 두 앱 공통 글꼴(`core/`), 확정된 관리자 명세·토큰(`admin/`)을 관리 |
| 저장소 | design-system |
| 사용처 | 웹사이트(`products/website.md`), 관리자 페이지(`products/admin.md`) |
| 스택 | 토큰은 DTCG 형식 JSON을 Style Dictionary로 빌드. 컴포넌트는 React 19, TypeScript, Vite. 미리보기는 Storybook, 테스트는 Vitest |
| 산출물 | CSS 변수(`--boaz-*`), Tailwind v4 테마, 토큰 참조 객체와 타입, 컴포넌트 JS와 CSS |
| 현황 | 2026-12-26 `v0.2.0` 릴리스 완료(첫 컴포넌트 Button, 불러오는 경로에 `home` 추가). 나머지 컴포넌트는 `v0.2.x`로 이어서 배포함 |

| 자료 | 위치 |
|---|---|
| 구성, 설치, 사용법 | design-system 저장소 `README.md` |
| 합류 순서, 권한, 개발 환경, 브랜치·리뷰·커밋 규약, PR 점검 항목 | 저장소 `CONTRIBUTING.md` |
| 토큰 이름 규칙, 명세·구현 절차, 호환되지 않는 변경 정책 | 저장소 `AGENTS.md` |
| 작업 정의서(WBS), 작업 목록과 완료 조건 | 저장소 `docs/wbs/`가 정본. Notion의 작업 정의서 6건과 Design System 구축 WBS는 2026-10-31 스냅샷인 이전 기록 사본이며 이후 갱신하지 않음 |
| 컴포넌트·패턴 명세, 스펙 | 저장소가 정본. Notion에는 그림 문서를 두고 릴리스 때 확인함(`conventions/notion-formats/product-design.md` "컴포넌트 명세", 결정 0034) |

작업 정의서 약어 대응(Notion 약어와 저장소 키). Notion 사본의 접두어 `UI-`는 저장소에서 `COMPONENT-17`~`COMPONENT-33`으로 통합됨(저장소 WBS 진행 현황 2026-10-31 기준)

| Notion 약어 | 저장소 키 |
|---|---|
| TOKEN | TOKEN |
| CMP | COMPONENT |
| PAT | PATTERN |
| ADOPT | ADOPT |
| REPO | REPO |
| UI | COMPONENT(17~33) |

## 폴더 구성

| 폴더 | 담는 것 |
|---|---|
| `core/tokens/` | 두 앱 공통 글꼴 토큰(글꼴 스택, 굵기) |
| `home/tokens/` | 웹사이트 토큰(색, 타이포그래피, radius, spacing) |
| `home/components/`, `home/patterns/` | 웹사이트 컴포넌트 명세(파일 이름은 id 기준), 패턴과 가이드라인 |
| `home/docs/` | `design-reference.md`(Foundations·Inventory·Assets·Audit 정본) |
| `home/src/` | 명세를 구현한 React 컴포넌트 |
| `admin/` | 관리자 콘솔 명세·토큰 정본. 확정된 것부터 옮김. 그 전까지는 `frontend_admin`이 정함. 컴포넌트 코드는 두지 않음(결정 0039) |
| `dist/` | 빌드 결과. 직접 고치지 않고 커밋에 포함 |

- `home/components/`, `home/patterns/`의 기준 브랜치는 `dev`임. `main`은 `v0.2.0` 릴리스 전까지 옛 경로(`components/`, `tokens/`)를 씀

## 로컬 개발과 미리보기

| 항목 | 내용 |
|---|---|
| 실행 환경 | Node 24(`.nvmrc`), npm |
| 첫 설정 | 커밋 메시지 훅 활성화 후 `npm ci`. 명령은 저장소 `CONTRIBUTING.md` "개발 환경" |
| 빌드 | `npm run build`. 토큰과 컴포넌트를 `dist/`로 생성 |
| 검사 | `npm run typecheck`, `npm test` |
| 미리보기 | `npm run storybook` |
| 명세만 고칠 때 | 설치와 빌드 불필요 |

## 작업 규칙

| 작업 | 규칙 |
|---|---|
| 토큰 변경 | 토큰 원본 JSON을 고친 뒤 빌드하고, 원본과 `dist/`를 같은 커밋에 넣음. CI가 커밋된 `dist/`와 빌드 결과가 다르면 실패 처리 |
| 토큰 값 변경의 커밋 type | `feat` 또는 `fix`. `style`은 포맷 변경에만 사용 |
| 단위 | 크기·행간·간격·radius 토큰은 px. 두 앱의 루트 글꼴 크기가 달라 rem을 쓰면 같은 토큰이 앱마다 다른 크기로 보임 |
| 컴포넌트 구현 | 명세의 Variants·States·Behavior·Accessibility 절을 모두 구현. 값은 토큰 변수로만 작성. 상태별 story와 키보드·aria 테스트 포함 |
| 명세 작성 | 저장소의 명세 양식을 따름. Figma에 없는 값은 추정이라고 표시. 대비 계산 근거 기재 |
| 명세 `status` | `draft`, `review`, `stable`. `stable` 전환은 해당 컴포넌트 담당 Product Engineer가 하고 PM이 확인함. 운영상 `review`도 기준으로 인정하며 앱 적용이 끝나면 일괄 검토 |
| 외부 자산 | 외부 자료의 출처·라이선스는 자산 목록 표(이름, 정본 위치 이름, 출처, 라이선스, 사용처)로 저장소 문서에 둠. 확인 전에는 자산 파일을 저장소에 넣지 않음 |
| BOAZ 자산 | BOAZ 로고·캐릭터도 같은 자산 목록 표에 적음. 출처는 웹사이트 TF 제작, 라이선스 열은 결정 0037 채택과 제작 디자이너의 관리 동의 기록이 있은 뒤 "BOAZ 관리, 저장소 라이선스 대상 아님"으로 적고, 그 전에는 `확인 필요`로 둠 |
| PR 점검 | 저장소 `CONTRIBUTING.md`의 "컴포넌트 PR 점검", "명세 PR 점검" |
| 머지 후 | 이슈 종료 확인, 팀 Notion 티켓 상태 갱신, 저장소 `docs/wbs/`의 티켓 상태 확인 |

## 버전과 릴리스

| 항목 | 내용 |
|---|---|
| 버전 규칙, 릴리스 절차, 앱 반영 방법 | `contracts/design-system-versioning.md` |
| 브랜치·PR | `dev` 기반 작업, `main` 대상 릴리스 PR(`conventions/git.md`) |
| 머지 방식 | merge commit |

## 디자인 변경 요청 흐름

| 순서 | 작업 | 담당 |
|---|---|---|
| 1 | 요청 접수. 토큰·컴포넌트 값 변경은 design-system 저장소 이슈, 화면 디자인 요청은 Notion `디자인 요청사항` | PM |
| 2 | 우선순위 결정 | PM |
| 3 | 값 변경은 접수한 design-system 이슈를 그대로 씀. 화면 요청은 PM이 만든 티켓에 앱 이슈를 연결 | Product Engineer |
| 4 | 릴리스 태그. design-system 변경이 있을 때만 하고, 앱만 바꾸는 화면 이슈는 건너뜀(`contracts/design-system-versioning.md`) | 릴리스를 맡은 Product Engineer |
| 5 | 영향 앱별 반영 PR. 컴포넌트 적용 상태가 바뀌면 머지 뒤 Component Inventory도 고침(`conventions/notion-formats/product-design.md` "확인 시점") | Product Engineer |
| 6 | 값 변경은 모든 영향 앱 반영 또는 제외 사유 기록 뒤에만 design-system 이슈를 닫음. 화면 요청은 연결 티켓이 완료 단계가 된 뒤 `디자인 요청사항`의 `디자인 적용 여부`를 `완료`로 바꿈 | PM |

- 요청 접수(순서 1): 접수 위치의 근거는 결정 0010 41번과 `conventions/notion-formats/product-design.md` "디자인 변경 요청 DB"

- design-system 변경이 있으면 design-system 이슈·릴리스 태그와 앱별 PR을 서로 연결함
- 값 변경 이슈 본문에 적을 것
  - 요청 내용
  - 요청자(역할)
  - 영향 토큰·컴포넌트
  - 영향 앱
  - 버전 영향(호환되지 않는 변경 여부)
  - 앱별 반영 상태 표(열: 영향 앱, 반영 PR, 반영 또는 제외 사유)
- 이슈 폼은 공통 `task.yml`을 그대로 씀
  - 영향 앱·버전 영향 칸을 폼에 더하지 않음
  - 위 항목을 본문 `✨ 작업 내용`에 적음
  - `✅ 작업 상세 내용(check-list)`에 "모든 영향 앱 반영 또는 제외 사유 기록"을 완료 조건으로 넣음
  - 이유: 저장소별로 다른 폼을 두면 통일 규칙과 어긋나고 다음 동기화 때 덮어써지기 때문(`conventions/repos.md`)
- 결정 기록(`decisions/`)은 호환되지 않는 변경 가운데 토큰·컴포넌트 이름의 삭제·변경에만 남김. 그 밖은 저장소 이슈·PR 본문과 명세·WBS 결정 줄에 기록
- 영향 앱은 Product Engineer가 코드에서 사용처를 찾아 확정함. 요청자(디자이너)는 변경 대상과 이유만 적어도 됨
- 앱별 반영 표에는 영향이 없어 보이는 앱도 행을 남기고 제외 사유를 적음. 행이 빠진 채로 완료 조건을 체크하지 않음
- 이슈를 닫기 전에 PM이 표의 행마다 반영 PR이 머지되었거나 제외 사유가 있는지 대조함(위 표 6번)
- 토큰·컴포넌트 이름을 삭제·변경하면 릴리스 PR 본문에 대체 이름과 영향 앱을 적고 결정 기록 링크를 붙임(`contracts/design-system-versioning.md` "버전 규칙")
  - 이유: 앱 개발자는 태그를 올릴 때 이슈가 아니라 Releases 목록을 보기 때문
- 전용 이슈 폼은 두지 않음. 영향 앱 누락으로 닫은 이슈를 다시 연 일이 2회 이상 생기면 전용 폼(이슈 #149의 선택지 (a)·(b))을 다시 검토함

값 변경 이슈 본문 견본(`✨ 작업 내용`과 `✅ 작업 상세 내용(check-list)`에 붙여 씀):

```markdown
### ✨ 작업 내용

- 요청 내용: <무엇을 왜 바꾸는지>
- 요청자: <역할>
- 영향 토큰·컴포넌트: <이름>
- 버전 영향: <수 자리 | 부 자리(호환되지 않음: 이름 삭제·변경)>. 호환되지 않으면 대체 이름: <이름>

| 영향 앱 | 반영 PR | 반영 또는 제외 사유 |
|---|---|---|
| 웹사이트(frontend) | | |
| 관리자 페이지(frontend_admin) | | |

### ✅ 작업 상세 내용(check-list)

- [ ] design-system 변경 PR
- [ ] 이름 삭제·변경이면 결정 기록(`decisions/`) 추가
- [ ] 모든 영향 앱 반영 또는 제외 사유 기록
```

## 변경이 다른 Product에 주는 영향

| 변경 | 영향받는 Product | 조치 |
|---|---|---|
| 토큰 이름 변경·삭제, 컴포넌트 속성·이름 변경 | `home/`은 웹사이트, `core/` 글꼴은 웹사이트·관리자 페이지, `admin/`은 관리자 페이지 | 호환되지 않는 변경. 저장소 `AGENTS.md`의 정책과 `contracts/design-system-versioning.md`를 따름 |
| 토큰 값 변경 | `home/`은 웹사이트, `core/` 글꼴은 웹사이트·관리자 페이지, `admin/`은 관리자 페이지 | 새 버전을 올려 쓸 때 영향 앱 화면 확인 |
| 불러오는 경로 변경 | 바뀐 경로를 쓰는 앱 | `v0.2.0`부터 경로에 앱 이름(`home`)이 들어감. `home/`을 쓰는 웹사이트의 import 경로 수정 필요 |

## 저장소별 규칙 현황

| 항목 | 현황 | 통일 기준과의 차이 |
|---|---|---|
| 브랜치 | `type/이슈번호-짧은-설명` | 없음 |
| 커밋 | `type: 내용 (#이슈번호)`. 훅이 강제. type 11종 | 없음 |
| PR 제목 | `[Type] 내용` 하나로 통일. 티켓 키는 본문에 적음. `[Hotfix]`는 PR 제목과 `hotfix/*` 브랜치에만 사용 | 없음(예전 `title-guard`는 `v0.2.0` 릴리스로 `main`에서도 지워짐) |
| 보호 | `dev`·`main` 보호 룰셋과 `v*` 태그 보호가 적용됨(2026-11-29 룰셋, `conventions/repos.md`). `main`에도 repo-rule-keeper 호출 파일이 있고 `master` 우회는 없음(2026-12-26). 장애 hotfix는 봇 승인으로 머지함(`conventions/code-review.md` "장애 hotfix PR") | 없음 |
| 역할 이름 | 저장소 문서는 디자인 시스템 리드, 구현 담당, 명세 담당, 리뷰어로 구분 | 27&28기 체계(PM, Product Engineer)에 맞춰 저장소 문서 수정 필요 |

## 미결

| 질문 | 결정 필요 주체 | 필요 시점 |
|---|---|---|
| 두 앱이 `core/` 글꼴 밖으로 더 통일할 값(브랜드 보라, 접근성 원칙, 문구 말투 등). 기준은 같은 이유로 함께 바뀌어야 하는 값만 `core/`에 둠(결정 0017) | PM | 두 앱 연동 작업 때 |
| 저장소 문서의 역할 이름을 새 체계로 바꾸는 시점 | PM | 27&28기 시작 전 |
