> 담당 역할: Product Engineer | PM
> 최종 검토일: 2026-12-10
> 적용 범위: frontend 저장소(공개 홈페이지)
> 상태: 확정

# 웹사이트

저장소 README에 있는 내용(설치·실행 명령, 폴더 구조)은 복사하지 않고 경로로 가리킴

## 메타

| 항목 | 내용 |
|---|---|
| 담당 역할 | Product Engineer(영역 고정 없음), PM(우선순위·승인) |
| 상태 | 운영 중(2026-11-25 기준) |
| 저장소 | https://github.com/BOAZ-website/frontend |
| 사용자 | 지원자, 예비 지원자, 활동 중인 BOAZ 회원, 외부 방문자 |
| 의존하는 Product | 백엔드 서버(데이터·로그인), 인프라(정적 호스팅·CDN), 디자인 시스템(적용 예정) |
| 제공하는 API·산출물 | 공개 홈페이지(정적 번들) |
| 사용하는 API·산출물 | 백엔드 `/api/v1/...` 공개 API, OpenAPI 스펙(타입 생성), 디자인 시스템 토큰·컴포넌트(예정. ADOPT 미착수이며 2026-12-01 기준 `package.json`에 의존성 없음) |
| 관련 계약 문서 | `contracts/api.md`, `contracts/auth.md`, `contracts/release-order.md`, `contracts/design-system-versioning.md` |

## Product 소개

웹사이트는 BOAZ를 소개하고 신입 기수 모집 지원을 받는 공개 홈페이지. 방문자는 로그인 없이 소개·커리큘럼·FAQ를 보고, 지원은 소셜 로그인 후 진행함

| 화면(`src/pages`) | 내용 |
|---|---|
| `home-page` | 메인 |
| `recruiting-page`, `apply-page` | 모집 안내, 지원서 작성 |
| `curriculum-page` | 커리큘럼 |
| `archive-page` | 아카이브(프로젝트·블로그·활동) |
| `faq-page` | FAQ |
| `privacy-page` | 개인정보 처리 |
| `auth-callback-page` | 소셜 로그인 콜백 |

- 모든 데이터는 백엔드 API에서 가져옴. 응답 타입은 백엔드 OpenAPI 스펙에서 생성(`src/shared/api/schema.d.ts`)
- 지원서 임시 저장, 내 지원서 조회, 모집 알림 구독 호출이 `END_POINT`에 정의되어 있음(`src/shared/api/end-point.ts`)
- 백엔드 DTO 변경이 곧바로 타입 오류로 드러나므로 변경 알림이 중요(`contracts/api.md`)
- 모집 시즌에 접속이 몰림. 시즌 전환은 `products/infra.md`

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
| 코드 스타일 | 팀 Notion 컨벤션 DB의 FE 문서(현재 유효한 규칙이며 저장소로 옮기기 전까지 정본. 시즌이 끝난 뒤 frontend 저장소로 옮김. 위치는 `conventions/repos.md`) |

## 접근성 최소 기준

- 본문 글자 대비 4.5:1 이상
- 포커스 표시 대비 3:1 이상이며 두께 2px 이상(예외는 저장소 명세)
- 색만으로 상태(선택, 오류, 완료)를 구분하지 않음. 모양·굵기·아이콘·글자를 함께 씀
- 오류는 글자로 알리고 `aria-invalid`로 표시하며, 빨강 단독으로 나타내지 않음
- `prefers-reduced-motion`을 존중함

구체적인 값과 예외의 정본은 design-system 저장소(`home/patterns/accessibility.md`, `dev` 기준. `main`은 `v0.2.0` 릴리스 뒤). 앱의 미달 현황은 ADOPT 이슈가 정본

## 첫 실행에 필요한 것

| 순서 | 작업 | 확인 |
|---|---|---|
| 1 | 저장소 `README.md`의 설치·실행 절차 수행 | 개발 서버 기동 |
| 2 | 루트에 `.env` 생성. 키 이름은 `VITE_API_BASE_URL`, `VITE_APP_URL` | 값은 비밀번호 관리자 팀 보관함에서 받음. 저장소에 커밋 금지 |
| 3 | 타입 재생성이 필요하면 `SWAGGER_BASIC_AUTH` 준비 | 값은 개별 보관 |

- Node 버전은 CI 기준 20, pnpm 버전은 CI 기준 10.18.2
- 설치 시 `prepare` 스크립트가 lefthook 훅을 설치함

## 구조와 규칙

