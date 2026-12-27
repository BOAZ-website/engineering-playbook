> 담당 역할: PM | Product Engineer
> 최종 검토일: 2026-12-27
> 적용 범위: BOAZ-website 조직의 모든 저장소
> 상태: 확정

# AI 도구 사용 규칙

코드, 문서, 이슈, PR 작성에 AI 도구를 쓸 때 모든 저장소에 같이 적용하는 규칙이다. 근거: `decisions/0006-repo-rule-keeper-v2-and-repo-standards.md`(2026-11-29 PM 결정), `decisions/0043-private-spec-ai-use-and-ai-mark-check.md`(2026-12-27 PM 결정).

## 규칙

| 항목 | 규칙 |
|---|---|
| playbook 필수 받기 | 어느 저장소에서든 개발 작업 전에 engineering-playbook을 같은 상위 폴더에 클론한 뒤 공식 저장소 `main`과 같은 커밋이며 수정 파일이 없는 상태로 맞춘다(확인 절차는 `conventions/repos.md` 견본). 받지 못하면 AI는 개발 작업을 시작하지 않는다 |
| 책임 | AI가 만든 변경도 책임은 PR 작성자에게 있다. 리뷰어는 AI가 만들었는지와 관계없이 같은 기준으로 리뷰한다 |
| PR 본문 "확인" | 직접 실행하거나 확인한 내용만 적는다. 실행하지 않은 검증을 했다고 적지 않는다 |
| 외부 AI 도구에 넣지 않는 것 | 시크릿, 개인정보(지원자 정보 등) |
| 비공개 명세(backend-docs) | 입력을 학습에 쓰지 않도록 설정한 AI 도구로만 다룬다. 명세 내용을 공개 저장소의 코드 주석, 문서, 이슈, PR에 옮기지 않는다 |
| AI 생성 표기 | 커밋 메시지, PR·이슈 본문, 코드 주석에 AI 공동 작성자나 생성 도구 표기(`Co-Authored-By: <AI>`, `Generated with ...`, 🤖 등)를 넣지 않는다. 도구가 자동으로 붙이면 지우고 올린다(아래 "AI 표기 검사" 절) |
| 이슈 생성 | AI로 이슈를 만들 때는 `tools/new-issue.sh`를 쓴다(필수 6값을 한 번에 지정, `conventions/issue-pr.md` "이슈") |
| Codex GitHub 앱 | 조직 전체 저장소에 설치한다. 쓰고 싶은 사람만 쓰고 비용은 각자 본인 ChatGPT 구독으로 낸다(팀 비용 없음). CodeRabbit 리뷰를 보완할 때만 쓰며 저장소 자동 리뷰(Code review)는 켜지 않는다(아래 "Codex GitHub 앱" 절) |
| 저장소 AI 지침 파일 | `AGENTS.md`, `CLAUDE.md`에 필수 받기, 협업 규칙, 작업별로 먼저 읽을 문서 블록을 견본 그대로 두고 playbook 규칙 본문은 복사하지 않는다(견본은 `conventions/repos.md` "저장소 쪽 안내 문구 견본"). 저장소 고유 내용은 아래 "저장소 AGENTS.md에 적는 것" 절을 따른다 |

- playbook 필수 받기
  - 받지 못하면 AI는 코드 수정, 커밋, 이슈·PR 생성을 시작하지 않고 사용자에게 알린다.
  - 모든 개발 규칙은 playbook을 따르며 저장소 지침 파일과 다르면 playbook이 우선한다(2026-11-29 PM 결정).
  - 예외: 파일 수정·커밋·푸시·이슈·PR 생성·댓글 게시를 하지 않는 읽기·리뷰·질문 답변은 받기 없이 할 수 있다. 이때 playbook 기준을 확인하지 못했음을 결과에 밝힌다.
