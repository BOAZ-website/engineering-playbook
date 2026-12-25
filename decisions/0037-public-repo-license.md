> 담당 역할: PM
> 최종 검토일: 2026-12-26
> 적용 범위: 공개 저장소 backend, frontend, frontend_admin, product-infra, design-system, engineering-playbook, `.github`, backend-load-test
> 상태: 확정

# 0037 공개 저장소 라이선스와 브랜드 자산 제외

결정 기록 형식은 MADR을 차용함

## 상태

| 항목 | 값 |
|---|---|
| 상태 | 채택(인물 사진과 자산 경로 기준은 결정 0038이 대체) |
| 결정일 | 2026-12-26 |
| 결정자(역할) | PM |
| 의견을 준 역할 | 없음(AI 도구 검토만 거침) |

- 관련 이슈: #303, #305, #309

## 배경

- 공개 저장소 가운데 design-system만 라이선스(Apache-2.0)가 있음. 라이선스가 없으면 공개 저장소라도 GitHub 약관상 열람·포크만 허락되고, 복사·수정·재배포는 허락되지 않음
- 저장소에 BOAZ 로고·캐릭터·활동 사진과 제3자 로고(제휴사, 소셜 로그인 아이콘)가 코드와 같은 폴더에 섞여 있음. 폰트는 CDN으로 불러오고 파일로 들어 있지 않음
- 기존 코드는 여러 기수 학생이 개인 계정으로 기여했고 CLA·DCO가 없음

## 선택지

| 선택지 | 내용 | 장점 | 단점 | 채택 | 탈락 사유 |
|---|---|---|---|---|---|
| A | 코드 Apache-2.0, playbook 문서 CC BY 4.0 | 특허 허락과 상표 비허락 조항(6조)이 있음. design-system과 같음. 문서에는 문서용 라이선스를 씀 | 사용자가 변경 고지와 NOTICE를 지켜야 함. 국내 동아리 선례가 적음 | 예 | 해당 없음 |
| B | 모든 저장소 Apache-2.0 하나 | 단순함 | 문서에 소프트웨어 라이선스를 쓰는 것은 관례와 다름 | 아니오 | playbook 문서는 재사용 단위가 글이라 CC BY가 맞음 |
| C | MIT | 짧고 국내 동아리에서 가장 많이 씀 | 상표 조항과 특허 허락이 없음. design-system을 바꿔야 함 | 아니오 | 브랜드를 지키려는 목적과 맞지 않음 |
| D | 라이선스 없음 유지 | 할 일이 없음 | 외부 사용자가 코드를 쓸 수 없고 외부 기여의 조건도 없음 | 아니오 | 공개한 목적과 맞지 않음 |

- 이전에 시도한 것: design-system은 첫 커밋부터 Apache-2.0을 씀

## 결정

- 공개 저장소의 코드는 Apache-2.0, engineering-playbook의 문서는 CC BY 4.0으로 함
- 적용 방식
  - 기본 브랜치 루트에 Apache-2.0 원문을 고치지 않은 `LICENSE`를 둠. 원문을 바꾸거나 다른 글을 붙이면 GitHub가 라이선스를 인식하지 못할 수 있음
  - 저작권자는 `Copyright 2026 BOAZ contributors`로 적음. 개인 이름은 쓰지 않음(`conventions/doc-writing.md` "공개 저장소에 적지 않는 것"). 연도는 저장소의 첫 커밋 연도이며, 2026-12 기준 적용 대상 저장소는 모두 2026년에 시작함. 다음 해부터는 `2026-2027`처럼 범위로 적음
  - engineering-playbook은 `LICENSE`(Apache-2.0)가 워크플로·스크립트에 적용되고, 문서(`.md`)에는 `LICENSE-docs`(CC BY 4.0)가 적용된다고 README에 적음