| 항목 | 규칙 |
|---|---|
| 레이어 | FSD: `app`, `pages`, `widgets`, `features`, `entities`, `shared` |
| import 별칭 | `@/` |
| 라우터 위치 | `src/shared/router/`(`app`이 아님) |
| 엔드포인트 상수 | `src/shared/api/end-point.ts`의 `END_POINT` |
| 스타일 | Vanilla Extract. `pnpm lint:css`로 Stylelint 검사 |
| React Compiler | Babel 플러그인으로 활성화 |

- 하위 레이어가 상위 레이어를 import하지 않음 (2026-11-25 기준 `eslint.config.js`에 레이어 간 import를 막는 규칙 없음. ESLint로 강제되지 않음)

## API 타입 생성

- 응답 타입은 직접 작성하지 않음. 백엔드 OpenAPI 스펙에서 생성한 `src/shared/api/schema.d.ts`를 `src/shared/api/types.ts`가 별칭으로 내보냄
- `schema.d.ts`는 수정 금지. 백엔드 DTO가 바뀌면 `pnpm generate:types`로 재생성
- 호출 헬퍼(`get`, `post`, `put`, `patch`, `del`)는 `src/shared/api/client.ts`. 응답의 `data` 안쪽 타입만 다룸
- 재생성 절차, 알림 책임, 응답 형식: `contracts/api.md`

## 인증 처리

- 소셜 로그인 후 받은 access token을 `Authorization: Bearer` 헤더로 전송
- 401 응답 시 토큰 재발급 후 실패한 요청을 재시도
- 상세: `contracts/auth.md`

## 커밋 훅 주의

| 훅 | 동작 | 주의 |
|---|---|---|
| pre-commit | `pnpm lint`, `pnpm format`, `pnpm lint:css` 병렬 실행 | `pnpm format`이 결과를 자동으로 스테이징(`stage_fixed`). 커밋에 포맷 변경이 섞일 수 있음 |
| commit-msg | `commitlint.config.ts`로 `type: 설명` 검사 | 허용 type 12종(feat fix refactor docs init style chore test deploy add del types) |
| pre-push | `pnpm check-types` | 타입 오류 시 push 실패 |

- 커밋 전 `git status`로 의도하지 않은 포맷 변경 포함 여부 확인
- `--no-verify` 사용 금지
- 이슈 번호 `(#이슈번호)`는 2026-11-25 기준 훅이 강제하지 않음. 통일 기준과의 차이는 `conventions/repos.md`의 저장소 현황 참조

## PR 전 점검

| 항목 | 명령 | CI 실행 |
|---|---|---|
| ESLint | `pnpm lint` | 실행 |
| Stylelint | `pnpm lint:css` | 실행 |
| 타입 검사 | `pnpm check-types` | 실행 |
| 빌드 | `pnpm build` | 실행 |
| 포맷 | `pnpm format` | 미실행(훅에서만) |

- CI는 `dev` 대상 PR에서 실행
- 테스트 프레임워크 없음

## 배포와 되돌리기

| 항목 | 내용 |
|---|---|
| 배포 경로 | `main` push → 워크플로 `deploy-www.yml`: 빌드 → S3 동기화 → `index.html`을 no-cache로 마지막에 교체 → CloudFront 캐시 무효화. 해시가 붙은 이전 파일은 지우지 않고 나머지만 삭제 반영함. 실행 중인 배포는 취소하지 않음 |
| 빌드 환경 변수 | `VITE_API_BASE_URL`, `VITE_APP_URL`(GitHub 저장소 변수) |
| 승인 | 배포 job이 `production` 환경을 사용. 2026-11-25 기준 환경 승인자는 서비스운영팀(`2nd-PMO` 팀)으로 설정됨. 본인 승인 금지, 관리자 우회 금지, 배포 브랜치는 `main`만 허용 |
| 확인 방법 | 배포 후 고정 체크리스트: 메인 페이지와 모집 페이지 열림, 브라우저 콘솔 오류 없음, `index.html` no-cache, 참조 JS·CSS가 200과 올바른 MIME 유형, 없는 정적 파일 요청이 404(`process/release.md`) |
| 되돌리는 방법 | 되돌리기(revert) PR을 `main`에 머지해 재배포하는 것이 정식 절차. 워크플로에 롤백 전용 절차는 없으며, 배포가 `main` push마다 빌드해 S3를 덮어쓰고 캐시를 무효화함. 되돌리기 전용 워크플로(Rollback WWW)는 `dev`에만 있고 운영에는 반영되지 않음 |
| 되돌리기 승인 | 평소대로 운영 배포 승인 규칙(`process/release.md`) 적용. 긴급해도 승인 생략 불가. 관리자 우회 금지 설정이고 승인 팀 인원이 3명이라 빠르게 승인 가능 |

