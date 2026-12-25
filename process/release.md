> 담당 역할: PM | Product Engineer
> 최종 검토일: 2026-12-26
> 적용 범위: backend, frontend, frontend_admin, product-infra
> 상태: 확정

# 릴리스

## 릴리스 절차(dev → main)

| 순서 | 작업 | 담당 |
|---|---|---|
| 1 | `dev`에 릴리스할 변경이 모였는지 확인 | PM |
| 2 | `dev` → `main` PR 생성. 포함 이슈, 주요 변경, 검증 결과 기재 | Product Engineer |
| 3 | 리뷰어 승인, 필수 검사 통과 확인 | 리뷰어 |
| 4 | 머지. 이후 저장소별 배포 자동 실행 | Product Engineer |
| 5 | 배포 결과 확인 | Product Engineer |

- 1단계 조건: 릴리스할 변경이 QA 대상이면 `process/dev-cycle.md` "큰 작업의 완료 QA"를 통과해야 함
- QA 결과 위치: 상위 GitHub 이슈 댓글. 2단계 PR의 검증 결과와 운영 배포 승인 요청에 그 링크를 적음
- 리뷰어 수: `conventions/code-review.md`
- PR 제목 형식: `[Release] dev → main 릴리스 (#이슈, ...)`(`conventions/git.md`)
- 승인 수: 1명(`conventions/code-review.md`)
- 릴리스 PR에는 DB 백필 기록(아래 "DB 스키마 변경(backend)")이 있으면 포함
- 배포 방식은 저장소마다 다름
  - 백엔드: GitHub Actions 빌드 후 AWS CodeDeploy 배포
  - 프론트엔드·관리자: S3와 CloudFront 서비스
- CodeDeploy 배포 그룹의 기본 배포 방식은 AllAtOnce(한 번에 전체)임
  - 실제 배포는 backend 배포 워크플로(`cd.yml`)가 매번 OneAtATime(한 대씩)을 지정함
  - 의도한 차이이며 근거는 product-infra `docs/records/decisions.md` "CodeDeploy 배포 방식"
- 배포 실행 링크는 PR 댓글 또는 티켓 `비고`에 적음
- 배포 후 점검: 저장소별 고정 체크리스트를 따름. 점검 담당은 PR을 올린 Product Engineer(5단계)

| 저장소 | 배포 후 점검 항목 |
|---|---|
| backend | 상태 점검(health) 응답, 로그인, 주요 조회 1건, 서버별 배포 결과(서버 2대 모두 새 버전이며 시즌 구성이 아니면 1대). 배포 job은 서버 안 상태 점검과 서버별 배포 결과만 자동 확인함. 로그인과 주요 조회 1건은 점검 담당이 직접 확인함 |
| frontend(웹사이트) | 메인 페이지와 모집 페이지 열림, 브라우저 콘솔 오류 없음. 정적 파일은 `index.html`이 캐시되지 않고(no-cache), 참조하는 JS·CSS가 200과 올바른 MIME 유형으로 응답하며, 없는 정적 파일 요청이 404로 응답함 |
| frontend_admin | 배포 워크플로 도입 시 정함. 관리자 도메인은 서류 평가 기간(2026-12-25까지) 서류 평가 앱이 서비스하며 이 기간에는 배포하지 않음(아래 "저장소별 환경") |
| frontend_recruiting_admin(임시) | 로그인, 평가 화면 새로고침, 권한별 화면. 종료일(2026-12-25) 뒤 이 행 삭제 |
| product-infra | apply 후 plan이 변경 없음(No changes) |

릴리스 PR 본문 예(저장소 PR 템플릿의 칸을 유지하고 아래처럼 채움)

```text
## 💡 개요
* Issue Number: Closes #
(릴리스 PR은 Closes를 0~1개 허용. 보통 비움)

## 🪐 주요 변경 사항
- 포함 이슈: #101, #108, #112
- 로그인 오류 수정, 공고 목록 API 추가

## ✅ 상세 내용
- 검증: dev 환경에서 로그인·공고 조회 확인(2026-12-02)
- DB 백필: 없음
- 프론트엔드 타입 재생성: 필요 없음
```

- 릴리스 PR의 head는 `dev`이므로 번호 없는 브랜치 이름이 허용됨(`conventions/git.md` "브랜치")
- 머지 커밋으로 `main`이 `dev`보다 한 커밋 앞서게 됨. 다음 릴리스 PR에 이 머지 커밋이 한 번 더 보이는 것은 정상임

왜 이렇게 하는지

- `main`에는 `dev`의 검토를 거친 변경만 들어가야 하므로 릴리스는 `dev` → `main` PR 한 경로로만 함(`conventions/git.md`)
- PR에 포함 이슈와 검증 결과를 적어 두면 리뷰어가 무엇이 운영에 나가는지 확인할 수 있음

## hotfix

| 순서 | 작업 |
|---|---|
| 1 | `main`에서 `hotfix/이슈번호-짧은-설명` 브랜치 생성 |
| 2 | 수정 후 `main` 대상 PR 생성 |
| 3 | 봇 승인 또는 리뷰 승인 후 머지 |
| 4 | 머지 직후 `dev`에 역머지 PR 생성 |
| 5 | 역머지 머지 확인 |

