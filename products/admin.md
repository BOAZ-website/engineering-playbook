> 담당 역할: Product Engineer | PM
> 최종 검토일: 2026-12-27
> 적용 범위: frontend_admin 저장소(관리자 페이지)
> 상태: 초안 (백엔드 연동 범위·시즌 중 운영·타입 생성 방식은 연동 시작 후 확정)

# 관리자 페이지

저장소 문서에 있는 내용은 복사하지 않고 경로로 가리킵니다.

## 메타

| 항목 | 내용 |
|---|---|
| 담당 역할 | Product Engineer(영역 고정 없음), PM(우선순위·승인) |
| 상태 | 백엔드 미연동 UI 프로토타입(2026-10-31 기준, 저장소 `CLAUDE.md`) |
| 저장소 | https://github.com/BOAZ-website/frontend_admin |
| 사용자 | 운영진(`SUPER`, `TEAM`. dev는 `MASTER` 포함), 출결 입력 담당(`HOST`), 콘텐츠 관리 담당(`CONTENT_ADMIN`) |
| 의존하는 Product | 백엔드 서버(연동 시), 인프라(정적 호스팅·CDN), 디자인 시스템(적용 예정. ADOPT 미착수이며 2026-12-01 기준 `package.json`에 의존성이 없습니다) |
| 제공하는 API·산출물 | 관리자 콘솔(정적 번들) |
| 사용하는 API·산출물 | 연동 전에는 브라우저 안 임시 API·임시 DB, 연동 후에는 백엔드 `/api/v1/admin/...` |
| 관련 계약 문서 | `contracts/api.md`, `contracts/auth.md`, `contracts/design-system-versioning.md` |

## Product 소개

관리자 페이지는 운영진이 모집, 출결, 회원, 시스템 설정을 한 곳에서 관리하는 콘솔입니다. 2026-10-31 기준 백엔드와 연결되지 않았으며 화면이 임시 API로 동작합니다.

| 화면 묶음(`src/pages`) | 내용 |
|---|---|
| `attendance-*`(`input`, `scores`, `rules`, `hosts`, `events`, `internal-category`) | 출결 입력, 점수 집계, 점수 규칙, HOST 계정, 행사 출결, BASE·ADV·스터디 출결 |
| `recruiting-manage`, `recruiting-evaluation` | 모집 관리, 지원자 평가 |
| `member-management` | 회원 관리 |
| `system-accounts`, `system-audit`, `system-semesters` | 계정, 감사 로그, 학기 관리 |

- 역할별로 사이드바 메뉴 범위가 달라집니다. `CONTENT_ADMIN`은 백엔드에 아직 없고 `HOST`는 main(운영)에는 없으며 dev(다음 릴리스)에 있습니다.
- 임시 API 경로는 백엔드와 같은 `/api/v1/...` 형식이라 연동 시 호출 경로를 유지할 수 있습니다.
- 백엔드에는 관리자용 모집·지원자 평가·후기·커리큘럼·FAQ·아카이브 컨트롤러가 이미 있습니다(`backend` 저장소 `domain/*`). 화면과의 대응은 [확인 필요: 연동 대상 범위]입니다.
- 모집 시즌에는 모집 관리와 지원자 평가 화면의 사용이 많아집니다 [확인 필요: 시즌 중 운영 방식].

## 상태 요약

| 항목 | 내용 |
|---|---|
| 목적 | 운영진용 관리자 콘솔 |
| 저장소 | frontend_admin |
| 스택 | React 19, Vite, Tailwind v4, npm |
| 기준일 확인 | 2026-12-12 기준 백엔드 미연동입니다. 환경 변수 `VITE_API_BASE_URL`이 있으면 해당 서버로 요청합니다. 비어 있으면 개발 서버(`npm run dev`)는 브라우저 안 임시 API가 응답하고 운영 빌드는 요청 전에 오류를 냅니다 |

- 요청 분기는 `src/shared/api/client.ts`에, 임시 API는 `src/shared/api/mock`에 있습니다. `.env.example`에서 `VITE_API_BASE_URL` 값은 비어 있습니다.

