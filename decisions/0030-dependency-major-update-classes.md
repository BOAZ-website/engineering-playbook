> 담당 역할: PM
> 최종 검토일: 2026-12-23
> 적용 범위: Dependabot을 쓰는 모든 저장소(backend, frontend, frontend_admin, design-system, product-infra, backend-docs, engineering-playbook)
> 상태: 확정

# 0030 의존성 major 업데이트 처리 규칙

결정 기록 형식은 MADR을 차용함

## 상태

| 항목 | 값 |
|---|---|
| 상태 | 채택 |
| 결정일 | 2026-12-23 |
| 결정자(역할) | PM |
| 의견을 준 역할 | Product Engineer(frontend·backend), 인프라 담당 |

- 관련 이슈: #278, .github#43
- 대체 범위: 0027의 "모집 시즌 중 major PR: 시즌이 끝날 때까지 둠"(A 분류와 Critical·High 보안 업데이트를 예외로 둠)과 받지 않을 major를 PR 댓글로만 무시하던 방식(E 분류는 `dependabot.yml` `ignore`에 넣음). 0027의 나머지는 그대로 유지함

## 배경

- 2026-12-23 frontend·frontend_admin의 major Dependabot PR을 처리하면서 CI 통과만으로는 판단할 수 없는 사례가 몰림. vite 8(frontend#332)은 CI를 모두 통과했지만 빌드 CSS에서 `backdrop-filter`가 빠졌고, `@types/node` 26(frontend#330)은 실행 환경 Node 24와 기준이 어긋났고, Actions major 4건은 PR CI가 배포·롤백 워크플로를 실행하지 않았음
- 기존 규칙(`conventions/repos.md` "보안 설정")에는 major PR의 승인·대기 기간·시즌 보류만 있고, 무엇을 확인하고 언제 머지하며 어떤 major를 받지 않는지는 없었음

## 선택지

| 선택지 | 내용 | 장점 | 단점 | 채택 | 탈락 사유 |
|---|---|---|---|---|---|
| A | `conventions/repos.md` Dependabot 절에 "major 업데이트 처리"를 추가하고 이 기록에 근거를 남김 | 승인·대기 기간·ignore 규칙과 한곳에 모임 | 절이 길어짐 | 채택 | |
| B | 의존성 업데이트 전용 문서를 새로 만듦 | 절이 짧아짐 | 기존 Dependabot 규칙과 두 곳으로 나뉨 | | 규칙이 갈라져 어긋날 위험 |
| C | 저장소별 지침 파일(AGENTS.md 등)에 둠 | 저장소에 맞는 항목만 둠 | 공통 기준이 저장소마다 달라짐 | | playbook이 공통 규칙의 기준이라는 원칙과 맞지 않음 |
| D | 머지를 막는 워크플로(분류 검사, 릴리스 기간 차단)를 만듦 | 규칙을 강제함 | 분류는 사람이 판단해야 하고, 보안 예외·A 분류를 가려내기 어려워 우회가 잦아짐 | | major PR이 월 몇 건이라 유지 비용이 이득보다 큼 |

- 이전에 시도한 것: 없음. major는 담당 팀 승인만 요구했음

## 결정

- major는 바꾸는 대상에 따라 A 개발 도구, B 빌드 산출물, C 실행 동작, D 배포·인프라 경로, E 실행 환경과 묶임으로 분류하고, 분류별 확인·머지 시점·받지 않는 기준을 `conventions/repos.md` "major 업데이트 처리"로 정함

## 근거

- vite 8은 CI가 모두 통과했으므로, 빌드 산출물을 바꾸는 major는 산출물·화면 비교를 따로 요구해야 함
- `@types/node`처럼 실행 환경과 묶인 패키지는 타입 검사가 통과해도 기준이 어긋남. PR 댓글로 무시하면 저장소에 기록이 남지 않으므로 `dependabot.yml` `ignore`에 사유와 함께 둠
- 배포·롤백 워크플로는 PR CI가 실행하지 않고 비운영 배포 환경도 없어 첫 실행이 운영 배포임. 단독 릴리스로 내보내고, 롤백 워크플로 없이 되돌리는 방법을 먼저 확인해야 함
- 수정이 작고 산출물이 같은 major(`@eslint/js` 10, frontend_admin#309)는 봇 PR에 얹어 처리할 수 있었고, 설정이 필요한 major(vite 8)는 대체 PR(frontend#340)이 맞았음. 둘을 가르는 기준이 필요함
- Codex 반박 리뷰에서 대체 PR에도 같은 기준 적용, 보안 업데이트 예외, design-system `dist/` 재빌드와의 우선순위, Terraform state 복구 확인이 빠졌다는 지적을 받아 반영함
- 하지 않는 것: 머지를 막는 워크플로, 시각 회귀 SaaS, 자동 머지, 산출물 비교 전용 상시 job, 비운영 배포 환경 신설. 대신 major PR에 안내 댓글을 다는 것으로 충분함(.github#43)

## 후속

| 항목 | 담당 | 기한 | 완료 조건 |
|---|---|---|---|
| `dependabot-approve`에 major PR 안내 댓글 추가 | PM | 2026-12-31 | .github#43 머지와 `v1` 태그 이동 |
| frontend `@types/node` major 무시를 PR 댓글에서 `dependabot.yml` `ignore`로 옮김(frontend#330은 2026-12-23 닫고 ignore 댓글을 남김) | [담당 미정] | 2027-01-09 | `ignore` 추가 PR 머지 |

- 되돌림 조건: 분류에 맞지 않는 major가 두 번 이상 나오거나, 규칙이 지켜지지 않아 major로 인한 운영 장애가 생기면 다시 검토함
