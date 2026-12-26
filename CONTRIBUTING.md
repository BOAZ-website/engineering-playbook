> 최종 검토일: 2026-12-26

# 기여 가이드

BOAZ 서비스운영팀의 공통 개발 규칙을 모아 둔 저장소입니다. 다른 모든 BOAZ-website 저장소의 규칙 원천이므로, 여기서 고친 내용이 모든 저장소에 영향을 줍니다.

## 규칙

브랜치, 커밋, 이슈, PR, 리뷰 규칙은 이 저장소의 [conventions/](conventions/)를 따릅니다. 문서를 고치는 순서는 [README](README.md)의 "문서를 고치는 방법"에 있으니 그대로 따르고 여기에 다시 적지 않습니다.

- 이슈는 `tools/new-issue.sh`로 만듭니다.
- 이 저장소는 기본 브랜치가 `main`이며 `dev`가 없습니다. 기능 PR도 `main`으로 올립니다.
- 커밋 메시지는 `type: 설명 (#이슈번호)` 형식입니다(type 11종: feat fix docs style refactor test chore ci build perf revert).
- PR 제목은 `[Type] 내용`, 본문은 PR 템플릿을 쓰고 `Closes #번호` 1개로 이슈를 연결합니다.

## 라이선스

이 저장소에 올리는 기여물은 문서(`.md`)는 [CC BY 4.0](./LICENSE-docs), 워크플로와 스크립트 같은 코드는 [Apache-2.0](./LICENSE)으로 제공됩니다. BOAZ 이름과 로고는 라이선스에 포함되지 않습니다.

## 문서를 고칠 때

- 클론한 뒤 커밋 메시지 훅을 한 번 켭니다.

  ```bash
  git config core.hooksPath .githooks
  ```

- 고친 문서 맨 위의 "최종 검토일"을 갱신합니다.
- 규칙 자체를 바꾸면 [decisions/_template.md](decisions/_template.md)로 결정 기록을 함께 추가합니다.
- 문서 작성 규칙은 [conventions/doc-writing.md](conventions/doc-writing.md), 문체·가독성 기준은 [conventions/doc-style.md](conventions/doc-style.md)를 따릅니다.
- 이 저장소는 공개 저장소이므로 실명, 계정명, 이메일, 시크릿, 계정 ID, 자원 ID, 내부 도구 링크를 적지 않습니다.
- 다른 문서와 내용이 어긋나지 않는지 확인합니다.
