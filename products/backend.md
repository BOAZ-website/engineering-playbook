> 담당 역할: Product Engineer | PM
> 최종 검토일: 2026-12-27
> 적용 범위: backend 저장소
> 상태: 확정

# 백엔드 서버

저장소 README에 있는 내용은 복사하지 않고 경로로 가리킵니다.

## 메타

| 항목 | 내용 |
|---|---|
| 담당 역할 | Product Engineer(영역 고정 없음), PM(우선순위·승인) |
| 상태 | 운영 중(2026-11-25 기준) |
| 저장소 | https://github.com/BOAZ-website/backend |
| 사용자 | 웹사이트(공개 API 호출), 관리자 페이지(관리자 API 호출. dev에서 일부 연동, main은 미연동), 운영진(Swagger UI) |
| 의존하는 Product | 인프라(서버·DB·배포 구성) |
| 제공하는 API·산출물 | REST API(`/api/v1/...`, 관리자용은 `/api/v1/admin/...`), OpenAPI 스펙 |
| 사용하는 API·산출물 | MySQL, S3, Google·Kakao·Naver 소셜 로그인 |
| 관련 계약 문서 | `contracts/api.md`, `contracts/auth.md`, `contracts/release-order.md` |

## Product 소개

백엔드 서버는 사용자 API와 관리자 API를 한 애플리케이션으로 제공하는 Spring Boot 서버입니다. 웹사이트가 보여 주는 모집·후기·커리큘럼·아카이브·FAQ 데이터와 로그인, 지원서 접수를 처리합니다.

| 도메인 폴더 | 내용 |
|---|---|
| `recruitment` | 모집 정보, 지원서, 지원자 평가(관리자용 `ApplicantEvaluationAdminController` 포함) |
| `auth`, `user`, `admin` | 소셜 로그인과 토큰 재발급, 사용자 정보, 관리자 로그인과 관리자 계정 |
| `attendance`, `member` | 출결 관리, 동아리원 명단. dev에만 있습니다. 관리자 권한(permission 기반)은 `global/security/authz`에 있습니다 |
| `review`, `curriculum`, `archive`, `faq` | 후기, 커리큘럼, 아카이브(프로젝트·블로그·활동·terms), FAQ. 공개용과 관리자용 컨트롤러가 나뉩니다 |

- 웹사이트는 `/api/v1/recruitment`, `/api/v1/reviews`, `/api/v1/curriculums`, `/api/v1/archiving` 등을 호출합니다(`frontend/src/shared/api/end-point.ts`).
- 관리자 API 역할은 main(운영)이 `SUPER`, `TEAM`이고 dev(다음 릴리스)가 `MASTER`, `SUPER`, `TEAM`, `HOST`입니다. 관리자 페이지 연동 상태는 `contracts/auth.md` "관리자"를 봅니다.
- 권한 모델의 정본은 내용에 따라 나뉩니다.
  - 현재 동작과 기본 권한: 코드(`Permission.java`, `DefaultPermissions.java`)와 Swagger
  - 설계 근거와 결정 이력: Notion 엔지니어링 문서
  - 기능 명세와 합의: backend-docs
- `Permission.java` 변경은 `docs-sync-reminder`가 감지합니다.
- 권한 규칙과 운영정책은 공개 backend 저장소가 아니라 backend-docs에 둡니다.
- 응답은 `ApiResponse<T>`, JSON 필드는 snake_case입니다. DTO가 바뀌면 웹사이트 타입을 다시 생성해야 합니다(`contracts/api.md`).
- 모집 시즌에는 로드밸런서 + 서버 2대 + 데이터베이스 Multi-AZ 구성으로 전환됩니다(`products/infra.md`).

| 자료 | 위치 |
|---|---|
| 기술 스택, 실행 방법, 환경 변수 표, 패키지 구조, 배포 구성 | backend 저장소 `README.md` |
| DB 마이그레이션 규칙, 배포 순서, 실패 복구 | backend 저장소 `src/main/resources/db/README.md` |
| 작업 규칙 | backend 저장소 `AGENTS.md` |
| 기능·API 명세, 테스트 명세, ERD | 비공개 저장소 backend-docs(작업 규칙은 아래 "비공개 저장소 참조(backend-docs)" 절) |
| 인프라 구성 | `product-infra` 저장소, 저장소 README의 아키텍처 절 |