- 브랜드·제3자 자산
  - BOAZ 이름·로고·캐릭터·사진은 라이선스 대상에서 뺌. 로고·캐릭터는 웹사이트 TF에서 만들었고 BOAZ가 관리함. 제작한 디자이너에게 BOAZ가 관리한다는 데 동의를 받아 둠
  - 제3자 로고는 각 권리자의 조건을 따름. frontend 푸터의 제휴사 로고(HSPACE, 크라이치즈버거)는 저장소에 그대로 두고 제3자 자산으로 적음
  - 제외 문구는 README와 `TRADEMARKS.md`에 경로별로 적음. NOTICE에 두지 않음. Apache-2.0 4(d)조상 NOTICE는 라이선스를 바꾸지 못하고, 사용자에게 복사 의무만 지움
  - README에 GitHub 첨부 파일로 올린 이미지(frontend README 표지, `.github` 조직 프로필)는 저장소 경로가 없으므로 제외 문구에 따로 적음
  - 저장소에 이미 있는 파일은 새로 만들지 않고 고쳐 씀. frontend_admin의 `ATTRIBUTIONS.md`(외부 사진 출처)는 제3자 자산 목록으로, `CONTRIBUTING.md`는 신규 기여 문구를 넣는 곳으로 씀
  - 자산은 `assets/brand/`(BOAZ)와 `assets/third-party/`(제3자)처럼 경로로 나눠 제외 범위를 경로로 적을 수 있게 함
  - 저장소마다 자산 목록 표(파일, 출처, 권리, 사용처)를 만듦. 2026-12 기준 대상은 frontend `public/assets/images/`·`src/shared/assets/`(같은 로고가 두 곳에 있음), frontend_admin `src/shared/assets/`(로고, 캐릭터, 트랙 그림)·`public/images/`, design-system `cover.png`임
  - 인물이 나온 사진은 공개 동의를 확인하고, 확인할 때까지 공개 저장소에서 뺌. 2026-12 기준 frontend `public/assets/images/activity/`, `src/shared/assets/banner-img/`, `src/shared/assets/conference-banner-img/`가 대상임
- 기존 코드
  - 동의를 받기 전에 저장소마다 이어받은 코드와 생성 도구로 만든 코드의 출처를 확인함. git 기록에 없는 원작자가 있을 수 있음. 예: frontend_admin은 Figma Make로 생성한 코드에서 시작했으므로 그 도구의 이용 약관을 확인함
  - 저장소마다 git 기여자 전원에게 Apache-2.0 허락을 받은 뒤 적용함. 문서에는 실명이나 계정 목록을 적지 않음(`conventions/doc-writing.md` "공개 저장소에 적지 않는 것")
  - 연락이 닿지 않거나 허락하지 않은 사람의 코드는 다시 쓰거나 적용 대상에서 뺌
  - 라이선스를 처음 적용한 커밋을 이슈에 기록함. 그 이전 커밋과 태그에는 라이선스가 소급되지 않음
- 신규 기여
  - CONTRIBUTING에 "기여물은 저장소의 라이선스로 제공됨"을 적고 PR 템플릿에 확인 칸을 둠. CLA·DCO는 쓰지 않음
- 적용 순서
  - 2026-12-26부터 적용함. 라이선스 파일 추가는 저장소 규칙을 바꾸지 않으므로 모집 시즌의 규칙 변경 보류(`process/release.md`)에 걸리지 않음
  - 브랜드 자산이 없는 backend, product-infra, engineering-playbook, `.github`에 먼저 적용함
  - frontend, frontend_admin은 자산 목록 표와 인물 사진 확인이 끝난 뒤 적용함. 이때 빌드 결과물만 받은 사용자도 제외 자산과 필수 고지를 알 수 있는지 확인함
  - backend-load-test는 표준 밖 저장소라 보관 여부와 함께 적용 여부를 정함
  - design-system은 이미 Apache-2.0이므로 `LICENSE`는 바꾸지 않고, 기여자 동의와 `TRADEMARKS.md`·CONTRIBUTING만 맞춤. npm 패키지는 `dist`만 담아 로고가 함께 배포되지 않음
- 이 결정이 다루지 않는 것: 공개 저장소에 남은 AWS 식별자 정리는 라이선스와 별개로 다룸
- 적용하지 않는 저장소: 보관된 저장소, 보관 예정인 frontend_recruiting_admin, 비공개 저장소

## 근거

