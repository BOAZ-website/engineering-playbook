> 담당 역할: PM
> 최종 검토일: 2027-01-01
> 적용 범위: product-infra
> 상태: 확정

# 0049 product-infra의 main 단일 브랜치

결정 기록 형식은 MADR을 차용한다.

## 상태

| 항목 | 값 |
|---|---|
| 상태 | 채택 |
| 결정일 | 2027-01-01 |
| 결정자(역할) | PM |
| 의견을 준 역할 | 없음 |

- 관련 이슈: product-infra#386, product-infra#388
- 대체 범위: 0036의 product-infra `dev` code owner 유지, `main` code owner 요구 제거, `dev` 역머지 승인을 대체한다. 0006의 product-infra `dev`·`main` 룰셋과 code owner 범위 중 `*.tf`도 대체한다. 두 기록의 나머지는 그대로 유효하다.

## 배경

- product-infra의 운영 환경은 하나라서 `dev`에 변경을 모아도 시험할 곳이 없다.
- 다른 저장소는 `main` 머지가 운영 배포로 이어지는데 product-infra만 `dev`에서 적용했다.

## 선택지

| 선택지 | 내용 | 장점 | 단점 | 채택 | 탈락 사유 |
|---|---|---|---|---|---|
| A | 현행 유지. `dev`에 머지해 `dev`에서 적용하고 `main`에는 릴리스한다 | 바꿀 것이 거의 없다 | `main`이 운영보다 뒤처지고 hotfix마다 역머지가 필요하다 | 아니오 | 다른 저장소와 `main`의 뜻이 다르다 |
| B | `main`에 릴리스할 때 적용한다 | 다른 저장소와 흐름이 같다 | 릴리스가 늦으면 한 번에 적용하는 양이 많아진다 | 아니오 | 시험할 환경이 없는 `dev`에 변경이 쌓인다 |
| C | `main` 브랜치 하나만 쓴다 | PR 하나마다 적용해 `main`과 운영이 가깝게 유지되고 릴리스·역머지가 없다 | 머지가 곧 운영 적용 시작이다 | 예 | 해당 없음 |

- 이전에 시도한 것: A를 썼다. `main`이 운영보다 뒤처진 상태의 `main` 대상 PR은 plan이 실패했다.

## 결정

선택지 C를 채택한다. 작업 브랜치에서 `main`으로 PR을 올려 머지한 뒤 `main`에서 운영에 적용한다.

| 항목 | 규칙 |
|---|---|
| 리뷰 | 일반 PR은 승인 1명. 장애 hotfix는 지금 조건대로 봇 승인으로 대신하고 24시간 안에 사후 리뷰 |
| code owner | `*.tf`와 문서는 없음. `bootstrap/`, `versions.tf`, `*.tfvars`, `scripts/`, `tests/`, 검사 설정, `.github/`는 현 기수 엔지니어 팀 |
| 룰셋 | `main 리뷰`, `main plan 게이트` 2개. 우회 없음. `Apply Ready` 필수, 최신 `main` 기준 |
| 적용 | apply workflow는 `production` environment에서 그 기수의 승인자가 approve(26&27기 `2nd-PMO`). `iam`·`database`·`obs`·`bootstrap`은 관리자가 직접 적용 |

- 운영 규칙은 `products/infra.md` "변경 절차"와 "룰셋과 머지 게이트"에 둔다.

## 근거

- 적용 기준 브랜치가 하나면 hotfix도 같은 경로이고 `main` → `dev` 역머지가 필요 없다.
- `*.tf`의 code owner를 남기면 봇이 승인한 hotfix가 머지되지 않는다. GitHub는 hotfix에서만 code owner를 뺄 수 없다.
- 감수하는 위험
  - 봇이 승인한 hotfix는 머지 전에 코드를 본 사람이 없다. apply workflow를 거치면 승인자가 코드 변경과 plan을 대조하지만, 관리자가 직접 적용할 때는 이 단계가 없다.
  - 일반 PR의 `.tf`는 엔지니어 팀이 아닌 사람의 승인으로도 머지될 수 있다. `data "external"`처럼 plan 때 프로그램을 실행하는 코드는 리뷰어가 확인해야 한다.
  - 머지하고 적용하지 못하면 `main`과 운영이 달라진다. 되돌리는 PR로 맞춘다.

## 후속

| 항목 | 담당 | 기한 | 완료 조건 |
|---|---|---|---|
| 머지하면 apply workflow 자동 시작 | 인프라 담당 | 정하지 않음 | product-infra#387 종료 |
| 옛 브랜치와 꺼 둔 룰셋 정리 | 인프라 담당 | 정하지 않음 | product-infra#386의 정리 항목 완료 |
| 승인 후 apply workflow 켜기 | 인프라 담당 | 정하지 않음 | product-infra#373 종료 |

- 브랜치와 GitHub 설정 전환, `bootstrap` apply는 2027-01-01에 마쳤다.
- 되돌림 조건: 봇이 승인한 hotfix 때문에 장애가 생기거나, `main`과 운영이 다른 상태가 반복되면 다시 검토한다.

## 미결

| 질문 | 결정 필요 주체 | 필요 시점 |
|---|---|---|
| 없음 | | |
