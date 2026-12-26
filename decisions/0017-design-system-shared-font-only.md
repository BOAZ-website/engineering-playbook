> 담당 역할: PM
> 최종 검토일: 2026-12-11
> 적용 범위: design-system, frontend, frontend_admin
> 상태: 확정

# 0017 디자인 시스템에서 두 앱이 함께 쓰는 범위를 글꼴로 한정

결정 기록 형식은 MADR을 차용함

## 상태

| 항목 | 값 |
|---|---|
| 상태 | 채택(관리자 "화면 조각"의 범위는 결정 0039가 보충) |
| 결정일 | 2026-12-06 |
| 결정자(역할) | PM |
| 의견을 준 역할 | Product Engineer |

- 관련 이슈: #173, BOAZ-website/design-system#113
- 결정 0010 33번과 40번 중 관리자 값의 정본 부분을 대체함
  - 0010은 여러 결정을 묶은 기록이라 기록 전체를 "대체됨"으로 바꾸지 않음
  - 0010 상태 칸에 "채택(33번, 40번 관리자 부분은 대체됨 → 0017)"로 적음. 채택된 기록은 상태만 바꾼다는 템플릿 규칙을 따름

## 배경

- 2026-11-23 BOAZ-website/design-system#97·#98에서 저장소를 `core/`(공통 글꼴), `home/`(웹사이트), `admin/`(관리자 콘솔)으로 나누고 "공통은 글꼴만, 두 앱이 같은 값을 써도 각자 정의함"으로 정함
- 2026-12-01 결정 0010 33번은 "관리자 콘솔도 `home/` 토큰을 쓰고 관리자 전용 값은 앱의 `theme.css`에 둠. `admin/`은 채우지 않고 범위는 관리자 콘솔 오픈 뒤 결정"으로 정함. 2026-12-02 BOAZ-website/design-system#108·#109가 design-system 문서를 이에 맞춤
- 두 앱은 스타일 방식, 바탕, 루트 글자 크기, 디자인 원본이 모두 다름

| 항목 | 웹사이트(`frontend`) | 관리자 콘솔(`frontend_admin`) |
|---|---|---|
| 스타일 방식 | vanilla-extract | Tailwind v4 |
| 디자인 원본 | 라이브 사이트 값, 라이브에 없는 UI는 디자인팀 Figma | 전용 Figma 없음. 앱 `docs/05-design-system.md`가 기준 |
| 바탕 | 검정 | 흰색 계열 |
| 루트 글자 크기 | 10px(`html` 62.5%) | 14px |
| 주요 화면 조각 | 카드, 큰 버튼 | 표, 필터, 입력 팝업 |

- 같은 토큰 값을 두 앱이 쓰면 루트 글자 크기 차이로 다르게 그려지거나, 한 앱 사정으로 바꾼 값이 다른 앱 화면을 바꿈
- 2026-12-04 기준 두 앱 모두 `package.json`에 design-system 의존성이 없어, 33번의 "관리자도 `home/` 토큰을 씀"이 적용된 앱 코드가 없음

## 선택지

| 선택지 | 내용 | 장점 | 단점 | 채택 | 탈락 사유 |
|---|---|---|---|---|---|
| A | 0010 33번 유지: 관리자 콘솔도 `home/` 토큰을 쓰고 관리자 전용 값만 앱에 둠 | 색 출처가 한곳(웹사이트 팔레트) | 웹사이트 값 변경이 관리자 화면에 영향. 루트 글자 크기가 달라 크기 토큰을 같이 쓸 수 없음 | 아니오 | 두 앱의 바탕·크기 기준이 달라 공유할 수 있는 토큰이 거의 없음 |
| B | 공통은 `core/` 글꼴만. 웹사이트는 `home/`, 관리자는 확정 전까지 앱에서 정하고 확정된 것부터 `admin/` | 한 앱 변경이 다른 앱에 영향 없음. design-system#97·#98 구조와 맞음 | 같은 값을 두 곳에 적을 수 있음 | 예 | 해당 없음 |
| C | 관리자 기준을 design-system 밖(앱 저장소)에만 둠 | 관리자 값 변경에 릴리스가 필요 없음 | 관리자 명세가 design-system에 모이지 않음 | 아니오 | design-system#98의 `admin/` 계획과 다름 |

- 이전에 시도한 것: 0010 33번(선택지 A)

## 결정

- 선택지 B를 채택함
- 두 앱이 함께 쓰는 것은 design-system `core/` 글꼴(글꼴 스택, 굵기 300·400·600·700)뿐임
  - 2026-12-05 기준 `core/` 글꼴 스택(`Pretendard, sans-serif`)은 두 앱의 실제 스택(`Pretendard Variable` 포함)과 달라 정정이 남아 있음(BOAZ-website/design-system#98 "앞으로 진행 순서" 2번)
- 웹사이트 값·명세·컴포넌트는 `home/`이 정본임
- 관리자 콘솔 값과 화면 조각은 확정 전까지 `frontend_admin`(`docs/05-design-system.md`, `theme.css`, `src/shared/ui/`)이 정하고, 확정된 것부터 `admin/`으로 옮김(BOAZ-website/design-system#98 "앞으로 진행 순서" 3~7번)
- 더 통일할 값(브랜드 보라, 접근성 원칙, 문구 말투 등)은 두 앱 연동 작업 때 정함
  - 기준: 같은 이유로 함께 바뀌어야 하는 값만 `core/`에 둠
- 고친 문서: `products/design-system.md`, `products/admin.md`, `contracts/design-system-versioning.md`

## 후속

| 저장소 | 할 일 | 이슈 |
|---|---|---|
| design-system | WBS(`docs/wbs/`)와 `README.md`·`AGENTS.md`·`admin/README.md`를 이 결정에 맞춤. `home/`에 남은 관리자 콘솔용 명세에서 관리자 콘솔 내용만 `admin/` 또는 `frontend_admin`으로 옮기거나 지움. 웹사이트 기준은 `home/`에 그대로 둠 | BOAZ-website/design-system#113 |
| design-system | `core/`만 따로 받을 수 있게 `./core/*` export를 추가함(호환되는 추가). 관리자 콘솔은 `core/` 글꼴 스택 정정(`Pretendard Variable` 포함)이 들어간 릴리스 뒤에 바꿈 | 새 이슈 |
| frontend_admin | `docs/05-design-system.md` 5절과 색 출처("ADOPT-05 정본")를 이 결정에 맞춤 | 새 이슈 |
| frontend | 바뀌는 것 없음 | - |

- design-system(BOAZ-website/design-system#113): `home/`에 남은 관리자 콘솔용 명세는 `home/components/text-field.md`, `select.md`, `home/patterns/accessibility.md`, `form.md`임
  - `home/patterns/accessibility.md`는 웹사이트 접근성 정본임(`products/website.md`)
- design-system(`./core/*` export): 관리자 콘솔이 패키지를 설치하기 전까지의 처리
  - 글꼴 값(Pretendard, 굵기 4종)을 앱에 직접 적음. export가 생긴 뒤에도 설치 전이면 같음
  - 이 기간에 `core/` 글꼴을 바꾸면 그 design-system 이슈에서 frontend_admin 값을 고치는 이슈를 함께 만들고, 두 앱 반영 전에는 닫지 않음(결정 0010 41번)

- 되돌림 조건: 두 앱 연동 작업에서 `core/` 밖 값을 함께 쓰기로 정하면 그 값을 `core/`로 올리는 결정을 새로 남김