## 처음 하는 작업 순서

| 순서 | 작업 | 확인 |
|---|---|---|
| 1 | JDK 21, Docker 준비 | `docker --version` 실행 |
| 2 | 저장소 복제 후 `git config core.hooksPath .githooks` 실행 | 커밋 메시지 검사 활성화 |
| 3 | 로컬 MySQL 실행(`docker compose up -d mysql`) | 컨테이너 기동 |
| 4 | 루트에 `.env` 생성(필수 키는 README 환경 변수 표 참조) | 값은 비밀번호 관리자 팀 보관함에서 받습니다. 저장소 커밋 금지 |
| 5 | `./gradlew bootRun` 실행 | 헬스체크 응답 `UP`, Swagger UI 접속 |
| 6 | `./gradlew test` 실행 | Docker 실행 상태에서 전체 통과 |
| 7 | 이슈 1건 선택 후 `dev`에서 브랜치 생성, 첫 PR 생성 | `conventions/git.md` |

- 필수 키가 없으면 앱이 기동하지 않습니다.
- `local` 프로필은 기동 시 테이블 생성과 시드 데이터 입력을 수행하며 마이그레이션 파일은 적용하지 않습니다.
- 시드 계정 정보는 저장소의 시드 파일에서 확인합니다. 이 문서에는 적지 않습니다.
- 첫 도메인 작업 시 Service 단위 테스트를 최소 1건 함께 작성합니다.

## 테스트 4계층

도메인마다 해당하는 계층만 둡니다(예: 일부 도메인은 Repository 계층이 없습니다).

| 계층 | 도구 | 대상 | Docker |
|---|---|---|---|
| Service | JUnit 5, Mockito, AssertJ | 비즈니스 규칙, 분기, 예외 | 불필요 |
| Controller | `@WebMvcTest`, `TestSecurityConfig`, 서비스는 `@MockitoBean` | HTTP 계약, 검증, 인증·인가 | 불필요 |
| Repository | `@DataJpaTest`, `TestcontainersBase` 상속 | JPA 쿼리, 제약, 연관관계 | 필요 |
| Integration | `@SpringBootTest`, `TestcontainersBase` 상속 | Service와 Repository 연결, 도메인 시나리오 | 필요 |

- 모든 테스트는 `@ActiveProfiles("test")`를 사용합니다. 외부 연동용 더미 설정은 `src/test/resources/application-test.yml`에 있습니다.
- 테스트 DB는 MySQL 8.4 Testcontainers입니다. 마이그레이션 파일을 V1부터 실행한 뒤 엔티티와 대조합니다.
- 위 4계층과 별도로 JWT, 인증 필터, OAuth2, Flyway 업그레이드 경로, 요청 로그 필터 등 전역 테스트가 있습니다.
- 단일 클래스 실행 명령은 `./gradlew test --tests '<클래스 전체 이름>'`입니다.

## 도메인 추가 체크리스트

| 순서 | 항목 | 완료 조건 |
|---|---|---|
| 1 | 요구사항과 API 목록 확인 | backend-docs에 기능 명세서가 있고 협의 상태가 `확정`이어야 합니다. 없으면 명세서부터 작성합니다 |
| 2 | `domain/<이름>/{controller,service,entity,dto/{request,response}}` 생성(영속성이 있는 도메인은 `repository`도 생성) | 필요한 계층 패키지 존재 |
| 3 | 공개용과 관리자용 컨트롤러 분리 | 관리자용은 `/api/v1/admin/...` 경로 |
| 4 | 응답을 `ApiResponse<T>`로 감싸기 | 성공·실패 형식 일치 |
| 5 | 오류는 `ErrorCode` enum과 `CustomException` 사용 | `ErrorCode`에 코드 추가 |
| 6 | 사용자 경로와 공개 경로를 `SecurityConfig`에 등록하고, 관리자 API에는 `@PreAuthorize`로 권한 지정(dev 기준) | main은 미등록 경로를 모두 허용하므로 무인증으로 노출됩니다. dev의 미등록 경로는 비로그인 401, 로그인 403으로 막힙니다. 관리자 API에 `@PreAuthorize`가 없으면 모든 관리자 역할이 호출할 수 있습니다(`contracts/auth.md`) |
| 7 | Swagger 어노테이션 | 모든 컨트롤러에 `@Tag`(관리자용은 `[Admin]` 접두사), 인증 필요 시 `@SecurityRequirement(name = "bearerAuth")` |
| 8 | 엔티티 변경 시 마이그레이션 파일 추가 | `./gradlew test` 통과 |
| 9 | 테스트 계층 작성 | 해당 도메인에 있는 계층마다 테스트 파일 존재. `@DisplayName`에 기능 ID·TC ID 표기 |
| 10 | PR 템플릿 확인 항목 체크 | 마이그레이션 항목 포함 |
| 11 | 구현 PR 머지 후 backend-docs 명세서·ERD 갱신 | 같은 주 안에 backend-docs 반영 PR 생성 |

