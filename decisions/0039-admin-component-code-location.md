> 담당 역할: PM
> 최종 검토일: 2026-12-26
> 적용 범위: design-system, frontend_admin
> 상태: 확정

# 0039 관리자 콘솔 컴포넌트 코드를 앱 저장소에 둠

결정 기록 형식은 MADR을 차용함

## 상태

| 항목 | 값 |
|---|---|
| 상태 | 채택 |
| 결정일 | 2026-12-26 |
| 결정자(역할) | PM |
| 의견을 준 역할 | 없음(AI 도구 검토만 거침) |

- 관련 이슈: #318
- 보충 범위: 결정 0017의 "관리자 콘솔 값과 화면 조각은 확정 전까지 `frontend_admin`이 정하고, 확정된 것부터 `admin/`으로 옮김"에서 "화면 조각"의 범위를 명세로 한정함. 0017의 나머지는 그대로임

## 배경

- 0017은 "화면 조각을 `admin/`으로 옮김"이라고만 적어 컴포넌트 코드까지 옮기는지 정하지 않음. 문서마다 다르게 적혀 있음
  - 코드도 옮김: design-system `admin/README.md`, `docs/wbs/50-adopt.md`, design-system#98 "앞으로 진행 순서" 5번
  - 코드는 옮기지 않음: frontend_admin `docs/05-design-system.md` 5-1절
- 2026-12-26 기준 관리자 콘솔 컴포넌트를 쓰는 앱은 `frontend_admin` 하나뿐임
- 두 저장소의 스타일 방식이 다름

| 항목 | design-system | frontend_admin |
|---|---|---|
| 스타일 방식 | CSS Modules, `--boaz-*` 변수 | Tailwind v4 클래스 |
| 배포 | `v*` 태그. 앱이 태그 버전을 올려야 반영됨 | 앱 배포와 같이 반영됨 |

- frontend_admin의 Tailwind 설정은 앱 소스만 읽음(`src/app/styles/tailwind.css`). 클래스 문자열을 가진 컴포넌트를 패키지로 옮기면 빌드는 통과하고 화면에서만 스타일이 빠질 수 있음

## 선택지

| 선택지 | 내용 | 장점 | 단점 | 채택 | 탈락 사유 |
|---|---|---|---|---|---|
| A | 확정된 컴포넌트 코드를 design-system `admin/src/components/`로 옮기고 패키지로 배포 | 명세·코드·미리보기가 한 저장소에 모임 | 앱 하나를 위해 수정마다 design-system 릴리스와 앱 버전 올리기가 필요함. Tailwind 클래스 스캔, Radix·lucide-react peer 의존성, 키보드 포커스 방식(`data-keyboard-focus`)을 패키지가 떠안음 | 아니오 | 함께 쓰는 앱이 없어 얻는 것보다 운영 부담이 큼 |
| B | 코드는 `frontend_admin` `src/shared/ui/`에 두고, design-system `admin/`에는 확정된 명세·토큰만 둠 | 컴포넌트 수정이 앱 PR 하나로 끝남. 관리자 명세는 design-system에 모임 | 명세와 코드가 어긋나도 자동으로 잡히지 않음 | 예 | 해당 없음 |
| C | 명세·토큰·코드를 모두 앱 저장소에만 둠 | 관리 위치가 한곳임 | 관리자 명세가 design-system에 모이지 않음 | 아니오 | 0017 선택지 C와 같은 이유 |

- 이전에 시도한 것: 없음. 지금까지 `admin/`으로 옮긴 코드는 없음

## 결정

- 선택지 B를 채택함
- 관리자 콘솔 컴포넌트 코드의 정본은 `frontend_admin` `src/shared/ui/`임. design-system에 관리자 컴포넌트 코드를 두지 않음
- design-system `admin/`에는 확정된 관리자 명세(`admin/components/`, `admin/patterns/`)와 토큰(`admin/tokens/`)만 둠
- 관리자 토큰을 패키지로 내보내는 방법(`./admin` export 여부)은 `admin/tokens/`에 첫 토큰을 옮길 때 정함
- 명세와 코드가 어긋나지 않게 다음을 지킴
  - `admin/` 명세 파일 첫머리에 대응하는 코드 경로(`frontend_admin/src/shared/ui/<이름>/`)를 적음
  - `src/shared/ui/`를 바꾸는 frontend_admin PR은 대응하는 `admin/` 명세를 같이 고치거나, 고칠 필요가 없다고 PR 본문에 적음
- 고친 문서: `products/design-system.md`, `products/admin.md`, `contracts/design-system-versioning.md`

## 근거

- 관리자 콘솔 컴포넌트를 쓰는 앱이 하나라 패키지로 나눠도 재사용 이득이 없음
- 기수마다 담당자가 바뀌므로 수정 경로가 짧아야 인계가 쉬움. 패키지로 나누면 릴리스 권한과 절차가 인계되지 않았을 때 관리자 화면 수정이 막힘
- 감수하는 위험
  - 명세와 코드가 어긋나도 리뷰 말고는 잡을 수단이 없음. 어긋남이 반복되면 명세 값과 앱 설정을 대조하는 CI 검사를 추가함
  - design-system Storybook에서 관리자 컴포넌트를 볼 수 없음. 화면 확인은 앱에서 함

## 후속

| 저장소 | 할 일 | 이슈 |
|---|---|---|
| design-system | `admin/README.md`, `AGENTS.md`, `docs/wbs/00-wbs.md`, `docs/wbs/50-adopt.md`의 코드 이전 문구를 이 결정에 맞추고, 빈 `admin/src/` 폴더를 지움 | BOAZ-website/design-system#165 |
| frontend_admin | `docs/05-design-system.md`의 "패키지로 뺄 때 폴더째 옮김"(3절)과 5-1절 근거를 이 결정에 맞춤 | BOAZ-website/frontend_admin#411 |

- 되돌림 조건: 관리자 콘솔 컴포넌트를 쓰는 앱이 둘 이상이 되면 코드 이전을 새 결정으로 다시 정함

## 미결

| 질문 | 결정 필요 주체 | 필요 시점 |
|---|---|---|
| `./admin` export로 관리자 토큰을 배포할지 | PM | `admin/tokens/`에 첫 토큰을 옮길 때 |
