> 담당 역할: Product Engineer | PM
> 최종 검토일: 2026-12-26
> 적용 범위: frontend 저장소(공개 홈페이지)
> 상태: 확정

# 웹사이트

저장소 README에 있는 내용(설치·실행 명령, 폴더 구조)은 복사하지 않고 경로로 가리킵니다.

## 메타

| 항목 | 내용 |
|---|---|
| 담당 역할 | Product Engineer(영역 고정 없음), PM(우선순위·승인) |
| 상태 | 운영 중(2026-11-25 기준) |
| 저장소 | https://github.com/BOAZ-website/frontend |
| 사용자 | 지원자, 예비 지원자, 활동 중인 BOAZ 회원, 외부 방문자 |
| 의존하는 Product | 백엔드 서버(데이터·로그인), 인프라(정적 호스팅·CDN), 디자인 시스템(적용 예정) |
| 제공하는 API·산출물 | 공개 홈페이지(정적 번들) |
| 사용하는 API·산출물 | 백엔드 `/api/v1/...` 공개 API, OpenAPI 스펙(타입 생성), 디자인 시스템 토큰·컴포넌트(예정) |
| 관련 계약 문서 | `contracts/api.md`, `contracts/auth.md`, `contracts/release-order.md`, `contracts/design-system-versioning.md` |

- 디자인 시스템 적용은 ADOPT 미착수이며 2026-12-01 기준 `package.json`에 의존성이 없습니다.

## Product 소개

웹사이트는 BOAZ를 소개하고 신입 기수 모집 지원을 받는 공개 홈페이지입니다. 방문자는 로그인 없이 소개·커리큘럼·FAQ를 보고 지원은 소셜 로그인 후 진행합니다.

| 화면(`src/pages`) | 내용 |
|---|---|
| `home-page` | 메인 |
| `recruiting-page`, `apply-page` | 모집 안내, 지원서 작성 |
| `curriculum-page` | 커리큘럼 |
| `archive-page` | 아카이브(프로젝트·블로그·활동) |
| `faq-page` | FAQ |
| `privacy-page` | 개인정보 처리 |
| `auth-callback-page` | 소셜 로그인 콜백 |

- 모든 데이터는 백엔드 API에서 가져옵니다. 응답 타입은 백엔드 OpenAPI 스펙에서 생성합니다(`src/shared/api/schema.d.ts`).
- 지원서 임시 저장, 내 지원서 조회, 모집 알림 구독 호출이 `END_POINT`에 정의되어 있습니다(`src/shared/api/end-point.ts`).
- 백엔드 DTO 변경이 곧바로 타입 오류로 드러나므로 변경 알림이 중요합니다(`contracts/api.md`).
- 모집 시즌에 접속이 몰립니다. 시즌 전환은 `products/infra.md`를 참고합니다.

## 한눈에 보기

| 항목 | 내용 |
|---|---|
| 목적 | 공개 홈페이지 |
| 저장소 | frontend |
| 스택 | React 19, TypeScript, Vite, Vanilla Extract, React Router v7, TanStack Query, Axios, pnpm |
| 현황 | 운영 중 |
| 명세 위치 | 기능·화면 명세는 팀 Notion 참조 |

| 자료 | 위치 |
|---|---|
| 실행·빌드·린트 명령, 폴더 구조 | frontend 저장소 `README.md` |
| 문서 작성 규칙 | frontend 저장소 `AGENTS.md` |
| 커밋·브랜치·PR 규칙 | `conventions/git.md` |
| 코드 스타일 | 팀 Notion 컨벤션 DB의 FE 문서 |

- 코드 스타일 문서는 현재 유효한 규칙이며 저장소로 옮기기 전까지 정본입니다.
- 시즌이 끝난 뒤 frontend 저장소로 옮깁니다. 위치는 `conventions/repos.md`에 있습니다.

## 접근성 최소 기준

