> 담당 역할: PM | Product Engineer
> 최종 검토일: 2026-12-13
> 적용 범위: `type: 설명 (#번호)` 커밋 형식을 쓰는 저장소(backend, frontend_admin, product-infra, backend-docs, engineering-playbook, design-system)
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
- 대체하는 항목: 결정 0005의 "커밋 메시지 형식은 저장소별로 유지함" 중 type 목록 부분

## 배경

- 결정 0001은 커밋 type을 11종으로 통일했으나, 뒤의 결정 0005는 커밋 형식을 저장소별로 유지하기로 함
- 그 결과 backend·product-infra·design-system·backend-docs 훅은 7종, frontend_admin은 11종으로 갈렸고, 문서(`products/design-system.md`)는 0001 기준으로 "4종 부족"을 적어 결정과 문서가 어긋남

## 선택지

| 선택지 | 내용 | 장점 | 단점 | 채택 | 탈락 사유 |
|---|---|---|---|---|---|
| A | `type: 설명 (#번호)` 형식 저장소의 type을 11종으로 통일하고 훅 4개를 넓힘 | 같은 형식을 쓰는 저장소끼리 type이 같아짐. 훅 수정이 한 줄씩이라 전환 비용이 작음 | 저장소 4곳에 PR이 필요함 | 예 | 해당 없음 |
| B | 0005대로 저장소별 목록 유지 | 변경 없음 | 0001과 문서의 어긋남이 남음. ci·build·perf·revert 커밋을 7종 저장소에서 쓸 수 없음 | 아니오 | 0005가 걱정한 전환 비용(훅 교체)이 실제로는 허용 목록 한 줄이라 유지 이득이 작음 |

- 이전에 시도한 것: 결정 0001(11종 통일)이 채택됐으나 훅에 반영되지 않았고, 0005가 저장소별 유지로 정함

## 결정

- `type: 설명 (#번호)` 형식을 쓰는 저장소는 커밋 type 11종(feat fix docs style refactor test chore ci build perf revert)을 씀
- frontend는 기존 lefthook 목록(feat fix refactor docs init style chore test deploy add del types)을 유지함. 형식(`type: 설명`, 이슈 번호 선택)과 도구(commitlint)가 다른 저장소라 이 결정의 적용 범위 밖
- frontend_recruiting_admin은 2026-12-25 보관 예정이라 제외함
- 이슈 번호 필수 여부와 훅 유무는 저장소별로 유지함(`conventions/repos.md`). PR·이슈 제목의 Type 9종은 0005 그대로임

## 근거

- 훅의 type 목록은 `allowed` 한 줄이라, 0005가 근거로 든 "도구 체인에 묶인 전환 비용"이 이 저장소들에서는 거의 없음
- 같은 커밋 형식을 쓰는 저장소끼리 type이 다르면 저장소를 옮길 때마다 훅 거부를 겪음
- 11종은 7종을 모두 포함하므로 기존 커밋 습관을 깨지 않음

## 후속

| 항목 | 담당 | 기한 | 완료 조건 |
|---|---|---|---|
| backend·product-infra·design-system·backend-docs의 `commit-msg` 훅을 11종으로 넓힘 | Product Engineer | 2026-12-20 | backend#297, product-infra#202, design-system#123, backend-docs#57 PR 머지 |
| `conventions/git.md`·`conventions/repos.md`·`products/design-system.md`를 11종 기준으로 갱신 | Product Engineer | 2026-12-13 | #198 PR 머지 |

- 되돌림 조건: 넓힌 type 때문에 커밋 분류가 흐려진다는 리뷰 지적이 반복되면 재검토

## 미결

| 질문 | 결정 필요 주체 | 필요 시점 |
|---|---|---|
| 없음 | | |
