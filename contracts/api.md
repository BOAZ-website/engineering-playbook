> 담당 역할: PM | Product Engineer
> 최종 검토일: 2026-12-27
> 적용 범위: backend, frontend, frontend_admin
> 상태: 확정

# API 계약

## 결정 사항

화면과 서버가 같은 형식을 가정해야 파싱 오류가 줄어든다.

| 항목 | 규칙 |
|---|---|
| 응답 형식 | 모든 응답을 공통 응답 래퍼로 감싼다 |
| JSON 필드명 | snake_case |
| 오류 코드 | 서비스 오류는 백엔드의 `ErrorCode` enum 한 곳에서 관리한다. 404·405·415처럼 Spring이 만드는 오류는 HTTP 상태 이름을 코드로 쓴다 |
| 프론트엔드 응답 타입 | frontend는 직접 작성하지 않고 백엔드 OpenAPI 스펙에서 생성한다. frontend_admin은 백엔드와 연동하는 화면부터 생성으로 바꾼다(아래 "관리자 페이지") |

## 응답 형식

| 필드 | 설명 | 성공 | 실패 |
|---|---|---|---|
| `status` | 처리 결과 | 포함 | 포함 |
| `data` | 응답 본문 | 포함 | 대부분 null(아래 예외) |
| `error_code` | 오류 코드 | 없음 | 포함 |
| `message` | 오류 메시지 | 없음 | 포함 |

- 실패 응답의 `data`는 대부분 null이지만 다음은 다르다. 프론트엔드는 `data` 유무로 성공을 판별하지 않는다.
  - 인증 필터와 접근 거부 처리기가 바로 보내는 401·403 응답에는 `data` 필드가 없다.
  - dev는 일부 오류의 `data`에 상세 값을 담는다(예: `ACTIVE_SEASON_EXISTS`).
- 백엔드 타입 이름은 `ApiResponse<T>`다.
- 오류는 `CustomException(ErrorCode)`를 던지면 전역 예외 처리기가 같은 형식으로 변환한다.
- frontend는 호출 헬퍼가 `data`를 꺼내므로 호출부가 `data` 안쪽 타입만 다룬다. frontend_admin은 `responseData()`로 꺼낸다.
- 백엔드 코드의 필드 이름은 `errorCode`이며 Jackson `SNAKE_CASE` 설정 때문에 JSON에서는 `error_code`가 된다.

## 코드 위치

| 대상 | 위치 |
|---|---|
| 오류 코드 | backend 저장소 `global/exception/ErrorCode` |
| 예외 변환 | backend 저장소 `GlobalExceptionHandler` |
| 생성 타입 | frontend 저장소 `src/shared/api/schema.d.ts` |
| 타입 별칭 | frontend 저장소 `src/shared/api/types.ts` |
| 호출 헬퍼 | frontend 저장소 `src/shared/api/client.ts` |
| 엔드포인트 상수 | frontend 저장소 `src/shared/api/end-point.ts` |

## 수정 금지 파일

| 파일 | 규칙 |
|---|---|
| `schema.d.ts` | 직접 수정하지 않는다. 재생성으로만 갱신한다 |

## 명세 합의 단계와 변경 단계

- 명세 합의 단계: 새 API의 명세를 backend-docs에서 협의해 `확정`한다. 구현 전에 끝낸다.
- 변경 단계: 구현 뒤 DTO를 바꾸는 단계다. 아래 "DTO 변경 시 절차"를 따른다.
- 두 API가 겹치면 선행 명세와 일치하는지 먼저 확인한다.

## DTO 변경 시 절차

| 순서 | 작업 | 담당 |
|---|---|---|
| 1 | 백엔드 PR 본문에 "프론트엔드 타입 재생성 필요"를 적는다. backend PR 템플릿에 체크 항목을 둔다(시즌 뒤 backend 저장소에서 추가) | 백엔드 PR 작성자 |
| 2 | 팀 Notion의 해당 Ticket에 알린다 | 백엔드 PR 작성자 |
| 3 | 백엔드 `dev`에 머지한다 | 리뷰어 승인 후 PR 작성자 |
| 4 | frontend에서 `pnpm generate:types`를 실행한다 | Product Engineer |
| 5 | 타입 오류를 수정한 뒤 프론트엔드 PR을 생성한다 | Product Engineer |
| 6 | backend-docs 명세서를 갱신한다. `확정`된 API의 요청·응답·에러가 바뀌었으면 협의 상태를 `협의 중`으로 되돌린다(예외는 `products/backend.md`) | 백엔드 PR 작성자(같은 주 안에) |

- 구현이 끝난 API의 현재 계약은 Swagger(OpenAPI 스펙)가 기준이다. 설계 근거와 프론트엔드 합의 기록은 backend-docs 명세서에 있다(`products/backend.md`).
- 생성에는 OpenAPI 스펙 접근 인증 값(`SWAGGER_BASIC_AUTH`)이 필요하다. 값은 개별 보관하고 저장소에 적지 않는다.
- 알림 방식
  - backend-docs 반영 알림(자동): `docs-sync-reminder`가 PR에 안내 댓글을 남기는 소프트 알림이다.
  - 타입 재생성 알림(수동): PR 작성자가 PR 본문에 "프론트엔드 타입 재생성 필요"를 적고 티켓에도 알린다.
  - 놓치는 일이 반복되면 CI의 OpenAPI 차이 검출 도입을 검토한다.
- 호환되지 않는 변경에는 `contracts/release-order.md`의 3단계 절차를 적용한다.

## 변경 종류별 영향

| 변경 | 영향 | 조치 |
|---|---|---|
| 요청·응답 DTO 변경 | 생성 타입이 구버전이 된다 | 타입 재생성 |
| 필드 삭제·이름 변경 | 화면 오류 | `contracts/release-order.md` |
| 오류 코드 변경 | 프론트엔드 오류 처리 변경 | PR에 `ErrorCode` 변경 내용 기재 |
| 인증 필요 경로 추가 | 프론트엔드 토큰 처리 확인 | `contracts/auth.md` |

## 관리자 페이지

- main은 백엔드와 연동되지 않았다. dev는 `VITE_API_BASE_URL`이 있으면 실제 서버로, 없으면 임시 API로 요청한다. 남은 연동 작업은 frontend_admin #340·#341에서 한다.
- 임시 API의 경로는 대부분 실제 API와 같지만 로그인·로그아웃은 다르다(임시 `/api/v1/auth/login`, 실제 `/api/v1/auth/admin/login`).
- 응답 타입은 백엔드를 기준으로 하며, 연동하는 화면부터 OpenAPI 스펙에서 생성한다(결정 0047). 첫 적용은 frontend_admin #424에서 한다.
  - 스펙은 백엔드 `dev`를 로컬에서 실행해 받고 기준 커밋을 남긴다. 배포하기 전에 해당 API가 운영에 나갔는지 확인한다.
  - 아직 연동하지 않은 화면은 직접 작성한 타입을 쓰고, 연동할 때 백엔드와 다른 값을 백엔드에 맞춘다.

## 미결

| 질문 | 결정 필요 주체 | 필요 시점 |
|---|---|---|
| 타입 재생성 알림 자동화 | PM | `.github` 공용 검사 설계 시 |