- 본문 글자 대비는 4.5:1 이상을 유지합니다.
- 포커스 표시는 대비 3:1 이상에 두께 2px 이상으로 둡니다(예외는 저장소 명세 기준).
- 색만으로 상태(선택, 오류, 완료)를 구분하지 않습니다. 모양·굵기·아이콘·글자를 함께 씁니다.
- 오류는 글자로 알리고 `aria-invalid`로 표시합니다. 빨강 단독으로 나타내지 않습니다.
- `prefers-reduced-motion`을 존중합니다.

구체적인 값과 예외의 정본은 design-system 저장소의 `home/patterns/accessibility.md`입니다. `dev` 기준이며 `main`에는 `v0.2.0` 릴리스 뒤 반영됩니다. 앱의 미달 현황은 ADOPT 이슈가 정본입니다.

## 첫 실행에 필요한 것

| 순서 | 작업 | 확인 |
|---|---|---|
| 1 | 저장소 `README.md`의 설치·실행 절차 수행 | 개발 서버 기동 |
| 2 | 루트에 `.env` 생성. 키 이름은 `VITE_API_BASE_URL`, `VITE_APP_URL` | 값은 비밀번호 관리자 팀 보관함에서 받습니다. 저장소 커밋 금지 |
| 3 | 타입 재생성이 필요하면 `SWAGGER_BASIC_AUTH` 준비 | 값은 개별 보관 |

- Node 버전은 `dev` CI·배포 기준 24(`.nvmrc`), `main`은 다음 릴리스 전까지 20입니다. pnpm 버전은 CI 기준 10.18.2입니다.
- 설치 시 `prepare` 스크립트가 lefthook 훅을 설치합니다.

## 구조와 규칙

| 항목 | 규칙 |
|---|---|
| 레이어 | FSD: `app`, `pages`, `widgets`, `features`, `entities`, `shared` |
| import 별칭 | `@/` |
| 라우터 위치 | `src/shared/router/`(`app`이 아님) |
| 엔드포인트 상수 | `src/shared/api/end-point.ts`의 `END_POINT` |
| 스타일 | Vanilla Extract. `pnpm lint:css`로 Stylelint 검사 |
| React Compiler | Babel 플러그인으로 활성화 |

- 하위 레이어가 상위 레이어를 import하지 않습니다.
  - 2026-11-25 기준 `eslint.config.js`에 레이어 간 import를 막는 규칙이 없어 ESLint로 강제되지 않습니다.

## API 타입 생성

- 응답 타입은 직접 작성하지 않습니다. 백엔드 OpenAPI 스펙에서 생성한 `src/shared/api/schema.d.ts`를 `src/shared/api/types.ts`가 별칭으로 내보냅니다.
- `schema.d.ts`는 직접 수정하지 않습니다. 백엔드 DTO가 바뀌면 `pnpm generate:types`로 재생성합니다.
- 호출 헬퍼(`get`, `post`, `put`, `patch`, `del`)는 `src/shared/api/client.ts`에 있으며 응답의 `data` 안쪽 타입만 다룹니다.
- 재생성 절차, 알림 책임, 응답 형식은 `contracts/api.md`에 있습니다.

## 인증 처리

- 소셜 로그인 후 받은 access token을 `Authorization: Bearer` 헤더로 전송합니다.
- 401 응답 시 토큰을 재발급한 뒤 실패한 요청을 재시도합니다.
- 상세 내용은 `contracts/auth.md`에 있습니다.

## 커밋 훅 주의

| 훅 | 동작 | 주의 |
|---|---|---|
| pre-commit | `pnpm lint`, `pnpm format`, `pnpm lint:css` 병렬 실행 | `pnpm format`이 결과를 자동으로 스테이징합니다(`stage_fixed`). 커밋에 포맷 변경이 섞일 수 있습니다 |
| commit-msg | `commitlint.config.ts`로 `type: 설명 (#이슈번호)` 검사(이슈 번호는 2026-12-13부터 필수) | 허용 type은 결정 0022의 11종(feat fix docs style refactor test chore ci build perf revert)이며 소문자만 씁니다. merge 메시지, `git revert` 기본 메시지, `fixup!`·`squash!`·`amend!`는 검사 없이 통과합니다 |
| pre-push | `pnpm check-types` | 타입 오류 시 push 실패 |

