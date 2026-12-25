> 담당 역할: PM | Product Engineer
> 최종 검토일: 2026-12-25
> 적용 범위: repo-rule-keeper를 적용한 BOAZ-website 조직 저장소
> 상태: 확정

# repo-rule-keeper 사용·운영 가이드

PR과 이슈를 자동으로 검사하는 repo-rule-keeper의 사용법, 실패했을 때 고치는 법, 운영 절차를 모은 문서. 무엇을 검사하고 무엇이 실패인지는 [conventions/issue-pr.md](../conventions/issue-pr.md) "PR 검사 `repo-rule-keeper`"가 기준이며, 이 문서는 규칙을 다시 적지 않고 링크함

## 1. 한눈에 보기

| 독자 | 읽을 절 |
|---|---|
| 처음 PR을 올리는 팀원 | 2~6절 |
| 운영 PM | 8~10절(7절은 이슈 알림이 달렸을 때) |

- 머지 기준은 커밋 상태 `repo-rule-keeper` 하나임
  - PR 대상이 저장소 기본 브랜치가 아니면 `repo-rule-keeper (<대상>)`임(예: `repo-rule-keeper (main)`)
- PR 화면의 규칙별 상태(`repo-rule-keeper / 제목` 등, 공개 저장소만)는 어느 규칙을 어겼는지 알려 주는 표시이고, 머지 가능 여부는 위 상태로 정해짐(6절)
- 필수 검사 지정과 우회 기준은 [conventions/repos.md](../conventions/repos.md) "룰셋 표준"

## 2. 무엇을 검사하나