| 자료 | 위치 |
|---|---|
| 구조·아키텍처 상세 | frontend_admin 저장소 `CLAUDE.md` |
| 협업 규칙, 검사, lint 억제 목록 | `CONTRIBUTING.md`, `README.md` |
| 설계·명세·화면 문서 지도 | `docs/README.md` |
| 코드 작성 규칙 | `docs/04-code-style.md` |
| 임시 API·임시 DB 정의 | 코드가 정본: `src/shared/api/mock/routes/`(임시 API), `db/schema.sql`·`db/seed.sql`(임시 DB) |
| WBS와 진행 현황 | `docs/01-wbs.md`, `docs/03-wbs-fe.md` |

## 접근성 최소 기준

- 본문 글자 대비는 4.5:1 이상을 유지합니다(마우스 올림처럼 잠깐 생기는 상태만 저장소 명세로 예외 처리합니다).
- 포커스 표시는 대비 3:1 이상에 두께 2px 이상으로 둡니다(예외는 저장소 명세를 따르며 대비와 두께를 모두 포함할 수 있습니다).
- 색만으로 상태(선택, 오류, 완료)를 구분하지 않습니다. 모양·굵기·아이콘·글자를 함께 씁니다.
- 오류는 글자로 알리고 `aria-invalid`로 표시합니다. 빨강 단독으로 나타내지 않습니다.
- `prefers-reduced-motion`을 존중합니다.

위 5가지가 관리자 콘솔의 접근성 원칙입니다. 구체적인 값과 예외의 정본은 확정 상태에 따라 나뉩니다.

- 확정 전: 앱 `docs/05-design-system.md`
- 확정된 것: design-system `admin/`(명세·토큰만 해당하며 컴포넌트 코드는 앱 `src/shared/ui/`가 정본, 결정 0039)
- design-system `home/patterns/accessibility.md`는 웹사이트 기준이므로 관리자 값의 정본으로 쓰지 않습니다(결정 0017, `contracts/design-system-versioning.md`).

- 저장소 명세 예외는 playbook 결정 기록으로 허용한 것만 인정합니다.
  - 항목과 이유는 frontend_admin `docs/05-design-system.md` 6-7절에 적습니다. 확정 뒤에는 design-system `admin/`의 해당 문서에 적습니다.
  - 새 예외에는 새 결정 기록이 필요합니다.
- 2026-12-07 기준 예외(결정 0020)
  - 포커스 표시를 서류 평가 앱과 같은 `slate-400` 1px로 둡니다. 흰 바탕 2.56:1이고 주 버튼만 바깥 2px로 대비와 두께 모두 예외입니다.
  - 서류 평가 탭 보조 글자는 마우스 올림 바탕 위에 놓이는 동안 4.23:1입니다. 평소 흰 바탕에서는 4.61:1입니다.

## 첫 실행

| 순서 | 작업 | 확인 |
|---|---|---|
| 1 | `.nvmrc`의 Node 버전(24.15.0) 사용 | `node --version` |
| 2 | `npm ci`, `npm run dev` 실행 | 개발 서버 기동 |
| 3 | 환경 변수 없이 실행 | 서버 주소 키(`VITE_API_BASE_URL`)가 없으면 임시 API가 응답합니다 |

- 2026-10-31 기준 빌드에는 환경 변수가 필요하지 않습니다.
- PR 검사에 배포 자격 증명을 추가하지 않습니다.

## 구조 요약

| 항목 | 내용 |
|---|---|
| 라우팅 | react-router 미사용. `src/app/App.tsx`의 `ActivePage` 상태로 화면을 전환합니다 |
| 전역 상태 | `App.tsx`의 `useState`를 씁니다. 상태 관리 라이브러리는 없습니다 |
| 레이어 | FSD(`app`, `pages`, `widgets`, `features`, `entities`, `shared`). 별칭 `@/` |
| 출결 모델 | 두 갈래이며 서로 연결되지 않습니다. 출결 작업 전 어느 모델의 화면인지 확인합니다 |

## 페이지 추가 시 고칠 곳