- 커밋 전에 `git status`로 의도하지 않은 포맷 변경이 포함됐는지 확인합니다.
- `--no-verify`는 사용하지 않습니다.
- 이슈 번호 `(#이슈번호)`는 2026-11-25 기준 훅이 강제하지 않습니다. 통일 기준과의 차이는 `conventions/repos.md`의 저장소 현황을 참고합니다.

## PR 전 점검

| 항목 | 명령 | CI 실행 |
|---|---|---|
| ESLint | `pnpm lint` | 실행 |
| Stylelint | `pnpm lint:css` | 실행 |
| 타입 검사 | `pnpm check-types` | 실행 |
| 테스트 | `pnpm test`(커버리지는 `pnpm test:coverage`) | 실행(`test:coverage`) |
| 빌드 | `pnpm build` | 실행 |
| 포맷 | `pnpm format` | 미실행(훅에서만) |

- CI는 `dev`·`main` 대상 PR과 `dev`·`main` push에서 실행합니다. push 실행은 기준 브랜치 커버리지를 Codecov에 올립니다. `main`의 push 실행은 `dev` 변경이 `main`에 릴리스된 뒤부터 적용됩니다(지금 `main` CI는 PR에서만 실행).
- 테스트는 Vitest·Testing Library·jsdom을 쓰며 소스 옆 `*.test.ts(x)`에 둡니다. Node 버전은 `^22.22.2`·`^24.15.0`·`>=26`(`.nvmrc`는 24)입니다.
  - PR에는 Codecov와 `coverage-reportbot` 커버리지 댓글이 붙습니다(정보 표시이며 머지를 막지 않습니다, `conventions/repos.md` "룰셋 표준").

## 배포와 되돌리기

| 항목 | 내용 |
|---|---|
| 배포 경로 | `main` push → 워크플로 `deploy-www.yml`: 빌드 → S3 동기화 → `index.html`을 no-cache로 마지막에 교체 → CloudFront 캐시 무효화 |
| 빌드 환경 변수 | `VITE_API_BASE_URL`, `VITE_APP_URL`(GitHub 저장소 변수) |
| 승인 | 배포 job이 `production` 환경을 사용합니다. 2026-11-25 기준 환경 승인자는 서비스운영팀(`2nd-PMO` 팀)입니다. 본인 승인 금지, 관리자 우회 금지이며 배포 브랜치는 `main`만 허용합니다 |
| 확인 방법 | 배포 후 고정 체크리스트(`process/release.md`)로 확인합니다 |
| 되돌리는 방법 | 되돌리기(revert) PR을 `main`에 머지해 재배포하는 것이 정식 절차입니다. 워크플로에 롤백 전용 절차는 없습니다 |
| 되돌리기 승인 | 평소대로 운영 배포 승인 규칙(`process/release.md`)을 적용합니다. 긴급해도 승인을 생략할 수 없습니다. 관리자 우회 금지 설정이고 승인 팀 인원이 3명이라 빠르게 승인할 수 있습니다 |

- 배포 경로
  - 해시가 붙은 이전 파일은 지우지 않고 나머지만 삭제 반영합니다.
  - 실행 중인 배포는 취소하지 않습니다.
- 확인 방법
  - 메인 페이지와 모집 페이지가 열립니다.
  - 브라우저 콘솔 오류가 없습니다.
  - `index.html`이 no-cache입니다.
  - 참조 JS·CSS가 200과 올바른 MIME 유형으로 응답합니다.
  - 없는 정적 파일 요청이 404입니다.
- 되돌리는 방법
  - 배포는 `main` push마다 빌드해 S3를 덮어쓰고 캐시를 무효화합니다.
  - 되돌리기 전용 워크플로(Rollback WWW)는 `dev`에만 있고 운영에는 반영되지 않았습니다.
- 백엔드 변경과 함께 배포할 때 순서는 `contracts/release-order.md`를 따릅니다.

### 새 배포 방식(운영 반영 뒤 적용)