- 역머지가 누락되면 다음 릴리스에서 수정이 사라질 수 있음
- hotfix 기준: 운영 장애, 데이터 손상 위험, 보안 문제. 그 외는 일반 흐름
- 배포 금지 기간에 장애가 아닌 필수 기능 변경은 hotfix 경로로 배포할 수 있음("모집 시즌 전환과 겹칠 때")
  - 조건: PM 승인, 사유 기록, PR 본문에 "장애 아님"과 필요한 이유 명시
  - 장애 주관 이슈는 만들지 않음
- hotfix 승인 권한: 장애 hotfix는 조건을 갖추면 봇이 승인하고 복구 뒤 사후 리뷰를 받음(`conventions/code-review.md` "장애 hotfix PR"). 그 밖에는 리뷰어 1명 승인. 작성자는 승인할 수 없고 승인 없이 머지하지 않음
- hotfix PR의 첫 응답은 당일(`conventions/code-review.md`)
- hotfix도 머지 후 아래 "운영 배포 승인"을 거쳐야 운영에 반영됨
- product-infra는 `products/infra.md` "룰셋과 머지 게이트"의 hotfix 경로를 따름

hotfix 시작 명령. 저장소 기본 브랜치가 `dev`인 저장소 기준이며, `main`을 받아 그 위에서 브랜치를 만듦

```bash
git fetch origin +refs/heads/main:refs/remotes/origin/main && git switch --no-track -c hotfix/310-login-500 origin/main
# 수정, 커밋(type은 fix 등. hotfix: 는 쓰지 않음)
git push -u origin hotfix/310-login-500
```

- 이슈 없이 먼저 올리는 장애 hotfix는 브랜치 이름을 `hotfix/짧은-설명`(번호 없음)으로 해도 됨(`conventions/issue-pr.md` "이슈"의 장애 대응 예외, `conventions/git.md` "번호 없는 브랜치")
  - 복구 뒤 24시간 안에 만든 이슈 번호를 PR 본문에 적음

dev 역머지 PR

- hotfix가 `main`에 머지되면 바로 최신 `origin/dev`에서 `hotfix/back-merge-main-into-dev` 브랜치를 만들어 `dev` 대상 PR을 올림
  - hotfix가 1건이든 여러 건이든 이 방법을 기본으로 함(frontend 선례)
  - 이 이름은 번호 없는 브랜치로 허용됨
- hotfix 원격 브랜치는 머지할 때 자동 삭제되므로, 머지된 hotfix 브랜치로는 `dev` PR을 올릴 수 없음
  - `main` PR을 올리면서 같은 브랜치로 `dev` PR을 미리 함께 올려 둔 경우(backend 선례)에만 그 PR을 역머지로 씀
- 역머지 명령

```bash
git fetch origin +refs/heads/dev:refs/remotes/origin/dev +refs/heads/main:refs/remotes/origin/main \
  && git switch --no-track -c hotfix/back-merge-main-into-dev origin/dev \
  && git merge --no-ff origin/main
# 충돌이 나면 process/work-guide.md 4절 순서로 해결한 뒤 add, commit
git push -u origin hotfix/back-merge-main-into-dev
```

- 역머지 PR 제목은 `[Hotfix] main 수정사항 dev 역머지 (#이슈, ...)`, 본문에 포함한 hotfix PR 번호를 적음
- 같은 이름의 역머지 PR이 이미 열려 있으면 새로 만들지 않고 그 PR을 먼저 머지함
- `dev`와 `main`의 같은 줄을 고친 충돌은 `main`(운영에 나간 쪽)의 수정을 살리되 `dev`의 새 변경을 지우지 않게 풀고, 모르면 hotfix 작성자와 PM에게 물음
- 역머지 PR도 승인 1명과 필수 검사가 필요함

왜 이렇게 하는지

- 운영에 나간 코드(`main`)에서 바로 분기해야 아직 릴리스되지 않은 `dev`의 변경이 섞이지 않음
- 역머지를 하지 않으면 `dev`에 수정이 없어서 다음 릴리스에서 수정이 사라질 수 있음

## 운영 배포 승인

`main`에 머지하면 배포 워크플로가 자동으로 시작되지만, 운영 배포 job은 승인 전까지 대기(Waiting) 상태로 멈춤. 원인은 GitHub 저장소 설정의 배포 환경(environment) `production`에 걸린 승인 규칙임. 승인자 1명이 승인해야 운영에 반영됨

### 규칙