| 순서 | 파일 | 내용 |
|---|---|---|
| 1 | `src/shared/config/activePage.ts` | `ActivePage` 유니온에 ID 추가 |
| 2 | `src/shared/config/pageLabels.ts` | `PAGE_LABELS`에 이름 추가(누락 시 타입 오류) |
| 3 | `src/widgets/sidebar/ui/Sidebar.tsx` | `SIDEBAR_NAV`에 메뉴 추가 |
| 4 | `src/app/App.tsx` | 조건 렌더링 블록 추가 |

- ID 접두사(`att-`, `content-`, `recruiting`, `evaluation`, `system`)는 breadcrumb과 사이드바 섹션 판정에 쓰이므로 규칙을 지킵니다.
- import 별칭을 바꾸면 `vite.config.ts`, `tsconfig.json`, `tsconfig.app.json` 세 파일을 모두 수정합니다.

## 임시 API와 백엔드 연동 시 바꿀 지점

| 항목 | 2026-10-31 기준 | 연동 시 |
|---|---|---|
| 호출 경로 | 화면 → `src/entities/*/api/*Api.ts` → `src/shared/api/client.ts` | 같은 경로 유지 |
| 응답 주체 | `src/shared/api/mock/`가 브라우저 안 임시 DB(SQLite, sql.js)로 응답합니다 | 서버 주소 키를 설정하면 실제 서버로 요청합니다 |
| 임시 DB | `db/schema.sql`, `db/seed.sql` | 실제 DB와 별개이며 연동 후 정리 대상입니다 |
| 타입 | 직접 작성 | 타입 생성 방식 [확인 필요: 관리자 페이지 타입 생성 방식] |

- 연동 시 적용 절차는 `contracts/api.md`, `contracts/auth.md`를 따릅니다.
- 임시 API 경로는 백엔드와 같은 `/api/v1/...` 형식입니다.
- 점수 계산은 화면이 아니라 점수 API가 수행합니다. 화면은 결과만 표시합니다.

## 검증

| 항목 | 명령 | CI 실행 |
|---|---|---|
| ESLint(경고 0개) | `npm run lint` | 실행 |
| 포맷 | `npm run format:check` | 실행 |
| 타입 검사 | `npm run check-types` | 실행 |
| 빌드 | `npm run build` | 실행 |
| 테스트 | `npx tsx --test tests/*.test.ts` | 미실행(PR 전 로컬 실행) |

- 네 검사는 `main`, `dev` 대상 PR에서 독립 job으로 실행됩니다.
- 화면(컴포넌트) 테스트 도구는 없습니다.

### lint 억제 목록 규칙

| 규칙 | 내용 |
|---|---|
| 목록 위치 | 루트 `eslint-suppressions.json`(파일·규칙별 개수) |
| 새 위반 숨기기 | 금지합니다. `--suppress-all`로 목록을 늘리지 않습니다 |
| 기존 위반 수정 시 | `npx eslint . --prune-suppressions`를 실행하고 변경분을 같은 PR에 포함합니다 |
| 전체 미해결 확인 | `npx eslint . --no-suppressions` |

## 백엔드에 아직 없는 역할

| 역할 | 백엔드 | 관리자 페이지 |
|---|---|---|
| `SUPER`, `TEAM` | 있음(`/api/v1/admin/**` 보호) | 있음 |
| `MASTER`, `HOST` | main(운영)에는 없고 dev(다음 릴리스)에 있습니다 | `HOST`가 있으며 사이드바 메뉴 범위만 제한합니다 |
| `CONTENT_ADMIN` | 없음 | 있음(사이드바 메뉴 범위만 제한) |

- 백엔드 역할은 main(운영) `SUPER`·`TEAM`, dev(다음 릴리스) `MASTER`·`SUPER`·`TEAM`·`HOST`로 병기합니다(`contracts/auth.md`와 같은 시점 표기).
- 예시 계정은 개발 빌드 전용이며 백엔드 연동 전에 제거합니다(연동 전 게이트에서 확인).
- 역할 제한은 사이드바에만 적용됩니다. 주소 해시 접근은 막지 않습니다.
- 기본 권한의 원천은 backend `DefaultPermissions`입니다. 저장소 `docs/spec/06-system.md`와 `src/entities/admin-account/model/permissions.ts`는 화면 개발에 쓰는 사본입니다.

