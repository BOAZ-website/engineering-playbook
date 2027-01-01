> 담당 역할: PM
> 최종 검토일: 2026-12-26
> 적용 범위: 모든 저장소. hotfix 봇 승인은 backend, frontend, frontend_admin, design-system, product-infra
> 상태: 확정

# 0036 장애 hotfix 봇 승인과 우회 허용 저장소 축소

결정 기록 형식은 MADR을 차용함

## 상태

| 항목 | 값 |
|---|---|
| 상태 | 채택(product-infra의 `dev` code owner 유지, `main` code owner 요구 제거, `dev` 역머지 승인은 대체됨 → 0049) |
| 결정일 | 2026-12-26 |
| 결정자(역할) | PM |
| 의견을 준 역할 | 없음(AI 도구 검토만 거침) |

- 관련 이슈: #298, #299, #301, #311, .github#55, .github#57
- 대체 범위: 결정 0006의 `master` 우회 표준, 결정 0012의 우회 사용 기준, 결정 0027의 `.github` 사후 리뷰 면제를 대체함

## 배경

- 우회 기준이 저장소를 구분하지 않아 자주 쓰임. 2026-12-25까지 `우회 사유`가 댓글에 있는 병합된 PR은 frontend_admin 50건, engineering-playbook 33건, frontend 21건, `.github` 17건, backend 13건, design-system 10건임
- 장애 hotfix도 승인 1명이 필요해, 승인할 사람이 없으면 `master` 팀만 머지할 수 있었음

## 선택지

| 선택지 | 내용 | 장점 | 단점 | 채택 | 탈락 사유 |
|---|---|---|---|---|---|
| A | 조건을 갖춘 hotfix를 봇이 승인하고 우회를 줄임 | 누구나 hotfix를 머지할 수 있고 필수 검사는 유지됨 | 봇은 코드 내용을 보지 않음 | 예 | 해당 없음 |
| B | 모든 팀원에게 룰셋 우회 권한 부여 | 봇이 필요 없음 | 우회 권한을 hotfix에만 줄 수 없어 모든 PR이 승인 없이 머지될 수 있음 | 아니오 | 일반 PR까지 풀림 |
| C | `master` 우회를 모든 저장소에 유지 | 바꿀 것이 없음 | 규칙으로만 제한해 우회가 줄지 않음 | 아니오 | 지금 문제가 그대로 남음 |

## 결정

- 봇이 승인한 hotfix의 사후 리뷰와 장애로 우회한 머지의 사후 리뷰는 복구 뒤 24시간 안에 함. "첫 업무일"은 날짜가 분명하지 않아 바꿈
- hotfix 봇 승인의 조건과 사후 리뷰는 `conventions/code-review.md` "장애 hotfix PR"에 둠
- 우회 허용 저장소와 적용 순서는 `conventions/repos.md` "룰셋 표준"에 둠
- product-infra도 hotfix 봇 승인을 적용하고 우회는 허용하지 않음
  - 봇은 `.tf`·`.tfvars`·`.md`만 고친 PR을 승인함. `scripts/`, `tests/`, 검사 설정은 `Apply Ready`를 약하게 만들 수 있어 사람이 승인함
  - 봇 승인은 code owner 승인으로 인정되지 않으므로 `main`의 두 룰셋에서 code owner 리뷰 요구를 뺌. `dev`는 유지함
- 조직 `.github`는 공통 검사나 봇이 고장 나면 고치는 PR까지 막히므로 우회를 남김. 평소에는 승인을 받고, 우회하면 사후 리뷰도 받음
- engineering-playbook은 기존 예외가 끝나는 2027-01-15 뒤에 우회를 없앰
- 장애가 아닌데 룰셋을 잠시 고쳐 머지하는 것을 금지함. 예외: 저장소 공통화 PR은 playbook 우회 예외와 같은 2027-01-15까지 PM 지시로 허용함(`conventions/repos.md` "룰셋 표준")
- 모집 시즌의 규칙 변경 보류(`process/release.md`)에 예외를 둠

## 근거

- 봇 승인은 hotfix PR에만 걸 수 있으나 룰셋 우회는 PR 종류로 나눌 수 없음
- backend와 frontend는 머지 뒤 배포 승인이 따로 있어 다른 사람이 한 번 더 확인함(`process/release.md` "운영 배포 승인"). design-system의 변경도 앱에 반영될 때 그 앱의 배포 승인을 거침. 27&28기부터 허용하는 긴급 배포의 관리자 우회는 예외임
- 감수하는 위험
  - 장애가 아닌 변경도 형식을 맞추면 봇이 승인함. 사후 리뷰에서 확인함
  - frontend_admin은 배포 승인 단계가 없어, 사후 리뷰 전에 다른 사람의 확인 없이 반영될 수 있음
  - product-infra `main`의 code owner 요구가 없어져, 사람이 승인하는 `main` 대상 PR은 엔지니어 팀이 아닌 사람의 승인으로도 머지될 수 있음. apply는 `dev`에서만 하고 `dev`로 가는 역머지에는 엔지니어 팀 승인이 필요함
  - 워크플로를 고치는 `master` 구성원의 PR은 다른 구성원이 승인할 때까지 기다림

## 후속

| 항목 | 담당 | 기한 | 완료 조건 |
|---|---|---|---|
| hotfix 봇 승인 시험 | PM | 정하지 않음 | 조건을 갖춘 시험 PR은 승인되고, 조건이 빠진 PR은 승인되지 않음 |
| frontend_admin 운영 공개 전에 배포 승인 방법 결정 | PM | 관리자 콘솔 운영 공개 전 | 배포를 승인하는 사람과 방법이 `process/release.md`에 있음 |
| backend·frontend_admin·design-system `main`에 `repo-rule-keeper` 호출 파일 반영 | PM | 정하지 않음 | `main` 대상 PR에 `repo-rule-keeper (main)` 상태가 생김 |
| product-infra `main` 룰셋 2개에서 code owner 리뷰 요구 제거 | PM | 정하지 않음 | 봇이 승인한 hotfix 시험 PR이 머지 가능한 상태가 됨 |
| 룰셋에서 `master` 우회 제거 | PM | 정하지 않음 | `conventions/repos.md` 표와 룰셋 설정이 같음 |
| engineering-playbook 룰셋에서 `master` 우회 제거 | PM | 2027-01-16 | playbook 룰셋의 우회 목록이 비어 있음 |
| 공통화 작업 예외 문구 삭제 | PM | 2027-01-16 | `conventions/code-review.md`·`conventions/repos.md`에 예외 문구 없음 |

- 되돌림 조건: 장애가 아닌 PR이 반복해서 hotfix로 머지되거나, 승인이 늦어 작업이 계속 막히면 다시 검토함

## 미결

- 시험과 룰셋 변경의 기한