| 항목 | 규칙 |
|---|---|
| 대상 | `main` 머지 후 실행되는 운영 배포 job. job에 `environment: production` 지정 |
| 승인자 | 26&27기까지는 `2nd-PMO` 팀. 27&28기부터는 그 기수의 PM 팀 + 해당 Product 담당자 1명. 승인자 중 1명이 승인하면 진행 |
| 본인 승인 금지 | 배포를 시작한 사람(`main`에 머지한 사람)은 승인할 수 없음 |
| 작성자 승인 금지 | PR 작성자도 그 배포를 승인하지 않음. GitHub 설정은 PR 작성자를 막지 않고 자동으로 막지도 않으므로 승인자가 직접 확인 |
| 머지 | PR 작성자가 리뷰 승인 후 머지함. 작성자가 머지한 사람이 되므로 본인 승인 금지가 작성자를 막고 승인은 다른 쪽이 함 |
| 관리자 우회 | 26&27기: 금지. 저장소 관리자도 승인 없이 진행할 수 없음. 27&28기부터: 긴급 배포에만 허용 |
| 배포 브랜치 | `main`만 허용 |
| 승인 대기 상한 | 30일(GitHub 제한) |

긴급 배포는 심각도 "높음" 장애(`process/incident.md`)를 고치는 hotfix 배포임. 기수별 머지·승인과 긴급 배포 규칙은 아래와 같음

| 항목 | 26&27기 | 27&28기부터 |
|---|---|---|
| 머지와 승인 | 작성자가 머지하고 `2nd-PMO` 팀의 다른 팀원이 승인함. 작성자·머지한 사람 제외 승인자가 있도록 팀원은 2명 이상 유지 | 담당자가 작성한 PR은 담당자가 머지하고 PM 팀이 승인함. PM이 작성한 PR은 PM이 머지하고 담당자가 승인함. 승인자를 이 두 쪽으로 둠 |
| 긴급 배포 | 우회 없음. 머지한 사람이 팀 메신저에서 `2nd-PMO` 팀원 전원을 바로 호출하고, 승인자는 30분 안(모집 기간 15분 안)에 응답함. 승인자가 3명이라 대개 1명은 응답할 수 있음 | 승인자(PM 팀 + 담당자)가 2명뿐이라 작성자를 빼면 1명만 남음. 그 1명이 30분 안(모집 기간 15분 안)에 응답하지 않으면 저장소 관리자가 승인 없이 배포할 수 있음(관리자 우회) |

- 작성자가 머지할 수 없는 경우(부재 등): 작성자·머지한 사람이 아닌 승인자 중 승인 가능한 사람이 승인함. 없으면 배포를 대기시킴
- 관리자 우회를 쓰면 24시간 안에 사후 기록을 남김
  - hotfix PR에 우회 사유, 호출 시각, 응답이 없던 승인자 역할을 댓글로 적고, 장애 이슈에도 같은 내용을 적음
  - 다음 스프린트 회의(2주)에서 PM 팀이 사후 확인함
- 관리자 우회는 긴급 배포에만 씀. 일반 배포에서 우회한 기록이 나오면 PM이 경위를 확인하고 재발 방지책을 정함
- 롤백 방법 기재: DB 스키마 변경과 인프라 변경 PR만 승인 요청에 필수. 일반 배포는 되돌리기(revert) PR로 충분
- AWS 배포 롤은 `production` 환경에서 실행된 job만 받아들임. 승인 단계를 건너뛰는 다른 배포 경로를 만들지 않음

왜 이렇게 하는지

- 머지한 사람이 혼자 운영에 반영하지 못하게 해서, 리뷰와는 별도로 운영 반영 직전에 한 번 더 확인함
- 작성자가 머지하고 다른 쪽이 승인하는 구조라서, 작성자가 자기 변경을 승인하는 일이 없음

### 기수별 승인 팀

서비스운영팀은 약 6개월마다 기수가 바뀌고, 이전 기수에서 올라온 서비스운영팀장이 PM을 맡음. 26&27기는 PMO 팀이 승인하고, 27&28기부터는 PM 팀을 기수가 바뀔 때마다 번호를 1씩 올려 새로 만듦. 이 규칙은 기수가 이어지는 한 계속 적용됨

| 기수 | 승인자 |
|---|---|
| 26&27기 | `2nd-PMO` 팀 |
| 27&28기 | `3rd-PM` 팀 + Product 담당자 1명 |
| 28&29기 | `4th-PM` 팀 + Product 담당자 1명 |
| 29&30기 | `5th-PM` 팀 + Product 담당자 1명 |
| 30&31기 | `6th-PM` 팀 + Product 담당자 1명 |
| 31&32기 | `7th-PM` 팀 + Product 담당자 1명 |
| 이후 | `8th-PM`, `9th-PM`, … 순서로 계속 증가 + Product 담당자 1명 |

- PM 팀 번호 계산식(27&28기부터): 번호 = 기수 쌍의 앞 숫자 − 24. 예: 35&36기는 35 − 24 = 11이므로 `11th-PM`
- 기존 GitHub 조직 팀 이름 규칙(`1st-pm`, `2nd-backend` 등)을 따름
- 교체 절차: `org/handover.md`의 "승인 팀 교체"

### 저장소별 환경

