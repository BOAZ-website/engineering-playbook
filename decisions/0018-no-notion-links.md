> 담당 역할: PM
> 최종 검토일: 2026-12-11
> 적용 범위: BOAZ-website 조직의 모든 저장소
> 상태: 확정

# 0018 공개 저장소에 팀 Notion 링크를 적지 않음

결정 기록 형식은 MADR을 차용함

## 상태

| 항목 | 값 |
|---|---|
| 상태 | 채택 |
| 결정일 | 2026-12-06 |
| 결정자(역할) | PM |
| 의견을 준 역할 | 없음 |

- 관련 이슈: #167
- 결정 0010 1번(팀 Notion 링크 허용)을 대체함. 0010의 나머지 항목은 그대로임

## 배경

- 2026-12-01 결정 0010 1번으로 팀 Notion의 DB·목록 페이지 링크를 playbook에 적을 수 있게 함. `conventions/record-locations.md`와 `conventions/notion-formats/README.md`에 링크 61개가 들어감
- 2026-12-06 PM이 링크를 열어 보니 "페이지를 찾을 수 없음"이 나옴. 링크는 로그인한 계정과 권한에 따라 열리지 않을 수 있고, ID가 잘못되었거나 바뀌어도 저장소에서는 알 수 없음
- 링크가 없어도 Notion 이름으로 검색하면 찾을 수 있음

## 선택지

| 선택지 | 내용 | 장점 | 단점 | 채택 | 탈락 사유 |
|---|---|---|---|---|---|
| A | 링크 허용 유지, 깨진 링크를 찾아 고침 | 한 번에 이동할 수 있음 | 열리는지 확인할 방법이 계정마다 달라 같은 문제가 되풀이됨 | 아니오 | 링크 점검 부담이 계속 남음 |
| B | Notion 링크를 적지 않고 이름으로만 가리킴 | 깨질 링크가 없음. 공개 저장소에 내부 ID가 남지 않음 | Notion에서 이름으로 검색해야 함 | 예 | 해당 없음 |

- 이전에 시도한 것: 0010 1번(선택지 A)

## 결정

- 공개 저장소의 문서·이슈·PR에는 팀 Notion 링크를 적지 않음. Notion 페이지와 DB는 실제 이름으로 가리킴(예: "팀 Notion의 ○○ DB")
- playbook에 있던 Notion 링크 61개는 이름만 남기고 지움(2026-12-06)
- 비공개 Notion 안에서 다른 Notion 페이지를 링크하는 것은 이 결정과 상관없음
- 고친 문서
  - `conventions/doc-writing.md`
  - `conventions/record-locations.md`
  - `conventions/notion-formats/README.md`
  - `README.md`
  - `.github/PULL_REQUEST_TEMPLATE.md`
  - `decisions/0010-notion-record-locations.md`(1번과 후속 표 한 행)

## 후속

없음

- 되돌림 조건: 공개 저장소에서 Notion 페이지를 바로 여는 일이 꼭 필요해지면 링크를 확인하는 방법과 함께 다시 정함