PR을 만들거나 고치면 "규칙 검사" 잡 하나가 아래 단계를 차례로 실행함(#224). 규칙 원문은 [conventions/issue-pr.md](../conventions/issue-pr.md) "PR 검사 `repo-rule-keeper`"

| 단계 | 보는 것 |
|---|---|
| PR 정리 | PR을 한 번 조회하고 커밋 상태를 "검사 중"(pending)으로 기록함. 자동 수정도 여기서 함 |
| 제목 | `[Type] 내용` 형식과 Type 9종, Dependabot PR용 `[Deps]` |
| 대상 브랜치 | 기본 브랜치가 아닌 곳으로 보내는 PR이 `dev`(릴리스)나 `hotfix/*`에서 왔는지 |
| 이슈 연결 | 본문의 `Closes #번호` 개수와 번호의 유효성 |
| 담당자·리뷰어 | Assignee와 작성자가 아닌 Reviewer가 있는지 |
| 체크리스트 | PR 본문과 연결 이슈 본문에 미체크 항목이 없는지 |
| 최종 판정 | 앞 검사 결과를 모아 커밋 상태 `repo-rule-keeper`를 성공 또는 실패로 기록함. 공개 저장소는 규칙별 상태 `repo-rule-keeper / <검사 이름>` 5개도 기록함 |

- 규칙별 상태(공개 저장소)가 있는 단계는 제목, 대상 브랜치, 이슈 연결, 담당자·리뷰어, 체크리스트 5개이며 상태 이름은 단계 이름과 같음. PR 정리와 최종 판정은 규칙별 상태가 없는 단계임
- 잡 하나로 실행하면 잡 시작·준비 시간을 한 번만 써 실행 1번이 약 45초에서 10~15초로 줄어듦(#224). 비공개 저장소는 Actions 사용 시간을 잡마다 1분 단위로 올림해 세고 조직 무료 사용량(월 2,000분)에서 뺌(#213)
- 비공개 저장소는 규칙별 상태를 기록하지 않음. 최종 상태 이름·설명과 판정은 같음
- Dependabot PR(작성자 `dependabot[bot]`)은 이슈 연결·리뷰어 검사를 면제하고, 본문의 이슈 참조(`fixes #번호` 등)를 읽지 않음(`.github` `v1.1.0`·`v1.4.0`, 결정 0027). 담당자는 면제하지 않으므로 처리 담당이 자기를 담당자로 지정해야 함(`v1.2.0`의 면제를 `v1.6.0`에서 없앰, 2026-12-22 PM 결정). 승인 1명은 룰셋이 요구함. 이 면제는 `.github@v1`을 부르는 저장소에만 적용됨. `engineering-playbook@v2`를 부르는 저장소(PR #249 머지 전의 product-infra)는 Dependabot PR(보안 PR 포함)에도 이슈 연결과 담당자가 필요하므로, 처리 담당이 이슈를 만들어 연결하고 자기를 담당자로 지정함
  - 비공개 저장소 호출 파일은 비공개 저장소용 원본 `.github/workflows/repo-rule-keeper-private.yml`을 부름. 이 원본에는 "규칙 검사" 잡 하나만 있어 PR 체크 목록에 건너뛴 잡이 보이지 않음(#218)
- 자동 수정은 PR 정리 단계가 함
  - 제목 `[Type]`에 맞는 작업 종류 라벨 1개만 남김
  - Assignee가 비면 PR 작성자를 지정함. 작성자가 봇이면 Assignee는 지정하지 않음
- 이슈 쪽 검사와 자동 정리는 7절

## 3. PR 올리는 순서

1. 이슈를 만듦. AI나 명령줄은 `tools/new-issue.sh`를 씀([conventions/issue-pr.md](../conventions/issue-pr.md) "이슈")
2. 기준 브랜치(기본 브랜치)에서 작업 브랜치를 만듦. 받기 명령은 [conventions/git.md](../conventions/git.md) "브랜치 흐름"의 명령을 그대로 씀. 머지되지 않은 앞 PR 위에 쌓는 경우는 아래 "앞 PR 위에 쌓아 올린 PR"
3. PR 제목을 `[Type] 내용`으로 씀
4. 본문의 이슈 줄에 `Closes #번호`를 1개만 씀. 같은 저장소 이슈여야 함. 검사는 이 이슈의 체크리스트만 보고 하위 이슈 본문은 보지 않음(묶음 PR의 하위 이슈 처리는 `conventions/issue-pr.md` "PR 단위 판단")
5. 템플릿 체크리스트를 모두 체크함. 끝내지 못한 일은 하위 이슈로 나눈 뒤 항목 뒤에 `→ 후속 #번호(사유: …)`를 적고 체크함(5절)
6. 작성자가 아닌 리뷰어를 지정함. 봇이 승인한 PR은 7번과 함께 생략할 수 있음(`conventions/code-review.md` "봇 승인 대상 PR")
7. 지정 직후 리뷰어에게 카카오톡으로 리뷰 요청함. 검사 결과를 기다리지 않음(`conventions/code-review.md` "응답 기준")
8. PR 화면 검사 목록에서 `repo-rule-keeper` 상태가 성공인지 확인함. 실패면 4절 표로 고침

하지 말 것
- fork에서 PR 올리기: fork PR은 커밋 상태를 기록하지 못해 필수 검사를 통과할 수 없음([conventions/repos.md](../conventions/repos.md) "룰셋 표준"). 저장소 브랜치로 올림
- 같은 커밋으로 같은 대상 브랜치에 PR 여러 개 열기: 모두 실패로 기록됨(4절)

앞 PR 위에 쌓아 올린 PR(다른 작업 브랜치를 대상으로 한 PR)
- 머지되지 않은 앞 PR에 기대는 작업은 앞 PR 머지를 기다린 뒤 기본 브랜치에서 브랜치를 만드는 것이 기본임. 기다릴 수 없을 때 아래 절차로 올림([conventions/git.md](../conventions/git.md) "브랜치 흐름")
- 올릴 때는 아래 순서로 함
  1. 앞 PR 브랜치에서 작업 브랜치를 만들고 PR 대상 브랜치를 앞 PR 브랜치로 지정함. PR 화면에는 이 작업의 변경만 보임
  2. 본문 "참고 사항"에 `앞 PR #<번호> 위에 쌓음`을 적음. 이슈 줄의 `Closes #번호`는 그대로 씀
  3. 앞 PR이 머지되기 전에는 대상 브랜치 잡이 실패하고 상태 이름이 `repo-rule-keeper (<앞 PR 브랜치>)`임. 앞 PR 브랜치로 먼저 머지되는 것을 막는 동작이므로 정상임. 리뷰는 이 상태에서 받아도 됨
  4. 앞 PR에 수정 커밋이 올라와 충돌이 나면 앞 PR 브랜치를 이 브랜치에 머지함(강제 push 금지)
- 앞 PR이 머지된 뒤에는 아래 순서로 함
  1. 대상 브랜치가 기본 브랜치로 바뀌었는지 확인함. 앞 PR 브랜치가 머지 때 자동 삭제되면 GitHub가 대상을 자동으로 바꿈([conventions/git.md](../conventions/git.md) "브랜치"의 자동 삭제). 바뀌지 않았으면 PR 화면 Edit로 바꿈
  2. repo-rule-keeper가 새 대상 기준으로 다시 검사하고, 이전 대상 이름의 실패 기록은 정리함(6절)
  3. 필수 CI가 돌지 않았으면 PR을 닫았다 다시 엶(6절). 빈 커밋 push는 승인을 다시 취소하므로 쓰지 않음
  4. 받아 둔 승인이 취소되므로 리뷰어에게 재승인을 요청함
- 앞 PR을 머지하지 않고 닫을 때는 앞 PR 브랜치를 지우기 전에 이 PR의 대상을 기본 브랜치로 바꿈
  - 이유: 대상 브랜치가 지워지면 GitHub가 이 PR을 닫음
  - 대상을 바꾼 뒤: 앞 PR의 변경이 이 PR에 섞이므로 그 변경을 되돌리거나 기본 브랜치에서 다시 만듦

## 4. 실패 고치기

"화면에 보이는 문구"는 잡 요약, 커밋 상태 설명, 실패한 잡의 메시지에 나오는 문구임. 문구는 무엇이 잘못됐고 어떻게 고치는지를 문장으로 알려 줌(#224). 여러 규칙을 어기면 문장이 이어 붙고, 커밋 상태 설명은 140자에서 잘림. 공개 저장소는 규칙별 상태에서 문장 전체를 볼 수 있음. 표 아래 출처는 조직 `.github` 저장소의 PR 검사 코드 `.github/scripts/repo-rule-keeper.js` 기준. 어떤 항목이 빠졌는지는 해당 실행의 잡 요약에 나옴

| 단계 | 화면에 보이는 문구 | 흔한 원인 | 고치는 법 |
|---|---|---|---|
| 제목 | `제목을 [Feat]·[Fix]·[Hotfix]·[Docs]·[Refactor]·[Style]·[Test]·[Release]·[Chore]·[Deps] 중 하나로 시작해 주세요.` | Type 오타, 대괄호 없음(`Feat: 내용`), `[Type]` 뒤에 내용이 없음 | PR 제목을 `[Type] 내용`으로 고침. 고치면 자동으로 재검사됨 |
| 대상 브랜치 | `재승인이 필요합니다. 앞 PR #<번호> 위에 쌓은 PR이라, 앞 PR이 머지되어 대상이 <기본 브랜치>(으)로 바뀌면 다시 검사합니다(process/repo-rule-keeper.md 3절).` (앞 PR 대상이 기본 브랜치가 아니면 `대상 브랜치가 바뀌면`, 앞 PR이 여럿이면 `#12·#15`처럼 이어 적힘) | 앞 PR 위에 쌓아 올린 PR(대상이 같은 저장소의 열린 PR 브랜치. 앞 PR 머지 전에는 정상), 동료의 작업 브랜치를 대상으로 잘못 고름 | 대상을 잘못 골랐으면 PR 화면 Edit에서 기본 브랜치로 바꿈. 쌓아 올린 PR이면 앞 PR 머지를 기다리고 3절 "앞 PR 위에 쌓아 올린 PR"의 머지 뒤 절차를 따름. 앞 PR이 머지돼 대상이 바뀌면 재검사가 이전 대상 이름의 실패 기록을 정리함(6절). 받아 둔 승인은 취소되므로 재승인을 요청함 |
| 대상 브랜치 | `기능 PR은 <기본 브랜치> 브랜치로 보내 주세요. <대상> 브랜치로는 dev(릴리스)와 hotfix/* 브랜치만 보낼 수 있습니다.` | 기능 PR을 `main`으로 보냄, 열린 PR이 없는 작업 브랜치를 대상으로 지정, 쌓아 올린 PR인데 앞 PR을 아직 열지 않음, 앞 PR 조회 실패(로그에 경고) | 쌓아 올린 PR이면 기본 브랜치로 바꾸지 않음(앞 작업이 섞임). 앞 PR을 연 뒤 이 PR에서 Re-run all jobs를 누름. 그 밖에는 PR 화면 Edit에서 대상을 기본 브랜치로 바꿈. 릴리스는 `dev`, 긴급 수정은 `hotfix/*` 브랜치에서 올림. 바꾼 뒤 이전 대상 이름의 실패 기록은 재검사가 정리함(6절) |
| 이슈 연결 | `본문에 Closes #이슈번호를 1개 적어 주세요.` | 본문에 `Closes #번호`가 없음, 주석 안에 씀(주석은 무시됨) | 이슈 줄에 `Closes #번호`를 씀 |
| 이슈 연결 | `Closes 이슈를 1개만 적어 주세요(지금 N개).` | `Closes`가 2개 이상 | 1개만 남기고, 작업을 나눠야 하면 하위 이슈로 나눔. 또는 상위 이슈 하나로 묶음(`conventions/issue-pr.md` "PR 단위 판단") |
| 이슈 연결 | `Closes 이슈는 1개까지만 적어 주세요(지금 N개).` | 릴리스·hotfix PR에 `Closes`가 2개 이상 | 0~1개로 줄임 |
| 이슈 연결 | `Closes에는 이 저장소의 이슈만 적을 수 있습니다.` | `Closes 조직/저장소#번호`처럼 다른 저장소 이슈를 씀 | 그 저장소에서 이슈를 따로 만들고 상위 이슈로 묶음(`conventions/issue-pr.md` "PR 제목과 이슈 연결") |
| 이슈 연결 | `Closes에 적은 #N 이슈가 없습니다.` | 없는 번호, 오타 | 이슈 번호를 바로잡음 |
| 이슈 연결 | `Closes에 적은 #N은 이슈가 아니라 PR입니다.` | PR 번호를 씀 | 이슈 번호로 바꿈 |
| 담당자·리뷰어 | `리뷰어(Reviewer)를 지정해 주세요.` | 리뷰어를 지정하지 않음, 작성자 본인의 리뷰만 있음 | 작성자가 아닌 사람을 Reviewers에 추가함 |
| 담당자·리뷰어 | `담당자(Assignee)를 지정해 주세요.` | 자동 지정이 되지 않은 경우(작성자가 봇 등) | Assignees에 작성자를 지정함. Dependabot PR은 작성자가 봇이므로 처리 담당이 자기를 지정함 |
| 체크리스트 | `PR 본문에 체크하지 않은 항목이 N개 있습니다.` 뒤에 `모두 체크하고, 못 한 항목은 뒤에 "→ 후속 #번호(사유: …)"를 적어 주세요.` | PR 본문에 체크하지 않은 항목이 남음 | 확인하고 체크함. 해당 없으면 `→ 해당 없음(사유: …)`, 끝내지 못한 일은 하위 이슈로 나눈 뒤 `→ 후속 #번호(사유: …)`를 항목 뒤에 적고 체크함(5절). 잡 요약의 `체크하지 않은 PR 항목: <항목>` 목록이 대상 항목임 |
| 체크리스트 | `연결 이슈에 체크하지 않은 항목이 N개 있습니다.` | 연결 이슈 본문에 미체크 항목이 남음 | 이슈 항목을 같은 방법으로 체크함(5절). 잡 요약의 `체크하지 않은 이슈 항목: <항목>`이 대상임 |
| 최종 판정 | `같은 커밋으로 같은 브랜치에 PR이 여러 개 열려 있습니다(#N, #M). 하나만 남겨 주세요.` | 같은 커밋으로 같은 대상 브랜치에 PR을 여러 개 엶 | 하나만 남기고 나머지를 닫은 뒤 남은 PR의 검사를 다시 실행함(본문 편집 또는 Re-run all jobs) |
| 최종 판정 | `같은 커밋으로 열린 PR을 확인하지 못했습니다. 검사를 다시 실행해 주세요.` | GitHub API 조회 오류 | Re-run all jobs |
| PR 정리 | 커밋 상태 설명 `PR 정리 중 오류가 났습니다. 검사를 다시 실행해 주세요.`, 잡 메시지 `PR 정리 중 오류가 났습니다.` | PR 정리 자체가 실패함(API 오류 등) | PR 화면 또는 Actions에서 실패한 실행을 Re-run함 |
| 최종 판정 | `<검사 이름> 검사 중 오류가 났습니다. 검사를 다시 실행해 주세요.`(예: `제목 검사 중 오류가 났습니다. …`) | 규칙 위반이 아니라 API 오류로 검사가 끝나지 못함 | Re-run all jobs |
| 규칙 검사·최종 판정 | `검사를 끝내지 못했습니다. 검사를 다시 실행해 주세요.` | 검사 코드를 받지 못했거나, 판정 도중 오류가 났거나, 실행이 취소됨. 이전 실행의 성공이 남지 않도록 실패로 기록함 | Re-run all jobs |
| PR 정리 | `검사하는 동안 새 커밋이 올라왔습니다. 새 커밋은 다음 실행에서 검사합니다.` | 검사 중에 push가 들어옴 | 조치 없음. 새 커밋의 실행이 검사함 |

출처(조직 `.github` 저장소 `v1.6.0`의 `.github/scripts/repo-rule-keeper.js`, 마지막 행은 같은 저장소 `.github/workflows/repo-rule-keeper.yml`): 제목 110행, 대상 브랜치 138·140행, 이슈 연결 152·157·161·162행, 담당자·리뷰어 185·187행, 체크리스트 209·210·212행, 최종 판정 247·253행, PR 정리 실패 238·240행, 새 커밋 안내 96행, 이전 대상 상태 정리 49~74행, 검사 실행 오류는 워크플로의 대체 단계

## 5. 체크리스트 처리

PR 본문과 연결 이슈 본문의 체크리스트는 모두 체크해야 통과함. 사유 댓글은 쓰지 않고, 사유와 후속 작업은 항목 뒤에 적음(결정 0019). 기준은 [conventions/issue-pr.md](../conventions/issue-pr.md) "체크리스트 완료와 머지·종료"

| 경우 | 처리 |
|---|---|
| 확인을 마친 항목 | 체크함 |
| 해당 없는 항목 | 확인했으면 항목 뒤에 `→ 해당 없음(사유: …)`을 적고 체크함 |
| 이번 PR에서 끝내지 못한 일 | 하위 이슈로 나눈 뒤 항목 뒤에 `→ 후속 #번호(사유: …)`를 적고 체크함. 다른 PR·이슈에서 끝냈으면 `→ #번호에서 처리` |
| 머지 뒤에만 할 수 있는 확인 | `Closes`로 닫히는 이슈에 넣지 않고 상위 이슈에 둠 |

- 체크리스트 항목은 `- [ ] 내용` 꼴의 미체크 줄만 대상이며, 주석(`<!-- -->`)과 코드 블록 안의 줄은 제외됨

## 6. 재검사와 알려진 현상

재검사가 도는 경우(호출 파일 `on:` 트리거 기준, [.github/workflows/repo-rule-keeper.yml](../.github/workflows/repo-rule-keeper.yml), [.github/workflows/repo-rule-keeper-issue.yml](../.github/workflows/repo-rule-keeper-issue.yml). 조직 `.github` 저장소 `workflow-templates/`의 견본과 같음)

| 계기 | 트리거 |
|---|---|
| PR 본문·제목·대상 편집, PR 열기·다시 열기, 커밋 push, 초안 해제 | `pull_request`의 `opened`, `edited`, `synchronize`, `reopened`, `ready_for_review` |
| 리뷰어 지정·해제, 리뷰 제출·해제 | `review_requested`, `review_request_removed`, `pull_request_review`의 `submitted`, `dismissed` |
| Assignee·라벨 변경 | `assigned`, `unassigned`, `labeled`, `unlabeled` |
| PR 댓글, 이슈 댓글 작성·편집·삭제 | `issue_comment`의 `created`, `edited`, `deleted`. 연결된 열린 PR을 찾아 "PR 재검사" 잡이 다시 검사함(댓글은 판정에 쓰이지 않으므로 결과는 바뀌지 않음) |
| 연결 이슈 편집 | `issues`의 `edited` 등. 연결된 열린 PR을 찾아 다시 검사함 |

- 이슈 댓글·편집 때 재검사 대상 PR은 Development 연결 또는(기본 브랜치가 아닌 곳을 향한 PR은) 본문의 `Closes #번호`로 찾음. 다른 저장소 이슈는 이 경로로 찾지 못함
- 알려진 현상: 연결 이슈 항목을 체크한 뒤 재검사가 성공해 `repo-rule-keeper` 상태가 성공이 되어도, 이전 PR 실행의 "규칙 검사" 잡은 PR 검사 목록에 빨간 X로 남을 수 있음
  - 재검사는 최종 상태(`repo-rule-keeper`, 기본 브랜치가 아닌 대상은 `repo-rule-keeper (<대상 브랜치>)`)를 다시 쓰고, 공개 저장소는 규칙별 상태(`<최종 상태 이름> / 체크리스트`)도 다시 씀. 목록에서 갱신되지 않는 것은 이전 실행의 "규칙 검사" 잡 표시뿐임
  - 규칙별 상태는 기록에 실패해도 경고만 남기므로 이전 값(이전 실패 또는 이전 성공)이 남을 수 있음. 머지 판단은 규칙별 상태가 아니라 최종 상태로 함
  - 원인: 이슈 편집 재검사는 PR 이벤트가 아닌 이슈 이벤트의 별도 실행에서 돌아, 이전 PR 이벤트 실행의 잡 결과는 다시 쓰지 않음
  - 머지는 잡 표시가 아니라 커밋 상태로 판정함
- 확인 위치: PR 화면 검사 목록의 `repo-rule-keeper`(대상이 기본 브랜치가 아니면 `repo-rule-keeper (<대상>)`) 상태
- 새 커밋을 push하면 받아 둔 승인이 무효화됨(룰셋 "새 커밋 시 이전 승인 무효화", [conventions/repos.md](../conventions/repos.md) "룰셋 표준"). 승인 뒤에는 필요한 수정을 한 번에 모아 올림
- 대상 브랜치를 바꾼 경우(PR 화면 Edit, 또는 앞 PR이 머지돼 GitHub가 자동으로 변경)에는 아래 현상이 생김
  - 재검사가 돌고 새 대상 이름의 상태(`repo-rule-keeper` 또는 `repo-rule-keeper (<새 대상>)`)로 판정함
  - 같은 커밋에 남은 이전 대상 이름의 실패·검사 중 상태는 "PR 정리" 단계가 성공으로 덮고 설명을 `대상 브랜치가 <새 대상>(으)로 바뀌어 더 이상 쓰지 않는 결과입니다. <새 상태 이름> 결과를 보세요.`으로 바꿈. 같은 커밋으로 그 대상에 열린 다른 PR이 있으면 그 PR의 결과이므로 그대로 둠
  - 받아 둔 승인은 GitHub가 취소함(사유 "The base branch was changed.", 2026-12-01 backend #248에서 확인함). 리뷰를 다시 요청해 승인을 받음
  - 저장소 CI가 `pull_request`의 기본 이벤트(열기, 커밋 push, 다시 열기)만 받으면 대상 브랜치 변경으로는 CI가 돌지 않아 필수 CI 검사가 대기로 남음(2026-12-01 backend #248에서 확인함). PR을 닫았다 다시 열면 실행되고, 닫았다 다시 열기는 승인을 취소하지 않음
- 잡 표시를 바꾸고 싶으면 PR 본문을 편집하거나 Re-run all jobs를 실행함
- 오래된 판정 방지: "최종 판정" 단계는 상태를 기록하기 직전에 PR을 다시 읽어, 판정에 쓴 입력이 그사이 바뀌었으면 상태를 기록하지 않음. 이때 잡 로그에 남는 안내는 다음과 같음
  - 입력(커밋, 제목·본문, 대상, 담당자·리뷰어, 연결 이슈 본문)이 바뀐 경우: `PR #<번호>이 검사하는 동안 바뀌어 상태를 기록하지 않습니다. 새 실행이 기록합니다.`
  - PR이 닫혀 있는 경우: `PR #<번호>이 닫혀 상태를 기록하지 않습니다. …`
  - "PR 정리" 단계에서 새 커밋을 본 경우: `검사하는 동안 새 커밋이 올라와 상태를 기록하지 않습니다. 새 실행이 기록합니다.`
- 위 안내가 남았는데 `repo-rule-keeper` 상태가 갱신되지 않으면: Actions 화면에서 같은 PR의 더 나중 실행(PR 이벤트나 이슈 댓글 이벤트)이 끝났는지 확인함
  - 찾을 수 없거나 끝났는데도 상태가 그대로면 PR 본문을 아무 데나 한 글자 고쳐 저장해 새 검사를 직접 요청함

## 7. 이슈 자동 정리와 필수 값 알림

이슈를 열거나 고칠 때(`opened`, `edited`, 라벨·담당자 변경) 실행됨. 규칙은 [conventions/issue-pr.md](../conventions/issue-pr.md) "이슈"

잡 하나("이슈 정리·연결 PR 찾기")가 아래 단계를 차례로 실행함. 앞 단계가 실패해도 다음 단계는 실행되고, 실패가 있으면 잡이 실패로 표시됨(#213)

| 단계 | 하는 일 |
|---|---|
| 이슈 자동 정리 | 담당자가 비면 작성자를 지정함. 제목 `[Type]`에 맞는 작업 종류 라벨을 붙이고 다른 작업 종류 라벨은 뗌. Type이 기대값과 다르면 변경을 시도함 |
| 이슈 필수 값 알림 | 비어 있는 필수 값(제목 앞의 [Type]·라벨, Type, Priority)을 마커 댓글 1개에 목록으로 알림. 모두 채워지면 그 댓글을 "빠져 있던 필수 값이 모두 채워졌습니다."로 바꿔 접음 |
| 연결 PR 찾기 | 이슈에 연결된 열린 PR을 찾아 "PR 재검사" 잡에 넘김. 댓글 이벤트에서는 이 단계만 실행됨 |

- 이슈를 처음 열 때(`opened`)는 Priority가 채워질 때까지 15초 간격으로 확인한 뒤 검사함. 최대 생성 2분 뒤까지 기다림
  - `tools/new-issue.sh`는 담당자·작업 종류 라벨·Type을 생성 요청에 함께 넣고, 봇이 확인하는 값 중 Priority만 생성 뒤에 채우기 때문임
  - Priority 없이 만든 이슈는 2분을 다 기다린 뒤 누락을 알림
- Priority와 보드·Project는 알림만 함
  - 이 값은 워크플로의 `GITHUB_TOKEN`으로 쓸 수 없음
  - 보드 편입·Project는 저장소 권한으로 확인도 할 수 없음. PM 스프린트 점검에서 확인함([conventions/issue-pr.md](../conventions/issue-pr.md) "필수 값과 누락 점검")
- Priority 조회에 실패하면 누락으로 보고 잡을 실패시킴

비어 있는 값 채우는 법
- `tools/new-issue.sh -r <번호>`: 이미 만든 이슈에 다시 지정함
  - 빈 값만 채우지 않고 입력한 값으로 담당자·라벨·Type·보드·Project·Priority를 모두 다시 지정함
  - 처음 실행과 같은 인자를 그대로 씀
- 이슈 화면에서 직접: 사이드바의 Assignees, Labels, Type, Fields(Priority), Projects

## 8. 우회와 비상

- 우회는 `master` 팀만 PR 머지 때 할 수 있음. 승인과 필수 검사 없이 머지할 수 있으며, 기준과 사후 절차는 [conventions/repos.md](../conventions/repos.md) "룰셋 표준"(우회 사용 기준, 비상)
- 우회해 머지하면 PR에 `우회 사유: <대상 규칙과 이유>` 댓글을 남기고 사후 리뷰를 맡을 리뷰어를 멘션함. 리뷰어가 사후 리뷰함. 형식은 [conventions/code-review.md](../conventions/code-review.md) "우회 머지", 기한은 장애 hotfix와 그 밖의 우회가 다름([conventions/repos.md](../conventions/repos.md) "룰셋 표준")
  - 장애 hotfix: 누가 머지했든 복구 뒤 첫 업무일
  - 그 밖의 우회: 영업일 2일 안
- `master` 구성원 2명이 모두 부재 시: 다른 Owner가 해당 룰셋을 잠시 고쳐 머지하고 바로 되돌림. PR과 이슈에 사유·변경 내용·되돌린 시각을 기록함(같은 절)
- 예외: product-infra의 plan 게이트(`Apply Ready`)는 우회가 없음
- `main`에 호출 파일이 없는 저장소의 `main` 대상 hotfix PR은 `repo-rule-keeper (main)` 상태가 생기지 않아 우회로 머지함. 대상 저장소와 사유 댓글은 [conventions/repos.md](../conventions/repos.md) "저장소 현황"의 표 아래 설명을 따름

## 9. 운영

원본 위치(결정 0027)
- 원본은 조직 `.github` 저장소(`BOAZ-website/.github`, 공개)에 있음
  - 재사용 워크플로: `.github/workflows/repo-rule-keeper.yml`(PR용), `repo-rule-keeper-private.yml`(비공개 저장소 PR용), `repo-rule-keeper-issue.yml`(이슈·댓글용)
  - PR 검사 코드: `.github/scripts/repo-rule-keeper.js`. PR용 원본이 `.github` 저장소의 같은 커밋(`job.workflow_sha`)에서 받아 쓰므로 `.github`는 공개 저장소여야 비공개 호출 저장소에서 받을 수 있음. 저장소 이름 `BOAZ-website/.github`가 워크플로에 고정돼 있음
  - 시험: `.github` 저장소에서 `node .github/scripts/repo-rule-keeper.test.js`
  - `.github` 저장소 자신은 로컬 호출 파일 `repo-rule-keeper-run.yml`, `repo-rule-keeper-issue-run.yml`을 씀
  - 호출 견본: `workflow-templates/`(`repo-rule-keeper.yml`, `repo-rule-keeper-issue.yml`과 각 `.properties.json`). 저장소 Actions "New workflow" 화면에 조직 견본으로 보임
  - 템플릿 견본: `templates/`(`task.yml`, `config.yml`, `PULL_REQUEST_TEMPLATE.md`, `CODEOWNERS`)
- 규칙 문서와 `tools/new-issue.sh`는 playbook에 있음. 검사 규칙을 바꾸면 playbook 문서 PR과 `.github` 코드 PR을 함께 올림

태그
- `.github` 저장소: 이동 태그 `v1`과 주석 달린 고정 태그 `v1.N.M`. 저장소 호출 파일은 `@v1`을 부르므로 `v1`을 옮기면 모든 저장소에 반영됨
  - `v1.0.0`: 최초 이전(2026-12-22)
  - `v1.1.0`: Dependabot PR 이슈 연결 면제, 본문 이슈 참조 무시
  - `v1.2.0`: Dependabot PR 담당자 면제
  - `v1.3.0`: Dependabot PR 제목 접두어 `[Deps]`, DEPENDENCIES 라벨 하나만 남김
  - `v1.4.0`: Dependabot PR 리뷰어 검사 면제, Dependabot minor·patch PR 봇 승인 워크플로 추가
  - `v1.5.0`: 봇 승인 계정을 조직 GitHub App `dependa-approvebot`으로 바꿈
  - `v1.6.0`: Dependabot PR 담당자 면제 제거
  - `v1.7.0`: Dependabot PR 업데이트 종류 라벨
  - `v*` 태그 룰셋: 삭제·갱신 차단, 조직 관리자(OrganizationAdmin)만 우회
  - 정상 버전 기록은 고정 태그가 맡음. 결정 0006의 "마지막 정상 커밋" 표에는 행을 더 넣지 않음
- playbook 저장소: 이전 원본의 `v2` 태그를 유지함. PR #249 머지 전의 product-infra가 `engineering-playbook@v2`를 계속 부르고, `v2`는 옛 커밋을 가리켜 playbook `main`에서 원본을 지운 뒤에도 동작함. `v2`는 더 옮기거나 지우지 않음
  - playbook의 `v1`은 결정 0004의 단일 호출 방식이며 `.github` 저장소의 `v1`과 다른 태그임

원본을 고치는 순서
1. `.github` 저장소에 이슈를 만듦
2. PR을 올림. `.github` `main` 룰셋이 승인 1명, code owner(`master`) 리뷰, 필수 검사 `repo-rule-keeper`를 요구함. 검사 코드를 고치면 `node .github/scripts/repo-rule-keeper.test.js`를 통과시킴
3. 머지함
4. 시험함
   - `.github` 저장소는 로컬 호출 파일을 쓰므로 머지 즉시 새 원본이 실행됨. 머지 뒤 `.github` 저장소에서 시험 이슈와 시험 PR을 만들어 확인함
   - 다른 저장소는 호출 파일을 `@v1` 대신 머지한 커밋 SHA로 잠시 바꿔 시험할 수 있음
   - 주의: 이슈용 원본의 "PR 재검사" 잡은 PR용 원본을 `@v1`로 다시 부름(`repo-rule-keeper-issue.yml`의 `uses: BOAZ-website/.github/.github/workflows/repo-rule-keeper.yml@v1`). 태그를 옮기기 전에는 댓글·이슈 편집으로 실행되는 재검사가 기존 `v1`의 PR 검사로 실행되므로, PR용 원본을 고친 변경은 PR 이벤트(본문 편집, 커밋 push)로 시험함
   - `.github`은 공개 저장소라 규칙별 상태를 기록하는 경로만 실행됨. 비공개 저장소 경로(규칙별 상태 없음)는 비공개 저장소(backend-docs)의 호출 파일을 머지한 커밋 SHA로 잠시 바꿔 커밋 상태 `repo-rule-keeper`가 기록되는지 확인함
5. `v1` 태그를 머지 커밋으로 옮김. 태그 룰셋 때문에 조직 관리자만 옮길 수 있음
6. 저장소 확인: 호출 파일을 쓰는 저장소의 PR과 이슈 실행이 정상인지 Actions 화면에서 봄. 댓글 재검사 경로는 태그를 옮긴 직후 시험 PR의 연결 이슈 본문을 고쳐 `repo-rule-keeper` 상태가 갱신되는지 확인하고, 이상하면 바로 "되돌리기"를 함
7. 6의 확인이 끝난 뒤에만 머지 커밋에 주석 달린 고정 태그 `v1.N.M`을 붙임. 주석에 변경 요약과 시험한 PR·이슈 번호를 적음. 확인에 실패해 되돌린 커밋에는 고정 태그를 붙이지 않으므로, 고정 태그는 모두 검증을 마친 버전임

되돌리기
- 다른 저장소(`@v1` 호출): `v1` 태그를 직전 고정 태그(`v1.N.M`)로 다시 옮김
- `v1`을 옮길 수 없으면 해당 저장소의 호출 파일을 `@v1.x.y`(정상 고정 태그)로 바꾸는 PR을 올림. `.github/workflows/` 변경이라 `master` code owner 승인이 필요함. 고정 태그 호출 중에도 이슈·댓글 재검사는 `.github` 원본 안에서 `@v1`을 부르므로, `v1`이 복구될 때까지 재검사 결과는 무시하고 PR 이벤트로 다시 검사함
- `.github` 저장소 자체(로컬 호출): 태그를 옮겨도 기본 브랜치의 원본이 그대로 실행되므로 문제 커밋을 되돌리는 PR(`git revert`)을 올려 머지함. 검사 장애 때문에 이 PR도 머지할 수 없으면 `master` 우회로 머지하고 사유 댓글을 남김(8절, `master` 구성원 부재 시 비상 절차)
- 공통: 긴급 완화가 필요하면 해당 저장소 룰셋의 필수 검사만 잠시 빼고 승인 규칙은 유지함
- 아직 전환하지 않은 저장소(`engineering-playbook@v2` 호출)는 `v2`를 옮기지 않으므로 되돌릴 대상이 아님. 문제가 생기면 그 저장소의 호출 파일을 `.github` `@v1`로 바꾸는 PR을 올림

새 저장소 연결
1. `.github` 저장소 `workflow-templates/`의 두 파일(`repo-rule-keeper.yml`, `repo-rule-keeper-issue.yml`)을 저장소 `.github/workflows/`에 같은 이름으로 복사함. 저장소 Actions "New workflow" 화면의 조직 견본으로 추가해도 됨
   - 비공개 저장소는 PR용 호출 파일 마지막 줄의 `repo-rule-keeper.yml@v1`을 `repo-rule-keeper-private.yml@v1`로 바꿈
2. 이슈 폼, PR 템플릿, CODEOWNERS를 `.github` 저장소 `templates/`에서 복사함
3. 룰셋 필수 검사를 등록함. 상태 이름은 PR 대상이 기본 브랜치이면 `repo-rule-keeper`, 아니면 `repo-rule-keeper (<대상>)`임
   - 기본 브랜치 룰셋(`main`만 쓰는 저장소의 `main` 포함): `repo-rule-keeper`
   - `dev`가 기본인 저장소의 `main` 룰셋: `repo-rule-keeper (main)`. 이 상태는 `main`에 호출 파일이 들어간 뒤(다음 릴리스)에만 생기므로, 그전에 등록하면 `main` 대상 PR은 우회로 머지해야 함(8절)
4. `.github/dependabot.yml`과 Dependabot 보안 설정은 [conventions/repos.md](../conventions/repos.md) "보안 설정"
5. 전체 체크리스트는 [conventions/repos.md](../conventions/repos.md) "새 저장소 추가"와 [conventions/issue-pr.md](../conventions/issue-pr.md) "새 저장소 추가"

- Actions 사용 분
  - backend-docs(비공개)는 사용 분이 듦. 무료는 월 2000분
  - PR 이벤트 1번에 "규칙 검사" 잡 1개가 실행됨(공개·비공개 같음). 댓글 재검사 1번에는 "이슈 정리·연결 PR 찾기" 1개와 대상 PR마다 "규칙 검사" 1개가 실행됨(공개·비공개 같음)
  - 이슈 이벤트 1번에는 "이슈 정리·연결 PR 찾기" 잡 1개가 실행됨. 이슈를 처음 열 때는 Priority가 채워질 때까지(최대 생성 2분 뒤) 기다림
  - 부족하면 그 저장소 호출 파일 두 개의 이벤트 종류를 함께 줄임. PR 이벤트만 줄여서는 댓글 재검사 비용이 줄지 않음

## 10. 알려진 한계

- 같은 커밋 PR의 동시 판정에는 짧은 틈이 남음
  - 최종 판정이 기록 직후 한 번 더 확인하지만 그 사이 다른 PR이 열리면 성공이 잠시 보일 수 있음
  - 필수 상태를 다른 워크플로가 같은 이름으로 쓸 수 있는 한계도 있음
  - 둘 다 GitHub App 도입(이슈 #91)에서 해소할 예정임. 그전에는 워크플로 파일 변경에 code owner 승인을 요구해 보완함([conventions/repos.md](../conventions/repos.md) "룰셋 표준"의 워크플로 파일 리뷰)
- 이슈 #106의 남은 항목은 시즌 뒤에 처리함
  - 다른 팀원 계정이 만든 PR에서 담당자·리뷰어 규칙 실사용 확인
  - 이슈 편집 재검사 뒤에도 이전 실행의 "규칙 검사" 잡이 빨간 X로 남는 표시 개선(6절)
- 비공개 무료 플랜인 backend-docs는 룰셋을 강제할 수 없음. `main` 직접 push 감지 워크플로 등으로 보완함(같은 절)
- Priority와 보드·Project는 워크플로의 `GITHUB_TOKEN`으로 쓸 수 없어 알림만 함(7절)