| 저장소 | 환경 이름 | Product 담당 승인자(27&28기부터) | 비고 |
|---|---|---|---|
| backend | `production` | 백엔드 담당 | CodeDeploy 배포 job |
| frontend | `Production` | 웹사이트 담당 | 이 저장소만 대문자 |
| frontend_admin | `production` | 관리자 페이지 담당 | 서류 평가 기간(~2026-12-25)에는 배포하지 않음. 워크플로 도입 전 수동 배포는 수동 배포 최소 규칙(배포 전 버킷 사본 보관, 삭제 포함 동기화 때 `index.html`만 no-cache로 따로 업로드, 캐시 무효화 완료 확인, 변경 이력 기록)을 따름 |
| product-infra | `production` | 인프라 담당 | apply 워크플로(STA-11) 도입 후 사용. 그전에는 로컬 apply |
| frontend_recruiting_admin(임시) | `production` | 관리자 페이지 담당 | `main`만 허용. 종료일 2026-12-25 |
| design-system | 없음 | | git 태그 배포. 앱 반영은 각 앱의 배포 승인을 거침 |

- frontend_recruiting_admin(임시): 서류 평가 앱을 관리자 콘솔 버킷 루트에 올려 관리자 도메인으로 서비스함
  - 수동 업로드는 평가 앱 업로드와 캐시 무효화에 한정한 PM 사후 승인 예외이고 워크플로로 전환하면 끝남
  - 평가 기간에는 삭제 포함 동기화를 하지 않음
  - 버킷 버전 관리가 꺼져 있어 루트를 덮어쓰기 전에 백업함
- 수동 배포 최소 규칙(frontend_admin, frontend_recruiting_admin)은 배포 워크플로를 도입하기 전까지 지킴
  - 배포 전에 버킷 사본을 보관함
  - 삭제 포함 동기화를 할 때는 `index.html`만 no-cache로 따로 올림
  - 캐시 무효화 완료를 확인함
  - 변경 이력에 기록함
- frontend의 환경 이름은 `Production`이고 워크플로는 `production`을 씀. GitHub 환경 이름은 대소문자를 구분하지 않아 같은 환경이며 설정은 바꾸지 않음
- 환경 이름은 AWS 배포 롤 신뢰 조건(OIDC `sub` 값)에 들어감. 이름을 바꾸면 롤 신뢰 조건도 함께 바꿔야 배포가 실패하지 않음
- 2026-11-24 기준 설정: 4개 저장소 모두 승인자는 `2nd-PMO` 팀 하나. 본인 승인 금지 켜짐, 관리자 우회 금지, 배포 브랜치 `main`만
  - 2026-12-20 확인: frontend_recruiting_admin은 본인 승인 금지가 꺼져 있음. 켜는 일은 시즌 이슈에서 다룸

### 승인 절차

| 순서 | 작업 | 담당 |
|---|---|---|
| 1 | `main` 머지 후 Actions에서 배포 실행이 대기(Waiting) 상태인지 확인 | 머지한 사람 |
| 2 | 팀 메신저로 승인 요청. 실행 링크와 머지한 PR 번호 기재 | 머지한 사람 |
| 3 | 아래 "승인 전 확인" 수행 | 승인자 |
| 4 | 실행 페이지에서 Review deployments 선택 → 환경 선택 → 필요하면 코멘트 → Approve and deploy | 승인자 |
| 5 | 배포 job 성공과 서비스 동작 확인 | 머지한 사람 |

### 승인 전 확인

| 항목 | 확인 내용 |
|---|---|
| 빌드 | 배포 앞 단계 job(빌드, 검사)이 모두 성공 |
| 대상 커밋 | 실행이 머지한 PR의 커밋에서 시작됨 |
| 작성자·머지한 사람 | 승인자가 PR 작성자나 머지한 사람이 아님. 해당하면 승인하지 않고 다른 승인자에게 넘김 |
| 더 최신 배포 | 이 실행보다 나중에 시작된 같은 저장소의 운영 배포가 이미 성공했으면 승인하지 않음. 이 실행은 Reject하고, 필요하면 최신 `main`에서 다시 배포 |
| 시기 | 모집 시즌 전환 금지 기간이 아님. 금지 기간에는 hotfix만 승인 |
| DB 스키마 변경 | 포함 시 RDS 유지보수·백업 시간대를 피함(아래 "DB 스키마 변경") |
| 인프라 | product-infra는 plan 결과에 보호 자원 삭제·교체(`delete`/`replace`)가 없음. 있으면 `products/infra.md` 절차를 따름 |
| QA | QA 대상 릴리스(`process/dev-cycle.md` "큰 작업의 완료 QA")는 승인 요청에 QA 결과 링크가 있고 출시 차단 결함이 0건. 없으면 승인하지 않음. dev 환경이 없는 신규 앱 예외의 선배포는 QA 결과 링크 대신 PM 승인 댓글 링크로 승인하고, QA 결과 링크는 사용 개시 승인에서 확인함 |
| 롤백 방법 | DB 스키마 변경 PR과 인프라 변경 PR은 승인 요청에 롤백 방법이 적혀 있어야 함. 없으면 승인하지 않음 |

- 더 최신 배포: 확인 방법은 저장소 Actions에서 같은 배포 워크플로의 실행 목록을 보고, 승인하려는 실행보다 나중에 시작해 성공한 운영 배포가 있는지 봄
  - 이유: 오래 대기한 릴리스를 뒤늦게 승인하면 그 사이 먼저 배포된 hotfix 수정이 운영에서 사라질 수 있기 때문