- 백엔드 변경과 함께 배포할 때 순서: `contracts/release-order.md`

### 새 배포 방식 런북(운영 반영 뒤 적용)

위 표는 지금 운영(`main`)의 예전 방식임. 새 방식(BOAZ-website/frontend#212: S3 잠금, 배포 기록, 공개 파일 체크섬 이력, 빌드 없는 되돌리기)은 `dev`에만 있고, `dev` → `main` 릴리스(BOAZ-website/frontend#225)로 운영에 반영되면 이 절이 위 표의 "배포 경로", "되돌리는 방법"을 대신함. 근거는 frontend `dev`의 `deploy-www.yml`·`rollback-www.yml`·`scripts/www-lock.sh`·`scripts/www-postcheck.sh`와 BOAZ-website/frontend#225의 dev 버킷 리허설 결과(2026-12-10). 동작이 이 절과 다르면 워크플로 코드와 주석이 맞음

#### 버킷에 남는 상태

| 키 | 뜻 |
|---|---|
| `_deploys/live.txt` | 전환이 끝까지 끝난 배포 ID |
| `_deploys/pending.txt` | 전환 중인 배포 ID. 끝나면 지움. 남아 있으면 배포나 되돌리기가 도중에 멈춘 것 |
| 루트 `index.html`의 `<meta name="boaz-deploy">` | 실제로 서비스 중인 배포 ID(브라우저에서 확인 가능) |
| `_deploys/<배포 ID>/` | 배포 기록: 공개 파일·`index.html` 사본, `prev.txt`(직전 서비스 배포), `manifest.txt`(해시 파일 목록, 마지막에 올려 기록 완료 표시) |
| `_deploys/lock` | 배포·되돌리기 잠금. 본문은 `<실행 ID>-<시도 번호>` |
| `_deploys/rollbacks/<실행 ID>.txt` | 되돌리기 실행 기록(from, to, pending) |

- 배포 순서: 덮어쓰기 검사 → 해시 파일 → 배포 기록 → pending → 체크섬 이력(`public-sums.txt`) → 공개 파일 → `index.html` → CloudFront 무효화(`/*`) → live → pending 삭제 → 배포 후 점검 → 정리
- 정리 단계는 최근 배포 3개, 7일 안의 배포, 이번 배포와 live·prev·pending 배포가 쓰는 해시 파일을 남김. 공개 파일은 지우지 않음
- 문제가 생기면 조치 전에 live, pending, 루트 `index.html`의 `boaz-deploy` 세 값을 먼저 확인함

#### 평소 절차

| 상황 | 절차 |
|---|---|
| 평소 배포 | `main` push로 `deploy-www.yml` 실행(`production` 승인). 승인 전에 실행의 대상 커밋을 확인함 |
| 첫 운영 배포(기준선) | 운영에는 배포 기록과 체크섬 이력이 없어 그대로 실행하면 "기준선 배포라면 BOOTSTRAP…" 오류로 멈춤. 변수 `BOOTSTRAP_PUBLIC_SUMS=true`를 두고 한 번 배포한 뒤 바로 지움. 이 변수는 운영 공개 파일을 검증 없이 덮어쓰므로, 배포 전에 운영 버킷의 공개 파일과 빌드 결과(`dist`)의 공개 파일 차이를 확인함 |
| 첫 운영 배포가 잘못됐을 때 | 직전 기록이 없어 되돌리기 워크플로를 쓸 수 없음. 위 표의 되돌리기(revert PR) 방식으로 되돌림. 첫 운영 배포는 `dev` 전체 릴리스로 하며(결정 2026-12-10, #212만 먼저 내는 경로는 릴리스 규칙에 없음), 되돌릴 때는 릴리스 머지 전체를 revert함. 함께 나가는 화면 변경은 chunk 새로고침 안내(BOAZ-website/frontend#254)뿐이라 전체 revert로 잃는 것이 적음. 릴리스가 공개 파일 내용을 바꿨다면 revert 배포는 체크섬 이력에 막히므로 `ALLOW_PUBLIC_OVERWRITE=true`를 한 번 씀 |
| 첫 운영 배포에서 처음 확인하는 것 | CloudFront 무효화, 배포 후 점검, 배포 역할의 무효화 권한은 리허설에서 확인하지 못함. 첫 배포 뒤 아래 "첫 운영 배포 뒤 확인"을 함. 시점은 배포 금지 기간이 끝난 뒤 서류·최종 발표일을 피한 2026-12-26~27 |
| 되돌리기 | Actions에서 `Rollback WWW`를 수동 실행(`production` 승인, 승인 규칙은 위 표 "되돌리기 승인". 승인자가 응답하지 않으면 `process/release.md` "운영 배포 승인"의 무응답 규칙을 따르며 따로 대리자를 두지 않음). 배포 ID를 비우면 대상은 다음과 같음: pending이 있고 live와 다르면 live, 그 밖에는 live의 `prev.txt`(지금 버전 직전에 서비스 중이던 배포), live가 없으면 멈춤. 되돌린 뒤 더 이전 배포로 가려면 빈 입력으로 새 실행을 시작함(같은 실행의 Re-run은 처음 고른 대상을 다시 씀). 대상이 확실하면 `_deploys/` 아래 폴더 이름(예: `20261129T001500Z-abc1234`)을 직접 입력함. 직접 입력은 `manifest.txt`가 있는 배포면 서비스된 적 없는 배포도 받으므로 대상을 확인하고 입력함 |
| 되돌린 뒤 확인 | 되돌리기에는 배포 후 점검이 없음. 로컬에서 `scripts/www-postcheck.sh`를 실행하거나 `boaz-deploy` 값과 주요 페이지를 직접 확인함. 되돌리기는 공개 파일도 대상 배포의 사본으로 덮어쓰지만, 그 뒤 배포가 새로 추가한 공개 파일은 지우지 않고 체크섬 이력도 바꾸지 않음. 열린 탭 일부는 새로고침 안내 화면이 뜰 수 있으며 수동 새로고침으로 해결됨 |
| 배포와 되돌리기가 겹침 | 두 워크플로는 동시 실행 그룹이 달라 함께 승인될 수 있고, 잠금으로만 하나씩 실행됨. 뒤 실행은 최대 26분 기다림 |
| 공개 파일(`public/`) 변경 | 체크섬 이력과 내용이 다르면 배포가 막힘. 이미지는 새 이름으로 추가하고 참조(`landing.html`, `index.html`)를 바꾸는 것이 기본. `landing.html`은 홈 화면이 이 이름으로 불러오므로 이름을 바꿀 수 없어, 내용을 고칠 때마다 `ALLOW_PUBLIC_OVERWRITE=true`로 한 번 배포함. `public/`에서 지운 파일은 정리 단계가 지우지 않으므로 버킷에서 직접 지움 |
| 공개 파일을 바꾸는 PR | CI가 이 검사를 하지 않아 `main` 배포 때 처음 드러남. PR 본문에 `public/` 변경과 `ALLOW_PUBLIC_OVERWRITE` 필요 여부를 적고 배포 승인자에게 알림 |
| 공개 파일을 바꾼 배포를 되돌린 뒤 예전 내용으로 다시 배포 | 체크섬 이력은 바뀐 내용 그대로라 막힘(의도된 동작). `ALLOW_PUBLIC_OVERWRITE=true`를 한 번 씀 |
| 변수 두 개 | `BOOTSTRAP_PUBLIC_SUMS`, `ALLOW_PUBLIC_OVERWRITE`는 `production` 환경 변수로 두고 저장소 관리자가 설정·삭제함. 배포가 끝나면 바로 지우고 지웠는지 확인함. `ALLOW_PUBLIC_OVERWRITE`를 남기면 이후 배포의 공개 파일 검사가 경고로만 끝나고, `BOOTSTRAP_PUBLIC_SUMS`를 남기면 이력이 사라졌을 때 검증 없이 진행함 |
| 예전 방식으로 올린 해시 파일 | 어느 배포 기록에도 없어 정리 단계가 지우지 않음. 첫 운영 배포 뒤 한 번 수동으로 정리함(BOAZ-website/frontend#225) |

#### 실패 단계별 조치

| 멈춘 곳 | 남는 상태 | 사용자 영향 | 조치 |
|---|---|---|---|
| 배포: 빌드, 잠금 획득, 업로드 전 검사(읽기 오류, 공개 파일 변경, 이력 없음) | 바뀐 것 없음 | 없음 | 원인을 고치고 다시 배포. 잠금 획득 실패는 아래 "잠금이 남음" |
| 배포: 해시 파일부터 공개 파일까지(`index.html` 교체 전) | 배포 기록까지 올린 뒤라면 pending=새 배포(그 전이면 pending 없음). live와 `index.html`은 그대로 | 거의 없음(새 해시 파일과 공개 파일만 추가됨) | 같은 실행 Re-run. 되돌리기 필요 없음 |
| 배포: `index.html` 교체 뒤, 무효화나 live 기록 전 | pending=새 배포, `index.html`=새 배포, live=예전 배포 | 새 버전이 서비스 중일 수 있고 캐시에 예전·새 버전이 섞임 | 같은 실행 Re-run이 기본. 빈 입력 되돌리기는 live(예전 배포)로 가므로 예전 버전으로 돌리려 할 때만 씀 |
| 배포 후 점검 실패 | live=새 배포, pending 없음. 정리 단계는 건너뜀 | `index.html` 대기 5분 초과는 CDN 지연일 수 있음. 참조 파일 404·MIME 오류는 빈 화면 | 점검을 다시 해 봄. 참조 파일 오류가 계속되면 되돌리기(빈 입력=prev), 캐시 헤더만 틀리면 고쳐서 다시 배포. 화면이 계속 깨지면 `process/incident.md` 기준으로 장애 판단 |
| 배포: 정리 단계 실패 | 배포는 정상 | 없음 | 조치 없음. 다음 배포가 다시 정리함 |
| 되돌리기: 대상 형식 오류, `manifest.txt` 없음 | 바뀐 것 없음 | 없음 | 배포 ID를 다시 입력 |
| 되돌리기: 해시 파일 누락 | 실행 기록과 pending=대상이 남음. live와 `index.html`은 그대로 | 없음 | 다른 배포 ID를 직접 입력해 새로 실행. 빈 입력으로 새로 실행하면 pending이 live와 달라 지금 live로 "복원"되므로 원하는 결과가 아님 |
| 되돌리기: 복사나 무효화 도중 실패 | pending=대상. 공개 파일과 `index.html`이 일부 바뀌었을 수 있음 | 섞일 수 있음 | 같은 실행 Re-run(처음 기록을 다시 씀). 새 실행이 아님 |
| 되돌리기 Re-run이 "이 롤백 이후 다른 전환이 있었음"으로 멈춤 | 바뀐 것 없음 | 없음 | 새 실행으로 대상을 다시 고름 |
| 잠금이 남음(실행 강제 종료) | `_deploys/lock` 남음 | 다음 실행이 26분 기다린 뒤 멈춤 | 같은 실행 Re-run은 그 잠금을 바로 넘겨받음. 45분이 지난 잠금은 다음 실행이 넘겨받음. 급하면 아래 수동 삭제 |

- 되돌리기 Re-run 로그의 "현재: A → B"에서 A는 지금 서비스 중인 배포가 아니라 처음 실행 기록의 출발 배포임(표시만 다름)

#### 잠금 수동 삭제

정상 해제와 같이 읽은 응답의 ETag로 조건부 삭제함. 조건 없이 지우면 그 사이 잠금을 잡은 새 실행의 잠금까지 지울 수 있음

1. Actions에서 실행 중이거나 승인 대기 중인 `deploy-www`, `Rollback WWW`가 없는지 확인
2. 관리자 자격 증명으로 잠금 본문과 ETag를 한 번에 읽음: `aws s3api get-object --bucket <운영 버킷> --key _deploys/lock held.txt --query ETag --output text`
3. `held.txt`의 실행 ID가 끝난 실행인지 Actions에서 확인
4. `aws s3api delete-object --bucket <운영 버킷> --key _deploys/lock --if-match <2의 ETag>`. 조건 실패(412)면 그 사이 다른 실행이 잡은 것이므로 지우지 않고 1부터 다시 함
5. 위 "버킷에 남는 상태"의 세 값을 확인한 뒤 Re-run 또는 되돌리기

#### 첫 운영 배포 뒤 확인

- 배포 후 점검(`scripts/www-postcheck.sh`) 통과와 CloudFront 무효화 완료
- 루트 `index.html`의 `boaz-deploy`가 `live.txt`와 같고 `pending.txt`가 없음
- CloudFront 4xx·5xx와 `/assets/` 403·404가 늘지 않음(홈페이지 CDN 4xx 경보)

- 운영 버킷 이름과 CloudFront 배포 ID는 공개 저장소에 적지 않음(`conventions/doc-writing.md`). 비공개 위치는 `conventions/record-locations.md`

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