- DTO는 `XXXRequest`, `XXXResponse`로 짓고 서비스 메서드는 동사 + 명사로, enum 상수는 대문자 스네이크로 작성합니다.
- 의존 방향은 Controller → Service → Repository → Entity입니다. 하위 계층이 상위 계층을 참조하지 않습니다.
- JSON 필드는 snake_case를 씁니다.

## API 변경이 프론트엔드에 주는 영향

| 변경 | 영향 | 조치 |
|---|---|---|
| 응답·요청 DTO 변경 | `frontend`의 `src/shared/api/schema.d.ts`가 구버전이 됩니다 | 프론트엔드에서 `pnpm generate:types`를 재실행하고 PR 본문에 알립니다 |
| 필드 삭제·이름 변경 | 프론트엔드 화면 오류 | 배포 순서는 `contracts/release-order.md`를 따릅니다 |
| 오류 코드 변경 | 프론트엔드 오류 처리 변경 | `ErrorCode` 변경 내용을 PR에 적습니다 |
| 인증이 필요한 경로 추가 | 프론트엔드 토큰 처리 확인 | `SecurityConfig` 변경 내용을 PR에 적습니다 |

- 변경 종류별 영향과 조치의 정본은 `contracts/api.md` "변경 종류별 영향"입니다. 이 표와 다르면 그쪽을 따릅니다.
- 운영 OpenAPI 스펙에는 Basic 인증이 있어 타입 재생성에 인증 값이 필요합니다. 값은 비밀번호 관리자 팀 보관함에 둡니다.
- `frontend_admin`은 dev에서 로그인과 사전 알림 등 일부를 백엔드와 연동했습니다. 관리자 API를 바꾸면 이 화면에 미치는 영향도 확인합니다.

## 로그 규약

- 요청 로그는 JSON 한 줄로 남깁니다. 필드는 요청 ID, 메서드, 경로 템플릿, 상태 코드, 처리 시간, 사용자 식별자, 클라이언트 IP입니다.
- 예외 로그는 `CustomException`과 입력 오류를 WARN, 처리하지 못한 예외를 ERROR로 남깁니다. 5xx인 `CustomException`도 WARN이므로 ERROR 로그만으로 5xx를 세지 않습니다.
- 요청 본문, 쿼리, 헤더, 토큰, 사용자 입력값은 기록하지 않습니다. 예외 로그에는 입력값 대신 필드 이름만 남깁니다.
- 정본은 코드의 요청 로그 필터와 팀 Notion 모니터링 개선안이며 보관 기간은 product-infra 소관입니다.

## DB 스키마 변경 요약

- 엔티티 변경 PR에는 Flyway 마이그레이션 파일을 포함합니다.
- 공유 DB에 실행된 파일은 수정하지 않고 새 파일로 추가합니다.
- 새 파일 버전은 `dev`의 모든 파일보다 높게 설정합니다.
- 롤백에 대비해 직전 버전 앱과 호환되는지 확인합니다.
- 데이터 백필은 마이그레이션에 넣지 않고 배포 PR 본문에 기록합니다.
- 전체 규칙은 backend 저장소 `src/main/resources/db/README.md`, 요약은 `process/release.md`에 있습니다.

## 배포와 되돌리기 요약