- 하나라도 충족하지 않으면 Reject를 누르고 코멘트에 사유를 적음. Reject하면 워크플로가 실패 처리됨
- 문제를 고친 뒤 다시 머지하거나 실행을 다시 시작하면 다시 승인을 받아야 함
- 승인 대기 실행이 2개 이상이면 가장 최신 실행만 승인하고 나머지는 Reject함. 승인 전에 최신 실행이 이전 변경을 모두 포함하는지(같은 `main` 이력인지) 확인
- 운영을 이전 버전으로 되돌리는 일은 이 절차가 아니라 아래 "저장소별 배포 경로"의 되돌리는 방법으로 하고 장애·변경 기록에 남김

## 저장소별 배포 경로

운영 배포가 실제로 어떤 경로로 일어나는지, 배포 직후 무엇을 확인하고 실패하면 어떻게 되돌리는지를 저장소별로 모음. 세부 절차의 정본은 각 Product 문서와 저장소 런북이고, 이 절은 요약과 위치만 둠

| 저장소 | 트리거 | 경로 | 승인 지점 | 소요 시간(승인 뒤) | 상세 |
|---|---|---|---|---|---|
| backend | `main` push. 같은 커밋 재배포는 Actions → CI → Run workflow(브랜치 `main`) | `ci.yml` 테스트·JAR 빌드 → `cd.yml` S3 번들 업로드 → CodeDeploy(한 대씩) → EC2 systemd 서비스 | `cd.yml` 배포 job의 `production` 환경 | 약 5분 | `products/backend.md` "배포와 되돌리기 요약" |
| frontend(웹사이트) | `main` push | `deploy-www.yml` 빌드 → S3 동기화(해시 파일 유지) → `index.html`을 no-cache로 마지막에 교체 → CloudFront 캐시 무효화 | 배포 job의 `production` 환경 | 약 2~3분 | `products/website.md` "배포와 되돌리기" |
| frontend_recruiting_admin(임시, 서류 평가 앱) | `main` push, 수동 실행(미리 보기 가능) | `deploy.yml` 빌드·검사 → 버킷 전체 백업 → S3 업로드 → CloudFront 캐시 무효화 | 배포 job의 `production` 환경 | 약 1~3분 | `products/admin.md`, 저장소 README |
| frontend_admin(관리자 콘솔) | 배포 workflow 없음 | 수동 배포만 함. 위 "저장소별 환경"의 수동 배포 최소 규칙을 따름 | 해당 없음 | 해당 없음 | `products/admin.md` |
| product-infra | 자동 배포 없음 | 로컬에서 plan 저장 → 승인 → 저장한 plan으로 apply(`scripts/apply-group.sh`) | `products/infra.md` apply 절차 | 해당 없음 | `products/infra.md` |
| design-system | git 태그 | 각 앱이 태그를 받아 그 앱의 배포 경로로 반영 | 각 앱의 배포 승인 | 해당 없음 | `products/design-system.md` |

- 소요 시간은 2026-11~12에 성공한 운영 배포 실행에서 승인 대기 시간을 뺀 대략값임
- 운영 버킷 이름, CloudFront 배포 ID, 배포 롤 ARN은 이 문서에 적지 않음(`conventions/doc-writing.md`)

### 배포 직후 확인과 되돌리기

| 저장소 | 배포 직후 확인 | 실패했을 때 | 되돌리는 방법 |
|---|---|---|---|
| backend | API 헬스체크 경로(`/actuator/health`) 200. 서버가 2대면 CodeDeploy 배포 상세에서 서버별 결과 확인 | 헬스체크가 실패하면 CodeDeploy가 직전 버전을 다시 배포함. 마이그레이션 실패면 다음 배포 전에 실패 기록 복구 | revert PR을 `main`에 머지해 재배포. DB 복구가 필요하면 `products/backend.md` "복구 불가 시" |
| frontend | 메인·모집 페이지 열림, 브라우저 콘솔 오류 없음, `index.html` no-cache, 참조 JS·CSS 200 | 실행 중인 배포는 취소하지 않고 끝난 뒤 판단 | revert PR 머지로 재배포. 새 배포 방식이 운영에 반영된 뒤에는 되돌리기 workflow(frontend 런북) |
| frontend_recruiting_admin | 관리자 도메인에서 평가 앱이 열리고 로그인됨 | 같은 실행을 재시도하지 않음(백업 보존). 새 수동 실행으로 다시 배포 | 기본: `deploy.yml`(Deploy admin) 새 수동 실행에 되돌아갈 정상 커밋 SHA(`main`에 포함된 커밋)를 넣어 다시 배포. 버킷 백업 복구가 필요할 때만 `restore.yml`(Restore admin)을 씀. 입력한 실행 번호의 배포 **직전** 버킷 상태로 돌아가므로, B→C 배포를 취소해 B로 돌아가려면 C를 배포한 실행 번호를 넣음(B를 배포한 번호를 넣으면 B 이전 버전이 됨). 미리 보기를 먼저 실행 |
| frontend_admin | 캐시 무효화 완료 확인(수동 배포 최소 규칙) | 배포 전에 보관한 버킷 사본으로 복구 | 버킷 사본 복구 뒤 캐시 무효화 |
| product-infra | apply 뒤 plan 변경 0건 | `products/infra.md`, product-infra `docs/guides/operations.md` | 이전 코드로 되돌린 PR을 plan·apply. 보호 자원 변경은 PM 사전 승인 |