- Apache-2.0 6조는 상호·상표 사용을 허락하지 않아 BOAZ 이름을 지키는 데 맞음. 다만 로고·캐릭터 이미지의 저작권은 6조로 막히지 않으므로 경로별 제외 문구가 따로 필요함
- Creative Commons는 소프트웨어에 CC 라이선스를 쓰지 말라고 권함. 그래서 playbook의 워크플로·스크립트는 Apache-2.0, 문서만 CC BY 4.0으로 나눔
- 동아리는 법인이 아니고 기여자는 급여를 받지 않으므로, 기존 코드를 업무상저작물로 보고 단체에 귀속시키기 어려움(저작권법 제2조 제31호·제9조). 권리는 각 기여자에게 있다고 보고 기여자별 허락을 받음
- Apache-2.0 5조가 기여물에 같은 라이선스를 적용하므로, 사람이 매년 바뀌는 동아리에서는 운영 부담이 큰 CLA보다 CONTRIBUTING 문구가 맞음
- 감수하는 위험
  - 연락이 닿지 않는 기여자가 많으면 다시 써야 하는 코드가 늘어남
  - 단체명 표기 `BOAZ contributors`는 권리 귀속을 증명하지 않음. 권리 근거는 기여자별 허락임
  - 이 판단은 법률 자문을 거치지 않음
- 의존성: 2026-12 확인 기준 GPL·AGPL 직접 의존성은 없음. MPL-2.0·CC-BY-4.0은 개발 도구에만 있고, MySQL 드라이버는 FOSS 예외가 있음. frontend 적용 때 한 번 더 점검함

## 후속

| 항목 | 담당 | 기한 | 완료 조건 |
|---|---|---|---|
| backend, product-infra, `.github`에 `LICENSE`와 README 라이선스 절 추가 | PM | 정하지 않음 | GitHub가 라이선스를 Apache-2.0으로 인식함 |
| 신규 기여 문구를 CONTRIBUTING에 추가하고 PR 템플릿에 확인 칸 추가 | PM | 저장소별 `LICENSE` 적용 때 | `LICENSE`가 있는 저장소의 CONTRIBUTING과 PR 템플릿에 항목이 있음 |
| 이어받은 코드·생성 코드 출처 확인 | PM | frontend·frontend_admin 적용 전 | frontend_admin의 Figma Make 이용 약관을 확인함 |
| BOAZ 로고·캐릭터 제작 디자이너의 관리 동의 확인 | PM | frontend 적용 전 | design-system 자산 목록 표에 출처와 권리가 적혀 있음 |
| 저장소별 자산 목록 표 작성과 인물 사진 동의 확인 | `[담당 미정]` | frontend·frontend_admin 적용 전 | 표가 있고, 동의를 확인하지 못한 사진은 저장소에서 빠짐 |
| frontend, frontend_admin의 자산 경로 정리와 `LICENSE`·`TRADEMARKS.md` 추가 | `[담당 미정]` | 정하지 않음 | GitHub가 라이선스를 Apache-2.0으로 인식하고, 제외 자산이 경로로 적혀 있음 |
| design-system에 `TRADEMARKS.md`와 README 제외 문구 추가 | `[담당 미정]` | 정하지 않음 | `cover.png`가 제외 자산으로 적혀 있음 |
| `.github` PR 템플릿 원본(`templates/`)에 확인 칸 반영 | PM | 정하지 않음 | 견본과 저장소별 템플릿이 같음 |
| 기수 이관 체크리스트에 라이선스 파일 유지 추가 | PM | 정하지 않음 | 이관 문서에 항목이 있음 |

- 되돌림 조건: 기여자가 허락을 거부해 핵심 코드를 다시 써야 하거나, 법률 자문에서 다른 방식을 권하면 다시 검토함

## 미결

| 질문 | 결정 필요 주체 | 필요 시점 |
|---|---|---|
| 없음 | | |

- 제휴사 로고를 공개 저장소에 계속 둘지는 2026-12-26에 "유지"로 정함
- 시범 적용 대신 브랜드 자산이 없는 저장소부터 적용하기로 2026-12-26에 정함
- 적용 시작일은 2026-12-26으로 정함