| 항목 | 내용 |
|---|---|
| 배포 경로 | `main` 반영 → GitHub Actions 빌드 → S3 업로드 → CodeDeploy → EC2 systemd 서비스. 배포 그룹 기본값은 AllAtOnce이지만 `cd.yml`이 매번 OneAtATime(한 대씩)을 지정합니다(`process/release.md`) |
| 환경 변수 | 운영 값은 서비스를 시작할 때마다(재시작 포함) SSM Parameter Store에서 읽습니다. 값·타입을 바꾸면 재시작해야 반영됩니다. AWS 자격 증명은 EC2 IAM 역할을 씁니다 |
| 마이그레이션 | 앱 기동 시 Flyway를 실행합니다. 2026-12-01 기준 Flyway는 `dev`에만 있고 main(운영)에는 아직 없습니다 |
| 실패 | 헬스체크 실패 시 CodeDeploy가 직전 버전 앱을 다시 배포합니다 |
| 후속 조치 | 마이그레이션 실패라면 다음 배포 전 실패 기록을 반드시 복구해야 합니다 |
| 복구 불가 시 | 자동 백업 기준 시점으로 복원합니다. 새 DB 인스턴스를 만드는 작업이며 인프라 작업 권한 보유자가 수행합니다 |

- 복원 시각 이후의 데이터는 사라지므로 복원 전에 쓰기 발생 여부를 확인합니다.
- 복구 절차 전문은 backend 저장소 `db/README.md`의 "마이그레이션이 실패했을 때"에 있습니다.
- 장애 시 복구 담당은 `process/incident.md` "역할"의 대응 담당 규칙대로 PM이 지정합니다.

## 비공개 저장소 참조(backend-docs)

backend-docs는 기능 명세서(API 스펙 포함), 테스트 명세서, ERD를 두는 비공개 저장소입니다. 조직 멤버만 볼 수 있고 접근 권한은 PM에게 요청합니다.

| 자료 | 위치(backend-docs) |
|---|---|
| 명세서 작성·합의 절차, 협의 상태(`agreement`) 값 | `README.md`의 "운영 흐름", "프론트엔드와 API 합의" |
| 작성 규칙, PR 올리기 전 확인 목록 | `AGENTS.md` |
| 기능 ID, 테스트 명세서 ID, TC ID 규칙 | `conventions/ids.md` |

backend 작업자가 지켜야 할 규칙입니다.

- 새 기능은 backend-docs 명세서의 협의 상태가 `확정`된 뒤 구현합니다.
- 명세서와 ERD의 기준은 backend 저장소 `dev` 브랜치의 코드입니다. Notion 문서와 다르면 코드를 따릅니다.
- 구현이 끝난 API의 현재 계약은 Swagger가 기준입니다. 명세서는 설계 근거와 프론트엔드 합의 기록입니다.
- 엔티티·API·에러 코드·권한을 바꾸는 backend PR이 `dev`에 머지되면 그 PR 작성자가 같은 주 안에 backend-docs 반영 PR을 올립니다.
- `확정`된 API의 요청·응답·에러가 바뀌면 협의 상태를 `협의 중`으로 되돌리고 프론트엔드에 알립니다. 미리 합의한 변경의 예외는 backend-docs `README.md`를 참고합니다.
- 테스트 `@DisplayName`에는 기능 ID와 TC ID(`TC-001` 형식)를 붙입니다. 규칙은 backend-docs `conventions/ids.md`에 있습니다.
- 신규·변경 테스트 명세는 backend-docs에 둡니다.
  - Notion 테스트 코드 명세서 표는 옛 ID 체계의 참고용 이전 기록입니다.
  - 이관 기한은 없고 변경할 때마다 옮깁니다.
- backend-docs는 배포하는 코드가 없어 `dev` 없이 `main`만 씁니다. 자동 생성 파일(`specs/INDEX.md`, `specs/index.csv`, `erd/schema.dbml`)은 직접 고치지 않습니다.

## 미결

| 질문 | 결정 필요 주체 | 필요 시점 |
|---|---|---|
| backend README의 협업 안내를 `conventions/repos.md` 견본으로 갱신 | Product Engineer | 저장소별 전환 시 |
| 첫 prod 배포 뒤 Flyway baseline 설정 두 줄 삭제 PR | Product Engineer | 첫 prod 배포 뒤 |