backend 서버별 배포 실패 복구

- 배포 job의 "서버별 배포 결과 확인" 단계가 실패하면 로그에서 실패한 서버를 확인함. CodeDeploy는 배포 순서를 보장하지 않으므로 마지막에 배포된 서버가 기본 서버(EC2-A)일 수도 있음
- 구성에 따라 먼저 확인할 것이 다름
  - 서버 2대(season-up 뒤, ALB 있음): Target Group의 healthy 대수를 확인함. 실패한 서버는 ALB가 대상에서 빼므로 1대로 운영됨
  - 서버 1대(season-down 뒤, ALB 없음): 뺄 ALB가 없어 API가 응답하지 않을 수 있음. `/actuator/health`와 기본 서버의 앱 상태를 먼저 확인하고 인프라 담당에게 바로 알림
- 두 경우 모두 먼저 `main` 머지를 멈추고, 실패한 배포의 커밋 SHA와 `main` HEAD가 같은지 확인함
  - 다르면 재배포하지 않고 인프라 담당과 상의함. 수동 실행(`Run workflow`)은 실행 시점의 `main` HEAD를 배포하기 때문
  - 같으면 머지를 멈춘 상태에서 Actions → CI → Run workflow(브랜치 `main`)로 같은 커밋을 다시 배포하고, 또 실패하면 되돌림 PR을 머지함
- 결과는 배포 이슈(장애면 장애 이슈)에 기록함

- 되돌리는 배포도 위 "운영 배포 승인" 규칙을 그대로 따름
- 되돌린 일은 장애면 장애 이슈에, 장애가 아니면 변경 이력에 기록함(`process/incident.md`)

### 배포 금지 기간과의 관계

- 배포 금지 기간(아래 "모집 시즌 전환과 겹칠 때")에는 위 경로 중 해당 대상의 배포를 하지 않음. 대상별 끝나는 시점은 그 절의 표를 따름. 예외는 hotfix 경로이고 PM 승인 뒤 진행함(위 "hotfix")
- 인프라 apply 금지(동결)의 정의와 예외 처리는 `products/infra.md` "동결"이 기준이고, 끝나는 시점은 배포 금지 표와 같음
- 서류 평가 앱은 평가 기간 동안 운영진이 쓰는 서비스라, 평가 앱 문제는 장애 경로로 다룸(아래 "서류 평가 기간")

## DB 스키마 변경(backend)

상세 규칙은 backend 저장소의 `src/main/resources/db/README.md`가 기준. 아래는 요약

| 항목 | 요약 |
|---|---|
| 도구 | Flyway. 파일 위치 `src/main/resources/db/migration/` |
| 엔티티 변경 | 같은 PR에 마이그레이션 파일 포함. `./gradlew test` 통과 |
| 파일 이름 | `V<버전>__<설명>.sql` |
| 실행된 파일 | 한 번이라도 공유 DB(prod, dev)에 실행된 파일은 수정하지 않음. 새 파일로 추가 |
| 버전 순서 | 새 파일 버전은 `dev`의 모든 파일보다 높아야 함. CI가 못 잡으므로 리뷰에서 확인 |
| 롤백 호환 | 직전 버전 앱이 변경된 스키마에서 동작하는지 확인 |
| 백필 | 마이그레이션에 넣지 않음. 리뷰 후 실행하고 SQL, 실행 일시, 영향 행 수를 배포 PR 본문에 기록 |
| 개인정보 | 개인정보가 담긴 SQL·CSV는 저장소에 올리지 않음 |
| 배포 시간 | RDS 유지보수 시간과 자동 백업 시간을 피함. 시간대는 backend `db/README.md` 참조 |
| 실패 시 | 배포가 직전 버전으로 자동 복귀. 다음 배포 전에 실패 기록 복구 필요. 절차는 backend `db/README.md` 참조 |

- 동결(`products/infra.md` "동결") 기간에는 스키마 적용 주를 product-infra 담당에게 미리 공유
- 프로필별 Flyway 동작과 첫 prod 배포 설정은 backend `db/README.md`가 기준
- 2026-12-01 기준 Flyway는 `dev`에만 있고 main(운영)에는 아직 없음. 첫 prod 배포 뒤 baseline 설정 삭제 PR이 남아 있음(`products/backend.md` 미결)

왜 이렇게 하는지

- 이미 실행된 마이그레이션 파일을 고치면 공유 DB와 파일 내용이 어긋나므로 새 파일로 추가함
- 배포가 실패하면 직전 버전으로 복귀하므로, 직전 버전 앱이 바뀐 스키마에서도 동작해야 함

