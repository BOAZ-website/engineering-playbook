> 담당 역할: PM
> 최종 검토일: 2027-01-01
> 적용 범위: 5개 Product 전체
> 상태: 확정

# 접근 권한

권한 보유 규칙의 기준은 `org/roles-and-authority.md`의 "접근 권한 보유 규칙"이다. 이 문서는 요청·부여·회수 절차를 다룬다. 보유자 이름과 계정은 적지 않고 팀 Notion에서 관리한다.

## 결정 사항

| 항목 | 규칙 |
|---|---|
| 기본 원칙 | 최소 권한. 작업에 필요한 권한만 부여한다 |
| 핵심 권한 | 2명 이상 보유(PM 포함) |
| 운영 배포 | PR 작성자·머지한 사람은 그 배포를 승인하지 않는다 |
| 기수 교체 | 부여·회수를 PM이 확인한다 |

핵심 권한은 한 사람이 빠져도 행사할 수 있어야 하므로 2명 이상이 보유한다. 운영 배포는 작성자가 직접 승인하면 검토 단계가 의미를 잃으므로 작성자·머지한 사람과 승인자를 분리한다.

## 권한 목록

| 권한 | 보유 규칙 | 비고 |
|---|---|---|
| 저장소 쓰기 | 전원 | 5개 Product 저장소 |
| AWS 읽기 전용 | 전원 | 콘솔 비밀번호 + MFA 필수, CLI는 `aws login`. 액세스 키는 발급하지 않는다(`org/aws-access.md`) |
| Terraform `plan` | 전원 | |
| AWS 관리자 | 2명 이상 | 읽기 전용과 같은 인증 방식. MFA 등록자만 지정 |
| Terraform `apply` | 2명 이상 | 관리자만 실행 |
| 운영 배포 승인 | 2명 이상 | 작성자·머지한 사람과 승인자 분리 |
| 경보 수신 그룹 소유자 | 2명 이상 | |
| 시크릿 읽기·쓰기 | 2명 이상 | |
| GitHub 조직 소유자 | 2명 이상 | |

- 경보 수신 그룹 소유자 교체 순서: 후임 소유자 추가 → 접근 확인 → 퇴임 소유자 제거. 멤버도 같은 날 정리하고 소유자가 0명인 순간을 만들지 않는다.

## GitHub 조직 설정

PM 결정(2026-11-29)에 따른 기준이며 설정 변경은 조직 소유자가 한다.

| 항목 | 규칙 | 현황(2026-11-29) |
|---|---|---|
| 2단계 인증(2FA) | 조직 설정으로 강제하지 않는다(PM 결정 2026-12-01, `decisions/0010-notion-record-locations.md`) | 꺼짐 |
| 멤버 기본 권한 | Read. 저장소 쓰기는 팀 단위로 준다(아래 "팀별 저장소 권한") | Read(2026-11-29 적용) |
| 조직 소유자(Owner) | 각 기수 PM 팀(1st-pm, 2nd-pmo, 3rd-PM, …) 구성원만. 나머지 팀원은 Member | 1st-pm·2nd-pmo 팀원만 Owner(2026-11-29 적용) |
| 저장소 생성 | 조직 소유자만. 새 저장소는 `conventions/repos.md` "새 저장소 추가" 절차를 따른다 | 조직 소유자만(2026-11-29 적용) |
| 외부 협력자(outside collaborator) | PM 승인 후 추가한다. 기한(절대 날짜)을 정하고 기한 후 회수한다 | 0명 |

- 2단계 인증(2FA):
  - 조직 설정으로 강제하면 2FA가 없는 멤버가 조직에서 빠지고 기수마다 설정 안내·확인 절차가 필요해 운영 부담이 크다.
  - 개인 계정 2FA 설정은 권장한다.
  - 조직 Owner 권한과 `master` 팀 권한을 주거나 넘기기 전에 권한을 주는 Owner가 받는 사람의 개인 2FA 설정 여부를 확인한다. 기수 교체 때 다시 확인한다.
  - 개인 2FA를 켜지 않았으면 권한을 주지 않는다.