## 서류 평가 앱(임시 저장소)

- 목적: 28기 서류 평가(2026-12-21~25) 전용 임시 앱입니다. 저장소는 frontend_recruiting_admin이고 평가 종료일은 2026-12-25이며 28기 모집이 마무리된 뒤 보관합니다(2027-01 예정, 2026-12-26 PM 결정).
- 배포 경로: 관리자 콘솔 버킷의 루트(하위 경로 아님)에 올려 관리자 도메인으로 서비스합니다.
  - 기존 정적 관리자 페이지는 백업한 뒤 지웁니다.
  - 결정 기록은 product-infra `docs/records/decisions.md` "28기 서류 평가 앱 배포 경로"에 있습니다.
- 평가 기간이 끝날 때까지 frontend_admin(관리자 콘솔)은 이 버킷에 배포하지 않습니다. 버킷 버전 관리가 꺼져 있어 루트를 덮어쓰기 전에 백업합니다.
- 백업 위치는 product-infra 비공개 기록에 적고 이 문서에는 적지 않습니다(`process/release.md` "저장소별 환경"의 수동 배포 최소 규칙).
- 평가 종료(2026-12-25) 뒤 관리자 콘솔 복귀(평가 앱 제거와 콘솔 재배포) 여부는 미결입니다. PM이 2026-12-25 전에 정하고 시즌 이슈 P10 항목으로 등록합니다.

### 검증과 29기 전환 계획

- 관리자 콘솔은 백엔드 연동 전에는 임시 API로 배포하지 않습니다(2026-12-12 PM 결정, BOAZ-website/frontend_admin#98). 시연은 개발 서버(`npm run dev`)로 합니다.
  - 임시 API는 사용자 브라우저 안에만 저장하므로 운영진이 입력한 내용이 서버에 남지 않는데도 저장된 것처럼 보입니다.
- 검증은 `npm test`(vitest 5개)로 합니다. 저장소 CI가 없으므로 PR 전에 로컬에서 실행합니다.
- 29기부터는 관리자 콘솔의 서류 평가 탭이 이 앱을 대체합니다(`process/dev-cycle.md` "큰 작업의 완료 QA").
  - 이 탭은 dev(없으면 로컬)에서 역할별 쓰기 QA를 한 뒤 배포합니다.
  - "dev 환경이 없는 신규 앱" 예외는 적용하지 않습니다.
  - 운영에서 쓰기 확인이 필요하면 평가 기능을 끈 채 배포한 뒤 별도 시험 이슈로 진행합니다.
  - PM이 사용 개시를 판정합니다.
- 권한 구분의 정본은 해당 저장소 README이며 배포 규칙은 `process/release.md` "저장소별 환경"을 따릅니다.

## 자주 하는 실수

| 실수 | 예방 |
|---|---|
| 페이지 추가 시 4곳 중 일부만 수정 | 위 표 4개 파일 확인 |
| `import type` 누락 | `verbatimModuleSyntax` 활성. 타입은 `import type` 사용 |
| 미사용 매개변수 | 밑줄 접두사(`_name`) |
| 출결 모델 혼동 | 화면이 속한 모델 먼저 확인 |
| 테스트 미실행 | CI가 실행하지 않으므로 로컬 실행 |
| 브랜치명의 `#` | 명령에서 따옴표로 감싸기 |

## 저장소별 규칙 현황

- 기본 규칙 현황은 `conventions/repos.md`의 저장소 현황 표를 참고합니다.
- 기본 브랜치는 `conventions/repos.md` 기준 `dev`입니다. 저장소 문서의 기본 브랜치 기술은 정정됐습니다(2026-12-01 확인).

## 미결

| 질문 | 결정 필요 주체 | 필요 시점 |
|---|---|---|
| 백엔드 연동 일정과 타입 생성 방식 | PM | 연동 착수 전 |
| `CONTENT_ADMIN` 역할의 백엔드 추가 | PM | 연동 착수 전 |
| 평가 종료 뒤 관리자 콘솔 복귀(평가 앱 제거와 콘솔 재배포) 여부 | PM | 2026-12-25 전 |