## 백엔드와 프론트엔드 배포 순서

기본 순서는 백엔드 먼저, 프론트엔드 나중이며 호환되지 않는 변경은 3단계로 나눔. 상세는 `contracts/release-order.md`

- 프론트엔드(`frontend`)의 응답 타입은 백엔드 OpenAPI 스펙에서 생성. DTO 변경 시 `pnpm generate:types` 재실행 필요
- 타입 재생성 알림: 백엔드 DTO를 바꾸는 PR 작성자가 PR 본문에 "프론트엔드 타입 재생성 필요"를 기재하고 팀 Notion의 해당 Ticket에 알림
- 알림 방식 자동화: 도입하지 않음. PR 작성자가 PR 본문 기재로 직접 알림. 놓치는 일이 반복되면 CI의 OpenAPI 차이 검출 도입을 검토
- `frontend_admin`은 2026-10-31 기준 백엔드 미연동. 연동 시 같은 절차 적용 [확인 필요: 관리자 페이지 타입 생성 방식]

## 연간 운영 일정

BOAZ 전체 일정 중 서비스 운영에 영향을 주는 시기. 상반기 기준이며 괄호는 하반기. 대략적인 시기이고 정확한 날짜는 기수마다 바뀜

- 상반기·하반기 모집 일정(서류 모집 시작·마감, 서류 평가, 면접, 합격 발표)은 매 기수 PM이 대표진에게 문의해 받음. 문서에 미리 날짜를 정해 두지 않음
- 받는 시점: 서류 모집 시작 30일 전(D-30)까지. 받은 날짜는 그 기수의 시즌 이슈에 적고, 배포 금지 기간 등 이 문서의 규칙은 그 날짜를 기준으로 계산함
- 일정이 바뀌면 PM이 다시 받아 시즌 이슈를 고치고 팀에 공지함

| 시기 | BOAZ 일정 | 서비스운영팀 작업 |
|---|---|---|
| 11월 넷째 주~12월 셋째 주(5~6월) | 차기 기수 서류 모집 | 모집 시작 전 season-up과 모집 정보 반영 완료. 서류 모집 마감 뒤 24시간 안에 season-down(인프라 축소). 배포 금지는 웹사이트는 서류 모집 마감까지, backend·인프라·관리자 콘솔은 운영진의 서류 평가 종료까지 유지. 릴리스 금지 기간과 부득이한 배포는 "모집 시즌 전환과 겹칠 때"를 따름 |
| 12월~1월 둘째 주(6~7월) | 기말고사 휴식 | 큰 인프라 작업을 피함 |
| 1월 첫째 주(7월) | 신입 기수 면접 | 시즌 구성 없이 운영. 모집 관리 기능 안정 운영 |
| 1월 둘째 주(7월) | 신입 기수 OT | 이 주와 컨퍼런스 사이가 서비스운영팀 기수 교체일. 교체일 전 2주가 인계 기간(`org/handover.md`) |
| 1월 셋째 주(7월), 3월 첫째 주(9월) | 방학·학기 세션 시작 | 출결 관리 기능을 세션 시작 전에 준비 |
| 1월 넷째 주 토요일(7월), 5월 첫째·둘째 주 토요일(11월) | 컨퍼런스, 컨퍼런스톡 | 행사 콘텐츠 반영. 행사 직전 배포 자제 |
| 4월 셋째~넷째 주(10월) | 중간고사 휴식 | 큰 작업을 피함 |

- 밀 수 없는 날짜: 서류 모집 시작, 면접, OT, 세션 시작. 이 날짜에 걸린 작업은 범위를 줄여서라도 날짜를 지킴
- 모집 시즌 준비 점검: `process/recruiting-season.md`(서류 모집 시작 30일 전부터 시즌 이슈로 진행)
- 해커톤은 연 1회 원칙이나 기수마다 열리지 않을 수 있음

## 모집 시즌 전환과 겹칠 때

| 원칙 | 내용 | 상태 |
|---|---|---|
| 배포 금지 기간 | 배포 금지 기간에는 릴리스 금지. 부득이한 배포(hotfix 포함)는 PM(서비스운영팀 팀장)에게 알리고 승인받은 뒤 진행 | 확정 |
| DB 스키마 변경 | DB 스키마 변경이 든 릴리스는 시즌 전환과 같은 주에 하지 않음 | 확정 |
| 사전 공유 | 시즌 전환 예정일과 겹치는 릴리스는 PM이 일정 조정 | 확정 |
| 서류 평가 기간 | 서류 평가 기간(일정은 시즌 이슈)에는 관리자 콘솔(frontend_admin)을 배포하지 않음. 서류 평가 앱이 관리자 콘솔 버킷 루트를 쓰기 때문. 평가 앱 문제는 장애 경로(`process/incident.md`)로 다룸. 운영진의 평가 종료 확인과 PM의 관리자 콘솔 복귀 결정이 시즌 이슈에 기록되고 평가 앱 배포 workflow를 끈 뒤(workflow 도입 전이면 workflow가 없다는 사실과 마지막 수동 업로드 기록을 남긴 뒤) 이 행 삭제(`process/recruiting-season.md` REL-18) | 확정 |
| 규칙 변경 보류 | 2026-12 리크루팅 시즌 중에는 저장소별 규칙 전환 보류. 예외: 장애 이슈 구조 개정과 repo-rule-keeper `v2` 태그 이동(2026-11-30 PM 결정, `decisions/0009-incident-lead-issue-in-playbook.md`), repo-rule-keeper 원본의 조직 `.github` 저장소 이전과 Dependabot 설정(2026-12-22 PM 결정, `decisions/0027-repo-rule-keeper-to-org-dot-github-and-dependabot.md`), 짧은 문서 PR의 봇 승인(2026-12-25 PM 결정, `decisions/0035-docs-approve-bot.md`), 장애 hotfix 봇 승인과 우회 축소(2026-12-26 PM 결정, `decisions/0036-hotfix-bot-approval-and-bypass-scope.md`) | 확정 |