- 조직 소유자(Owner):
  - 나머지 팀원은 Member이며 팀 권한으로 개발 작업을 한다.
  - Owner는 룰셋 우회 주체가 아니다(우회는 `master` 팀, `conventions/repos.md` "룰셋 표준").
  - 저장소 Admin으로 시크릿·룰셋·배포 설정을 관리한다.

### 팀별 저장소 권한

PM 결정(2026-11-29)에 따른 기준이다. 기본 권한이 Read이므로 쓰기 권한은 아래 팀 권한으로만 생긴다.

권한 부여 원칙은 아래와 같다.

| 구분 | 권한 | 이유 |
|---|---|---|
| 현재 활동 기수 팀(PM 팀, 엔지니어 팀, 디자인 팀) | 할당된 저장소 Maintain | 저장소를 관리하는 기수. 이슈·라벨·일부 설정까지 다룬다 |
| 이전 기수 팀 | 할당된 저장소 Write | 기여는 PR로 계속할 수 있게 둔다. 관리는 현재 기수가 맡는다 |
| 조직 Owner(각 기수 PM 팀 구성원) | 모든 저장소 Admin | 시크릿, 룰셋, 배포 환경 설정 |

- 기수가 바뀌는 날 현재 기수 팀의 Maintain을 Write로 낮추고 새 기수 팀에 Maintain을 준다(`org/handover.md` "GitHub 팀 교체" 순서 3, 9).
- 이전 기수 팀은 조직 `.github` 저장소(모든 기수 공통) 권한도 유지한다. 이전 기수가 Maintain을 갖고 있었다면 다른 저장소와 같이 Write로 낮춘다.
- 이전 기수 팀은 삭제하지 않는다. Read로 낮추면 fork PR밖에 남지 않는데 fork PR은 repo-rule-keeper가 상태를 기록하지 못해 머지할 수 없다.
- Write 권한자의 리뷰 승인도 룰셋 승인 수에 들어간다. 리뷰어는 작성자가 현재 기수에서 지정한다.

| 팀 | 저장소 | 권한 |
|---|---|---|
| 기수 팀(26&27기: backend·frontend·infra·design 팀별) | 그 팀에 할당된 저장소 전부와 engineering-playbook, 조직 `.github` 저장소 | Maintain. engineering-playbook은 활동 기수면 누구나 고칠 수 있으므로 모든 활동 기수 팀에 준다(디자인 팀 포함, 2026-12-23 PM 결정으로 Triage에서 올렸다) |
| 기수 엔지니어 팀(27&28기부터 하나로 묶음) | Product 저장소 전부와 engineering-playbook | Maintain. 엔지니어는 담당 영역을 고정하지 않는다(README "팀 구성") |
| 기수 PM 팀 | 모든 저장소 | Maintain. 리뷰어 승인이 룰셋 승인 수에 들어가려면 쓰기 권한이 필요하다 |
| 고정 팀 `master`(서비스운영팀장과 같은 기수 서비스운영팀원 1명(총 2명)) | 모든 저장소 | Write. 룰셋 우회(우회 허용 저장소에서 PR 머지 때만)와 `.github/workflows/`·`.github/CODEOWNERS` code owner(조직 `.github` 저장소는 `.github/scripts/`·`workflow-templates/`·`templates/` 포함)를 맡는다 |
| 기수 디자인 팀(`2nd-design`) | frontend, frontend_admin | Write. 디자인 반영(화면·스타일)을 PR로 올리도록 준다. 저장소 관리는 프론트엔드 팀이 맡으므로 Maintain은 주지 않는다(2026-12-23 PM 결정으로 현황 문서화) |
| 이전 기수 팀 | 그때 할당된 저장소와 조직 `.github` 저장소 | Write. 기여는 PR로 한다. 저장소 관리 권한인 Maintain은 주지 않으며 팀은 삭제하지 않는다. `.github`는 모든 기수가 함께 쓰는 저장소라 기수가 바뀌어도 권한을 회수하지 않는다(2026-12-23 PM 결정) |
| 조직 Owner | 모든 저장소 | Admin(시크릿, 룰셋, 배포 환경 설정) |