위 표는 지금 운영(`main`)의 예전 방식입니다. 새 방식은 BOAZ-website/frontend#212에서 만든 것으로 S3 잠금, 배포 기록, 공개 파일 체크섬 이력, 빌드 없는 되돌리기를 포함합니다.

- 새 방식은 `dev` → `main` 릴리스(BOAZ-website/frontend#225)로 운영에 반영됩니다. 그 뒤 위 표의 "배포 경로", "되돌리는 방법"을 대신합니다.
- 버킷 상태, 평소 절차, 실패 단계별 조치, 잠금 수동 삭제의 정본은 frontend [`.github/www-deploy-runbook.md`](https://github.com/BOAZ-website/frontend/blob/dev/.github/www-deploy-runbook.md)입니다.
- 이 절에는 사람이 판단할 기준만 둡니다.

| 항목 | 기준 |
|---|---|
| 첫 운영 배포 | `dev` 전체 릴리스로 2026-12-26~27에 합니다(결정 2026-12-10) |
| 첫 운영 배포를 되돌릴 때 | 되돌리기 워크플로를 쓸 수 없어 revert PR로 되돌립니다. 화면 변경만 되돌리고 배포 방식 파일(`deploy-www.yml`, `rollback-www.yml`, `scripts/www-*.sh`)은 남기는 것이 기본입니다 |
| 되돌릴지 판단 | 배포 후 점검 결과에 따라 판단합니다. 참조 파일 오류가 계속되면 되돌리고 캐시 헤더만 틀리면 고쳐서 다시 배포합니다. 화면이 계속 깨지면 `process/incident.md` 기준으로 장애를 판단합니다 |
| 되돌리기 승인 | 위 표 "되돌리기 승인"과 같습니다. 승인자가 응답하지 않으면 `process/release.md` "운영 배포 승인"의 무응답 규칙을 따르며 따로 대리자를 두지 않습니다 |
| 변수 두 개 | `BOOTSTRAP_PUBLIC_SUMS`(첫 운영 배포 기준선), `ALLOW_PUBLIC_OVERWRITE`(공개 파일 내용 변경)는 `production` 환경 변수로 두고 저장소 관리자가 설정·삭제합니다. 쓰고 나면 바로 지우고 지웠는지 확인합니다 |

- 첫 운영 배포
  - #212만 먼저 내는 경로는 릴리스 규칙에 없습니다.
  - 함께 나가는 화면 변경은 BOAZ-website/frontend#254뿐입니다.
  - 배포일(2026-12-26~27)은 배포 금지 기간이 끝난 뒤 서류·최종 발표일을 피해 잡은 날짜입니다.
- 첫 운영 배포를 되돌릴 때 릴리스를 통째로 revert하면 예전 워크플로의 `sync --delete`가 배포 기록(`_deploys/`)을 지웁니다. 세부는 frontend 런북을 참고합니다.
- 운영 버킷 이름과 CloudFront 배포 ID는 공개 저장소에 적지 않습니다(`conventions/doc-writing.md`). 비공개 위치는 `conventions/record-locations.md`에 있습니다.

## 자주 하는 실수

| 실수 | 결과 | 예방 |
|---|---|---|
| `schema.d.ts` 직접 수정 | 재생성 시 변경 소실 | 백엔드 DTO 변경 후 재생성 |
| 백엔드 DTO 변경 후 재생성 누락 | 타입과 실제 응답 불일치 | PR 본문의 "프론트엔드 타입 재생성 필요" 확인 |
| 라우터를 `app`에서 찾음 | 파일 못 찾음 | `src/shared/router/` 확인 |
| 엔드포인트 문자열 직접 기재 | 경로 중복·불일치 | `END_POINT` 상수 사용 |
| 훅의 자동 포맷 결과 미확인 | 무관한 변경이 PR에 포함 | 커밋 전 diff 확인 |

## 미결

| 질문 | 결정 필요 주체 | 필요 시점 |
|---|---|---|
| 레이어 의존 방향의 자동 검사 여부 | Product Engineer | 27&28기 온보딩 전 |