- 배포 금지 기간: 서류 모집 시작 2일 전(D-2)에 시작하고, 끝나는 시점은 대상마다 다름(`process/recruiting-season.md`, 2026-12-21 PM 결정, `decisions/0026-deploy-freeze-ends-at-review-end.md`)

| 대상 | 끝나는 시점 | 이유 |
|---|---|---|
| backend(API) | 운영진의 서류 평가 종료 | 서버 1대 구성이라 배포 중 재시작이 평가 저장 실패로 이어짐 |
| product-infra(인프라 apply) | 운영진의 서류 평가 종료 이후. 그룹별 실제 착수일은 product-infra `docs/records/decisions.md`를 따름(28기: 면접·최종 발표 뒤인 2026-12-29부터) | 평가·면접 기간의 운영 구성을 바꾸지 않음. season-down은 계획된 시즌 전환이라 예외 |
| frontend_admin(관리자 콘솔) | 운영진의 서류 평가 종료 | 서류 평가 앱이 관리자 콘솔 버킷 루트를 씀(아래 "서류 평가 기간") |
| frontend_recruiting_admin(서류 평가 앱, 임시) | 운영진의 서류 평가 종료. 그 뒤 앱은 종료함(REL-18) | 평가 기간에 운영진이 쓰는 서비스이고 관리자 콘솔과 같은 버킷 루트를 씀. 평가 중 문제는 장애 경로로 다룸(아래 "서류 평가 기간") |
| frontend(웹사이트) | 서류 모집 마감 | 마감 뒤에는 지원서 접수가 없어 평가와 무관함 |

  - season-down(인프라 축소)은 서류 모집 마감 뒤 24시간 안에 하며, 배포 금지 해제와 연동하지 않음
  - 웹사이트 해제는 서류 모집 마감과 제출 건수 대조(P6)가 시즌 이슈에 기록된 뒤, 나머지 대상의 해제는 운영진의 서류 평가 종료가 시즌 이슈에 기록된 뒤 시즌 판단자가 함(`process/recruiting-season.md` 웹사이트는 P6 REL-22, 나머지는 P7 REL-21). 관리자 콘솔은 여기에 더해 REL-18(PM의 관리자 콘솔 복귀 결정, 평가 앱 배포 workflow 비활성화)이 시즌 이슈에 기록된 뒤에만 해제함
  - 시즌 전환 작업이 릴리스보다 우선함
  - 장애가 아닌 필수 기능 변경도 hotfix 경로로 배포할 수 있음. 조건은 위 "hotfix" 절과 같음
- 시즌 전환 현황: 단일 EC2 구성과 ALB + EC2 2대 + RDS Multi-AZ 구성 사이의 전환. product-infra 저장소의 `scripts/season/season-up.sh`, `season-down.sh`로 수행 중(2026-12-23 backend `infra/scripts/`에서 이관, product-infra#266). 실행 방법은 `scripts/season/README.md`
- product-infra가 이 전환을 Terraform 변수로 이전 중. 이전 완료 후 절차를 이 문서에 갱신
- 시즌 전환은 PR 없는 실행 작업. 끝낸 당일 이슈 TO-DO 체크와 결과 댓글 필요(`process/dev-cycle.md`)
- 앱 배포 금지 규칙은 이 절이 기준
  - 동결(인프라 apply 금지)은 앱 배포와 별개임. 정의는 `products/infra.md` "동결", 세부는 product-infra `docs/guides/operations.md`가 기준
  - 금지 구간을 정했는지와 막는 방법이 동작하는지의 확인 항목은 `process/recruiting-season.md`(REL-01, REL-02)

왜 이렇게 하는지

- 시즌 전환 작업이 릴리스보다 우선하므로 겹치는 기간에는 릴리스를 막음
- 날짜를 기수마다 정하지 않고 서류 모집 시작일과 서류 평가 종료를 기준으로 정해, 상반기·하반기 모집에 같은 규칙을 씀
- 서류 평가 중에는 운영진이 평가 화면을 쓰고 서버가 1대라, 배포 중 재시작이 평가 저장 실패로 이어짐. 그래서 인프라를 줄인 뒤에도 평가가 끝날 때까지 배포를 막음