- 비상 절차: 장애 hotfix를 봇도, 작성자가 아닌 사람(code owner가 필요하면 다른 code owner)도 승인할 수 없을 때만 적용한다(`conventions/repos.md` "룰셋 표준").
  - Owner가 해당 룰셋을 잠시 고쳐 머지하고 바로 되돌린다. 이 변경은 감사 로그에 남는다.
  - PR과 장애·작업 이슈에 사유·변경 내용·되돌린 시각을 기록한다.
- product-infra 예외: 문서(`/docs/`, `*.md`)와 `*.tf`(`bootstrap/`·`versions.tf` 제외), `.terraform.lock.hcl` 등을 뺀 파일과 `/.github/`의 code owner는 `master`가 아닌 현 기수 엔지니어 팀이며 새 팀에 product-infra 쓰기 권한이 있어야 한다.
- `master`는 2명으로 둔다. 워크플로 파일을 고치는 `main` hotfix(예: 모집 기간 배포 설정 수정)는 code owner 승인이 필요하다. 1명이면 그 사람이 작성자일 때 승인할 사람이 없어 머지할 수 없지만 2명이면 작성자가 아닌 구성원이 승인한다.
- 접수 기간 승인자 구성: `master` 구성원 중 한 명이 hotfix 작성자이면 다른 한 명이 code owner 승인을 한다. 다른 한 명이 응답할 수 없을 때만 위 비상 절차를 쓴다.
- 저장소 Admin은 Owner에게만 둔다. 저장소 Admin은 룰셋과 운영 배포 승인 설정을 바꿀 수 있어 팀에 주면 `master`만 우회하는 설계를 무력화한다.
- 기수 교체 때 부여·회수 순서는 `org/handover.md` "GitHub 팀 교체"를 따른다.
- 담당 저장소 할당은 PM이 기수 시작 때 정한다. 다른 저장소 작업이 필요하면 PM에게 팀 권한 추가를 요청한다(아래 "요청과 부여 절차").
- 기본 권한을 Read로 바꿀 때는 팀 권한을 먼저 준 뒤 바꾼다(반대 순서면 그사이 push가 막힌다).
- 기본 권한이 Write이면 새 멤버가 모든 저장소에 바로 쓸 수 있어 최소 권한 원칙과 맞지 않는다. 2FA를 강제하지 않는 대신 쓰기 권한을 팀 단위로 줄이고 운영 배포는 승인을 거치게 해 계정 하나가 털렸을 때의 피해 범위를 줄인다.
- Actions 기본 권한, Dependabot, secret scanning 같은 저장소 보안 설정은 `conventions/repos.md` "룰셋 표준"의 "보안 설정"을 따른다.

### 점검

Owner가 기수 교체 때와 스프린트 점검 때 확인한다. `admin:org` 권한이 필요하다(`gh auth refresh -h github.com -s admin:org`).

```bash
# 조직 기본 권한(read)과 Owner 수
gh api orgs/BOAZ-website --jq .default_repository_permission
gh api 'orgs/BOAZ-website/members?role=admin' --jq length
# 개인 직접 권한(0건이어야 함)
for r in $(gh api orgs/BOAZ-website/repos --paginate --jq '.[].name'); do echo "$r: $(gh api "repos/BOAZ-website/$r/collaborators?affiliation=direct" --jq '[.[].login]|join(",")')"; done
# backend-docs main 커밋 중 PR과 연결되지 않은 것(Actions 봇 커밋 제외)
for c in $(gh api 'repos/BOAZ-website/backend-docs/commits?sha=main&per_page=50' --jq '.[]|select(.author.login!="github-actions[bot]")|.sha'); do n=$(gh api repos/BOAZ-website/backend-docs/commits/$c/pulls --jq '[.[]|select(.merged_at)]|length'); [ "$n" = 0 ] && echo "PR 없음: $c"; done
```