- AI가 쓴 코드와 설명은 그럴듯해도 틀릴 수 있어 작성자가 직접 확인해야 한다. 확인하지 않은 내용을 PR 본문 "확인"에 적으면 리뷰어가 검증 범위를 잘못 판단한다.
- 외부 AI 도구에 넣은 값은 회수하기 어렵다. 시크릿과 개인정보는 처음부터 넣지 않는다.
- 시크릿 규칙은 `conventions/doc-writing.md` "공개 저장소에 적지 않는 것"과 `conventions/repos.md` "룰셋 표준"의 "보안 설정"을 따른다.
- AI에게 문서 작성을 맡길 때도 `conventions/doc-writing.md`와 `conventions/doc-style.md`를 따르게 한다.

## AI 표기 검사

| 항목 | 기준 |
|---|---|
| 커밋할 때 | 저장소의 `commit-msg` 훅이 거절한다(적용 저장소는 `conventions/git.md` "커밋") |
| PR에서 | `repo-rule-keeper`가 PR 본문과 커밋 메시지를 검사한다. 시행일은 2026-12-27이며 그날 이후에 만든 커밋만 본다 |
| 거절하는 표기 | 줄 맨 앞에 있는 AI 공동 작성자(`Co-Authored-By: <AI>`)와 생성 도구 표기(`Generated with <AI>` 등) |
| 통과하는 것 | 사람 공동 작성자, 줄 중간에서 도구 이름을 언급하거나 표기를 인용한 경우. PR 본문은 코드 블록과 주석 안의 인용도 통과한다 |
| 검사하지 않는 것 | Dependabot PR과 Dependabot이 만든 커밋(PR 검사). 릴리스 PR(`dev` → `main`)은 이미 머지된 커밋을 다시 고칠 수 없어 본문만 검사한다 |

- 걸렸을 때 고치는 방법
  - PR 본문: 표기를 지우고 저장한다.
  - 아직 올리지 않은 마지막 커밋: `git commit --amend`로 그 줄을 지운다.
  - 이미 올렸거나 마지막이 아닌 커밋: 강제 push를 하지 않고 새 브랜치로 옮긴다.
    1. 최신 대상 브랜치에서 새 브랜치를 만들고 `git merge --squash <이전 브랜치>`를 실행한다.
    2. `git commit -m "type: 설명 (#이슈번호)"`로 커밋한다. `-m` 없이 커밋하면 기본 메시지에 옛 표기가 남는다.
    3. 이전 PR을 닫고 새 PR을 만든다.
- 사람 이름이 AI 도구 이름과 같으면 성을 함께 적는다.

## 저장소 AGENTS.md에 적는 것

공통 블록과 협업 규칙 외에 아래 내용을 적는다. 절 이름과 순서는 저장소가 정하며, 자세한 내용이 다른 문서에 있으면 위치만 적는다.

| 내용 | 적는 것 |
|---|---|
| 역할과 스택 | 저장소가 맡은 일과 주요 기술 한두 줄 |
| 설치·실행 | 명령 또는 명령이 있는 문서의 위치 |
| PR 전 검사 | PR을 올리기 전에 통과해야 하는 명령. 없으면 직접 확인할 항목 |
| 주의점 | 코드만 봐서는 알기 어려운 제약과 하지 말아야 할 일 |


## AI 지침과 훅 관리

근거: `decisions/0046-ai-guidance-maintenance.md`.

| 항목 | 규칙 |
|---|---|
| 고치는 시점 | AI가 저장소 규칙을 빠뜨리는 일이 반복되면 그 저장소에 이슈를 만들어 지침을 고친다 |
| 커밋 훅을 고친 PR | 거절해야 하는 예와 통과해야 하는 예를 하나씩 실행하고 결과를 PR 본문 "확인"에 적는다 |
| AI 지침 파일을 고친 PR | 새 대화에서 AI에게 고친 내용을 물어 지침대로 답하는지 보고 결과를 PR 본문 "확인"에 적는다 |
| 기수가 바뀔 때 | playbook 문서를 검토할 때 저장소마다 `AGENTS.md`를 견본(`conventions/repos.md`)과 비교하고 낡은 내용을 지운다 |
| 스킬 | 공통 기준을 두지 않는다. 필요한 저장소가 판단해서 만든다 |
| AI 도구 설정 파일 | `.claude/settings.json`은 저장소에 커밋하지 않고 각자 개인 설정에서 관리한다 |
| CodeRabbit이 읽는 문서 | 저장소의 `.coderabbit.yaml`에 리뷰에 필요한 playbook 문서를 지정한다. `AGENTS.md`에 위치만 적은 문서는 CodeRabbit이 읽지 않는다 |
| CodeRabbit과 backend-docs | 공개 저장소의 `.coderabbit.yaml`에 backend-docs를 지정하지 않는다. CodeRabbit은 읽은 문서의 문장을 리뷰 댓글에 인용하므로 비공개 명세가 공개될 수 있다 |
| backend-docs 안내 | backend, frontend, frontend_admin의 `AGENTS.md`에 API·인증·권한 작업 전에 backend-docs 명세를 읽으라고 적는다 |

