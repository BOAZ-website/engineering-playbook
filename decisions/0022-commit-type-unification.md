> 담당 역할: PM | Product Engineer
> 최종 검토일: 2026-12-13
> 적용 범위: frontend_recruiting_admin을 뺀 모든 저장소(backend, frontend, frontend_admin, product-infra, backend-docs, engineering-playbook, design-system)
> 상태: 확정

# 0022 커밋 type 11종 통일

결정 기록 형식은 MADR을 차용함

## 상태

| 항목 | 값 |
|---|---|
| 상태 | 채택 |
| 결정일 | 2026-12-13 |
| 결정자(역할) | PM |
| 의견을 준 역할 | 없음 |

- 관련 이슈: #198
- 대체하는 항목: 결정 0005의 "커밋 메시지 형식은 저장소별로 유지함" 중 type 목록 부분. 0005의 공통 원칙(한국어, 이슈 번호 권장)과 저장소별 형식을 `conventions/repos.md`에 두는 방식은 유지함
- 결정 0001과의 관계: 0001이 정한 type 11종을 되살리고 적용 범위를 backend-docs·engineering-playbook까지 넓힘. 0001의 이슈 번호 필수는 frontend_recruiting_admin을 뺀 모든 저장소가 훅으로 지킴. 0001은 대체하지 않으므로 상태를 바꾸지 않음

## 배경

- 결정 0001은 커밋 type을 11종으로 통일했으나, 뒤의 결정 0005는 커밋 형식을 저장소별로 유지하기로 함
- 그 결과 backend·product-infra·design-system·backend-docs 훅은 7종, frontend_admin은 11종, frontend는 별도 12종(feat fix refactor docs init style chore test deploy add del types, 대문자 허용)으로 갈렸고, 문서(`products/design-system.md`)는 0001 기준으로 "4종 부족"을 적어 결정과 문서가 어긋남

## 선택지

| 선택지 | 내용 | 장점 | 단점 | 채택 | 탈락 사유 |
|---|---|---|---|---|---|
| A | frontend를 포함해 type을 11종·소문자로 통일. 훅 4개를 넓히고 frontend 검사 스크립트의 목록을 바꿈 | 모든 저장소에서 같은 type을 씀. 허용 목록 한 줄씩이라 전환 비용이 작음 | 저장소 5곳에 PR이 필요함. frontend는 type 5개가 없어지고 대문자 type(`Feat:` 등)을 더 이상 받지 않음 | 예 | 해당 없음 |
| B | `type: 설명 (#번호)` 형식 저장소만 11종으로 통일하고 frontend는 기존 목록 유지 | frontend 변경 없음 | frontend만 type이 달라 저장소를 옮길 때 혼동이 남음 | 아니오 | frontend에서 없어지는 type의 최근 사용이 300건 중 3건(`type:` 형식 기준 add 2, del 1)뿐이라 유지 이득이 작음 |
| C | 0005대로 저장소별 목록 유지 | 변경 없음 | 0001과 문서의 어긋남이 남음. ci·build·perf·revert 커밋을 7종 저장소에서 쓸 수 없음 | 아니오 | 0005가 걱정한 전환 비용(훅 교체)이 실제로는 허용 목록 한 줄이라 유지 이득이 작음 |

- 이전에 시도한 것: 결정 0001(11종 통일)이 채택됐으나 훅에 반영되지 않았고, 0005가 저장소별 유지로 정함

## 결정

- frontend_recruiting_admin을 뺀 모든 저장소는 커밋 type 11종(feat fix docs style refactor test chore ci build perf revert)을 소문자로 씀
- frontend에서 없어지는 type은 이렇게 바꿔 씀: add→feat, types→refactor, init→chore. del은 코드 정리면 refactor, 설정·의존성 정리면 chore. deploy는 워크플로 변경이면 ci, 그 밖의 배포 작업이면 chore
- frontend_recruiting_admin은 2026-12-25 보관 예정이라 제외함
- frontend도 2026-12-13부터 이슈 번호를 필수로 함(`type: 설명 (#이슈번호)`). 이전 커밋은 그대로 둠(훅은 새 커밋만 검사)
- 이슈 번호 필수 여부와 훅 유무는 저장소별로 유지함(`conventions/repos.md`). PR·이슈 제목의 Type 9종은 0005 그대로임

## 근거

- 훅의 type 목록은 `allowed` 한 줄이라, 0005가 근거로 든 "도구 체인에 묶인 전환 비용"이 이 저장소들에서는 거의 없음
- 같은 커밋 형식을 쓰는 저장소끼리 type이 다르면 저장소를 옮길 때마다 훅 거부를 겪음
- 7종 저장소에서는 11종이 기존 7종을 모두 포함해 기존 커밋 습관을 깨지 않음. frontend는 type 5개가 없어지지만 최근 커밋 300건 중 3건(`type:` 형식 기준)만 해당함

## 후속

| 항목 | 담당 | 기한 | 완료 조건 |
|---|---|---|---|
| backend·product-infra·design-system·backend-docs의 `commit-msg` 훅을 11종으로 넓힘 | Product Engineer | 2026-12-20 | backend#297, product-infra#202, design-system#123, backend-docs#57 PR 머지 |
| frontend `commitlint.config.ts`의 허용 type을 11종·소문자로 바꾸고 이슈 번호를 필수로 검사 | Product Engineer | 2026-12-20 | frontend#272 PR 머지 |
| frontend_admin에 같은 기준의 lefthook `commit-msg` 훅을 추가(지금까지 규약으로만 관리) | Product Engineer | 2026-12-20 | frontend_admin#222 PR 머지 |
| engineering-playbook에 backend와 같은 `commit-msg` 훅을 추가(지금까지 규약으로만 관리) | Product Engineer | 2026-12-20 | #202 PR 머지 |

- 되돌림 조건: 넓힌 type 때문에 커밋 분류가 흐려진다는 리뷰 지적이 반복되면 재검토

## 미결

| 질문 | 결정 필요 주체 | 필요 시점 |
|---|---|---|
| 없음 | | |