## 요청과 부여 절차

| 순서 | 작업 | 담당 |
|---|---|---|
| 1 | 권한 요청 이슈 또는 팀 메신저로 요청한다. 필요한 권한, 이유, 필요 기간을 적는다 | 요청자 |
| 2 | 최소 권한 기준으로 승인 여부 결정 | PM |
| 3 | 권한 부여 | 해당 권한 보유자 |
| 4 | 팀 Notion의 보유자 목록 갱신 | PM |
| 5 | 부여 확인 | 요청자 |

- 임시 권한은 기한(절대 날짜)을 정하고 기한 후 회수한다.
- 시크릿 값은 개별 전달하며 저장소와 공개 문서에 적지 않는다.
- 로컬 환경 값은 무료 비밀번호 관리자의 팀 공유 보관함으로 전달한다. 1:1 메시지, Notion, 저장소에 값을 적지 않으며 기수 교체 때 보관함 권한을 회수한다(`org/handover.md`).

## 운영 배포 승인 규칙

| 규칙 | 내용 |
|---|---|
| 승인자 | PR 작성자·머지한 사람이 아닌 사람. 26&27기는 `2nd-PMO` 팀, 27&28기부터는 그 기수의 PM 팀 + Product 담당자 1명 |
| 작성자 단독 머지 | 금지. 리뷰 승인 후 작성자가 머지한다. 짧은 문서 PR, 장애 hotfix PR, 하네스 동기화 PR은 봇 승인으로 대신한다(`conventions/code-review.md` "봇 승인 대상 PR") |
| hotfix | 봇 승인 또는 리뷰어 1명 승인. 작성자는 승인 불가. 봇이 승인했으면 사후 리뷰를 진행한다(`conventions/code-review.md` "장애 hotfix PR") |
| 인프라 보호 자원 변경 | plan 검토 후 승인(`products/infra.md`) |

- 머지 주체와 승인 짝은 `process/release.md` "운영 배포 승인"에 있다.

## 기수 교체 시 회수

| 순서 | 작업 | 담당 |
|---|---|---|
| 1 | 후임 보유자 지정, 팀 Notion 보유자 목록 갱신 | PM |
| 2 | 후임에게 권한 부여 | 현재 권한 보유자(퇴임 전) |
| 3 | 후임 계정으로 실제 접근 확인(예: 로그인, 읽기 조회, 테스트 승인 등 권한별 확인 방법) | 후임 |
| 4 | 퇴임자를 제외하고 권한별 유효 보유자가 2명 이상인지 확인 | PM |
| 5 | 퇴임자 권한 회수(저장소, AWS, 조직, 경보 수신 그룹, 시크릿) | 남는 권한 보유자 |
| 6 | 확인 결과(권한별 후임, 접근 확인 일자, 회수 일자)를 인수인계 이슈에 기록 | PM |

- 회수를 먼저 하면 권한을 줄 사람이 없어지거나 후임이 실제로 쓰지 못하는 상태가 생긴다. 조직 소유자·AWS 관리자처럼 권한을 줄 수 있는 권한은 반드시 후임 접근 확인 후 회수한다.
- 전체 절차는 `org/handover.md`에 있다.
- AWS 계정의 발급·변경·회수 세부 절차는 `org/aws-access.md`에 있다.

## 미결

| 질문 | 결정 필요 주체 | 필요 시점 |
|---|---|---|
| 각 권한의 보유자 지정 | PM | 27&28기 시작 전 |
| 임시 권한의 최대 기간 | PM | 권한 규칙 적용 시 |
