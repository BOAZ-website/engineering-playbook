> 담당 역할: PM | Product Engineer
> 최종 검토일: 2026-12-11
> 적용 범위: 서비스운영팀 전체
> 상태: 확정

# 팀 기본 규칙

팀원이 서로 지키는 기본 약속. 다른 문서의 규칙은 가리키기만 하고, 숫자는 이 문서에서 새로 정한 값만 적음

## 1. 채널과 기록 원칙

- 결정과 작업 논의는 GitHub 이슈·PR에 함
- 팀 소통 채널은 카카오톡이며 이 문서의 "팀 메신저"·"메신저"는 카카오톡을 뜻함. 카카오톡은 알림, 빠른 질문, 장애에 씀
- PR을 올리고 리뷰어를 지정하면 작성자가 카카오톡으로 그 리뷰어에게 리뷰를 요청함. GitHub 알림만으로 끝내지 않음(`conventions/code-review.md` "응답 기준")
- 메신저에서 합의한 공개 가능한 개발 결정은 합의를 끌어낸 담당자가 이슈로 옮김. 대표진·운영진 요구 합의와 비개발·비공개 결정은 `conventions/record-locations.md`의 원천 위치에 남김
- 대표진·운영진에게 전달하는 일은 PM이 하고, 부재 시 경로는 6절을 따름
- 메신저 이름과 채널 구성은 `org/onboarding.md`가 가리키는 비공개 온보딩 안내에 있음

## 2. 응답·연락 시간

- 평일에 받은 멘션은 24시간 안에 확인 표시를 함. 답이 늦어지면 언제 답할지 적음
  - 주말·공휴일이 끼면 다음 평일 종료까지 확인함
  - 3절로 미리 공유한 부재 중에는 복귀 뒤 첫 평일까지 확인함
- 밤 10시부터 다음 날 오전 9시까지는 응답을 기대하지 않음. 예외는 심각도 높은 장애와 모집 기간 호출(`process/incident.md` "심각도")
- 리뷰 응답 기한은 `conventions/code-review.md`, 장애와 hotfix의 기한은 `process/incident.md`, 배포 승인 시간은 `process/release.md` "운영 배포 승인"을 따름
- playbook 우회 머지가 끝나면 리뷰 요청도 이 절과 `conventions/code-review.md` 기한을 따름

## 3. 부재 공유

- 3일 이상 응답이 어려우면(시험, 여행 등) 미리 팀 메신저에 기간을 적음. 진행 중인 PR·리뷰·마감을 어떻게 처리할지도 함께 적음
- 일의 재배정은 `process/dev-cycle.md` "스프린트 도중 재계획", `master` 구성원의 장기 부재는 `org/handover.md`를 따름

## 4. 막혔을 때

- 순서
  1. 문서(playbook, 저장소 README)를 확인함
  2. 30분 넘게 막히면 이슈·PR에 질문 댓글을 쓰고 그 영역 경험자를 멘션함
  3. 하루가 지나도 풀리지 않으면 팀 메신저 전체 질문 또는 다음 스프린트 회의 안건으로 올림
- PM에게 올리는 결정은 `org/pm-guide.md` 3절 사항만임. 리뷰어 재지정 같은 절차상 요청은 `conventions/code-review.md`를 따라 PM에게 보냄
- 승인, 권한, 선행 결정이 막으면 바로 그 역할에 물음. 무응답이면 PM 대리에게 묻고, 권한자가 없으면 티켓을 보류함

## 5. 질문 방법

- 하려던 일, 해 본 것, 기대한 결과와 실제 증상(오류 원문)을 적음. 공개 이슈에는 시크릿, 개인정보, 내부 운영 정보를 빼고 적음(`conventions/doc-writing.md`)

## 6. PM 부재 시 경로

- PM이 부재하면 PM 대리가 맡음. PM 대리는 서비스운영팀장과 같은 기수의 Product Engineer 1명이며, 따로 지정하지 않고 `master` 팀 구성을 따름(`org/access.md`)
- 맡는 범위와 보류 사항은 `org/roles-and-authority.md` "결정 권한"의 PM 대리 행을 따름
- 장애 대응과 전달은 PM 대리보다 `process/incident.md`의 경로(PM 무응답 시 먼저 본 사람)가 우선함

## 7. 다른 문서에 있는 규칙

| 주제 | 원문 |
|---|---|
| 회의(스프린트), 회의록 위치 | `process/dev-cycle.md` "스프린트", `conventions/record-locations.md` |
| 리뷰 태도·표시·기한 | `conventions/code-review.md` |
| 장애 응답 | `process/incident.md` |
| 배포 승인 | `process/release.md` "운영 배포 승인" |
| AI 도구 사용 | `conventions/ai-usage.md` |
| 이의 제기 | `org/roles-and-authority.md` "이견 조정" |

## 8. 개정

- 일반 playbook PR(승인 1명)로 바꿈. 규칙이 바뀌면 `decisions/`에 기록함. 기수 교체 때 `org/handover.md` 체크 항목에서 이 문서를 다시 읽고 확인함

## 새 규칙 하나

회의나 메신저에서 정한 공개 가능한 개발 결정은 담당자가 이슈로 옮김. 담당자가 바뀌어도 경위를 이슈에서 찾기 위함. 그 밖의 결정은 `conventions/record-locations.md`의 원천 위치에 남김
