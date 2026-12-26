> 담당 역할: PM | Product Engineer
> 최종 검토일: 2026-12-26
> 적용 범위: BOAZ-website 조직의 모든 저장소
> 상태: 확정

# AI 도구 사용 규칙

코드, 문서, 이슈, PR 작성에 AI 도구를 쓸 때 모든 저장소에 같이 적용하는 규칙이다. 근거: `decisions/0006-repo-rule-keeper-v2-and-repo-standards.md`(2026-11-29 PM 결정).

## 규칙

| 항목 | 규칙 |
|---|---|
| playbook 필수 받기 | 어느 저장소에서든 개발 작업 전에 engineering-playbook을 같은 상위 폴더에 클론한 뒤 공식 저장소 `main`과 같은 커밋이며 수정 파일이 없는 상태로 맞춘다(확인 절차는 `conventions/repos.md` 견본). 받지 못하면 AI는 개발 작업을 시작하지 않는다 |
| 책임 | AI가 만든 변경도 책임은 PR 작성자에게 있다. 리뷰어는 AI가 만들었는지와 관계없이 같은 기준으로 리뷰한다 |
| PR 본문 "확인" | 직접 실행하거나 확인한 내용만 적는다. 실행하지 않은 검증을 했다고 적지 않는다 |
| 외부 AI 도구에 넣지 않는 것 | 시크릿, 개인정보(지원자 정보 등), 비공개 명세(backend-docs) |
| AI 생성 표기 | 커밋 메시지, PR·이슈 본문, 코드 주석에 AI 공동 작성자나 생성 도구 표기(`Co-Authored-By: <AI>`, `Generated with ...`, 🤖 등)를 넣지 않는다. 도구가 자동으로 붙이면 지우고 올린다 |
| 이슈 생성 | AI로 이슈를 만들 때는 `tools/new-issue.sh`를 쓴다(필수 6값을 한 번에 지정, `conventions/issue-pr.md` "이슈") |
| Codex GitHub 앱 | 조직 전체 저장소에 설치한다. 쓰고 싶은 사람만 쓰고 비용은 각자 본인 ChatGPT 구독으로 낸다(팀 비용 없음). CodeRabbit 리뷰를 보완할 때만 쓰며 저장소 자동 리뷰(Code review)는 켜지 않는다(아래 "Codex GitHub 앱" 절) |
| 저장소 AI 지침 파일 | `AGENTS.md`, `CLAUDE.md`에 필수 받기, 협업 규칙, 작업별로 먼저 읽을 문서 블록을 견본 그대로 두고 playbook 규칙 본문은 복사하지 않는다(견본은 `conventions/repos.md` "저장소 쪽 안내 문구 견본") |

- playbook 필수 받기
  - 받지 못하면 AI는 코드 수정, 커밋, 이슈·PR 생성을 시작하지 않고 사용자에게 알린다.
  - 모든 개발 규칙은 playbook을 따르며 저장소 지침 파일과 다르면 playbook이 우선한다(2026-11-29 PM 결정).
  - 예외: 파일 수정·커밋·푸시·이슈·PR 생성·댓글 게시를 하지 않는 읽기·리뷰·질문 답변은 받기 없이 할 수 있다. 이때 playbook 기준을 확인하지 못했음을 결과에 밝힌다.
- AI가 쓴 코드와 설명은 그럴듯해도 틀릴 수 있어 작성자가 직접 확인해야 한다. 확인하지 않은 내용을 PR 본문 "확인"에 적으면 리뷰어가 검증 범위를 잘못 판단한다.
- 외부 AI 도구에 넣은 값은 회수하기 어렵다. 저장소가 공개이거나 개인정보가 걸린 자료는 처음부터 넣지 않는다.
- 시크릿 규칙은 `conventions/doc-writing.md` "공개 저장소에 적지 않는 것"과 `conventions/repos.md` "룰셋 표준"의 "보안 설정"을 따른다.
- AI에게 문서 작성을 맡길 때도 `conventions/doc-writing.md`와 `conventions/doc-style.md`를 따르게 한다.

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