## Codex GitHub 앱

근거: `decisions/0028-codex-github-app-optional-self-paid.md`(2026-12-22 PM 결정).

| 항목 | 규칙 |
|---|---|
| 설치 | ChatGPT Codex Connector를 조직 전체 저장소에 설치한다. 설치·범위 변경은 조직 관리자가 한다 |
| 사용 대상 | 쓰고 싶은 팀원만 쓴다. 쓰지 않는 사람은 할 일이 없다 |
| 비용 | 각자 본인 ChatGPT 유료 구독으로 낸다. 팀 비용으로 구독하거나 사용량을 대신 내지 않는다 |
| 계정 연결 | 쓰는 사람이 본인 ChatGPT 계정의 Codex 설정 Connectors에서 본인 GitHub 계정을 연결한다 |
| 리뷰 사용 시점 | 다음 두 경우에만 쓴다. (1) CodeRabbit 리뷰를 받은 뒤 더 구체적인 리뷰가 필요할 때 (2) CodeRabbit 리뷰 요청 한도를 다 써서 리뷰를 받을 수 없을 때. CodeRabbit 리뷰를 대신하는 기본 리뷰로 쓰지 않는다 |
| 리뷰 요청 | PR 코멘트에 `@codex review`를 남긴다. 코멘트를 단 사람의 계정과 사용량으로 실행되며 연결하지 않은 사람이 달면 안내 문구만 돌아온다 |
| 작업 요청 | PR 코멘트 `@codex <요청>` 또는 Codex 화면에서 저장소를 골라 요청한다. 결과 커밋·PR도 이 문서의 다른 규칙과 `conventions/issue-pr.md`를 따른다 |
| 비공개 저장소 | 학습 사용을 끈 계정으로만 쓴다. ChatGPT 설정 Data controls의 "Improve the model for everyone"과 Codex 설정의 학습 관련 항목을 끈다 |
| 저장소 자동 리뷰 | 켜지 않는다 |
| 승인 | Codex 리뷰는 자동 AI 리뷰라 승인·차단으로 세지 않는다(`conventions/code-review.md`) |

- 기본 자동 리뷰는 CodeRabbit이 맡는다. Codex는 개인 구독 사용량을 쓰므로 CodeRabbit으로 부족한 경우에만 쓴다.
- 저장소 자동 리뷰를 켜면 PR마다 리뷰가 돌고 사용량이 설정을 켠 한 사람에게 몰릴 수 있어 각자 구독 원칙과 맞지 않는다. CodeRabbit 자동 리뷰와도 겹친다.
- 비공개 저장소 학습 차단
  - Codex 클라우드 작업은 저장소 전체를 OpenAI 실행 환경으로 가져간다. 특정 저장소만 막아도 같은 내용이 다른 비공개 저장소 코드에 있어 막는 효과가 없으므로 계정 설정으로 막는다.
  - 개인 플랜(Free·Plus·Pro)은 학습 사용 설정이 기본으로 켜져 있고 Codex 작업에도 적용되어 비공개 코드와 명세가 학습에 쓰일 수 있다. Business·Enterprise 워크스페이스는 기본으로 학습에 쓰지 않는다.
- Codex 실행 환경(Environments)의 비밀 값에도 "외부 AI 도구에 넣지 않는 것" 규칙을 적용한다. 운영 자격 증명을 넣지 않는다.

## 미결

| 질문 | 결정 필요 주체 | 필요 시점 |
|---|---|---|
| 없음 | | |
