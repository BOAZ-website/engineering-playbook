> 담당 역할: PM | Product Engineer
> 최종 검토일: 2026-12-02
> 적용 범위: BOAZ-website 조직의 모든 저장소
> 상태: 확정

# 용어집

신입이 처음 만나는 git·GitHub·팀 용어를 한 줄로 풀이함. 규칙은 적지 않고 원문 링크만 둠. 작업 순서는 [process/work-guide.md](../process/work-guide.md)

| 용어 | 뜻 | 원문 |
|---|---|---|
| 원격(remote) | GitHub에 있는 저장소. 내 컴퓨터 저장소와 구분해 부름. 기본 이름은 `origin` | [git.md](git.md) |
| 업스트림(upstream) | 로컬 브랜치가 짝으로 추적하는 원격 브랜치. `git push -u`로 설정함. 잘못 잡히면 인자 없는 `git push`가 실패하거나 `dev`로 향함 | [git.md](git.md) "브랜치 흐름" |
| refspec | 받을 원격 브랜치와 저장할 이름을 적는 표기(`+refs/heads/dev:refs/remotes/origin/dev`). 저장소의 fetch 설정과 관계없이 `origin/dev`가 갱신되게 함 | [git.md](git.md) "브랜치 흐름" |
| fast-forward | 내 브랜치에 새 커밋이 없어 머지 커밋 없이 기준 브랜치의 끝으로 앞당겨지는 병합 | [git.md](git.md) "브랜치 흐름" |
| 머지 커밋 | 두 브랜치를 합쳤다는 기록을 담은 커밋. PR 머지와 `dev` 반영 때 생김. squash·rebase 머지는 쓰지 않음 | [code-review.md](code-review.md) "규칙" |
| 역머지 | `main`에만 있는 hotfix 수정을 `dev`에 다시 합치는 PR | [release.md](../process/release.md) "hotfix" |
| 보호 브랜치 | 직접 push할 수 없는 브랜치. `main`, `dev` | [git.md](git.md) "브랜치" |
| 룰셋(ruleset) | GitHub 저장소 설정의 브랜치 보호 규칙. 직접 push 금지, 승인 1명, 필수 검사를 강제함 | [repos.md](repos.md) "룰셋 표준" |
| 필수 검사(커밋 상태) | 머지 전에 성공해야 하는 검사. `repo-rule-keeper`와 저장소 CI. 머지는 잡 표시가 아니라 이 커밋 상태로 판정함 | [issue-pr.md](issue-pr.md) "PR 검사 `repo-rule-keeper`" |
| code owner | 지정된 경로의 변경에 승인이 필요한 사람 또는 팀(`.github/CODEOWNERS`). 워크플로 파일 변경은 `master` 팀이 맡음 | [repos.md](repos.md) "룰셋 표준" |
| 우회(bypass) | 룰셋의 승인·필수 검사 없이 머지하는 것. `master` 팀만 가능하며 사유 댓글과 사후 리뷰가 필요함 | [repos.md](repos.md) "룰셋 표준" |
| `master` 팀 | 룰셋 우회와 code owner를 맡는 고정 GitHub 팀. 서비스운영팀장과 서비스운영팀원 1명으로 구성함 | [repos.md](repos.md) "룰셋 표준" |
| 초안 PR(Draft PR) | 머지할 수 없는 작업 중 PR. 방향을 미리 확인할 때 씀. 준비되면 Ready for review로 바꿈 | [code-review.md](code-review.md) "초안 PR" |
| `Closes` | PR 본문에 `Closes #번호`를 쓰면 머지 때 이슈가 자동으로 닫히는 키워드. PR 하나에 1개 | [issue-pr.md](issue-pr.md) "PR 제목과 이슈 연결" |
| 하위 이슈(Sub-issue) | 큰 작업을 PR 단위로 나눈 이슈. PR마다 하위 이슈 하나를 `Closes`로 닫음 | [issue-pr.md](issue-pr.md) "PR 제목과 이슈 연결" |
| 사유 댓글 | 체크하지 못한 항목마다 `사유: <항목 문구 앞부분> / <이유>` 형식으로 남기는 댓글 | [issue-pr.md](issue-pr.md) "사유 댓글 형식" |
| 앞 PR 위에 쌓은 PR | 머지되지 않은 앞 PR의 브랜치에서 만들어 그 브랜치를 대상으로 올린 PR | [repo-rule-keeper.md](../process/repo-rule-keeper.md) 3절 |
| Re-run all jobs | Actions 실행 화면에서 실패한 검사를 처음부터 다시 돌리는 버튼. API 오류 등으로 실패했을 때 씀 | [repo-rule-keeper.md](../process/repo-rule-keeper.md) 4절 |
| repo-rule-keeper | PR·이슈의 제목, 이슈 연결, 담당자·리뷰어, 체크리스트 사유를 검사하는 재사용 워크플로 | [repo-rule-keeper.md](../process/repo-rule-keeper.md) |
| CodeRabbit | PR에 자동으로 리뷰 코멘트를 다는 AI 리뷰 도구. 사람 승인 수에 들어가지 않음 | [code-review.md](code-review.md) "규칙" |
| 동결(freeze) | 모집 시즌 등에 인프라 apply를 금지하는 기간. 앱 배포 금지와 별개임 | [products/infra.md](../products/infra.md) "동결" |
| Product Engineer | 담당 영역을 고정하지 않고 모든 저장소의 개발과 리뷰에 참여하는 서비스운영팀 엔지니어 | [org/roles-and-authority.md](../org/roles-and-authority.md) |
| 장애 주관 이슈 | 장애 1건을 묶는 상위 이슈. engineering-playbook에 `[Incident]`로 만듦 | [process/incident.md](../process/incident.md) |
