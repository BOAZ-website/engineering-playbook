> 담당 역할: PM | Product Engineer
> 최종 검토일: 2026-12-26
> 적용 범위: backend, frontend, frontend_admin
> 상태: 확정

# API 계약

## 결정 사항

화면과 서버가 같은 형식을 가정해야 파싱 오류가 줄어든다.

| 항목 | 규칙 |
|---|---|
| 응답 형식 | 모든 응답을 공통 응답 래퍼로 감싼다 |
| JSON 필드명 | snake_case |
| 오류 코드 | 백엔드의 `ErrorCode` enum 한 곳에서 관리한다 |
| 프론트엔드 응답 타입 | 직접 작성하지 않는다. 백엔드 OpenAPI 스펙에서 생성한다 |

## 응답 형식

| 필드 | 설명 | 성공 | 실패 |
|---|---|---|---|
| `status` | 처리 결과 | 포함 | 포함 |
| `data` | 응답 본문 | 포함 | 포함(null) |
| `errorCode` | 오류 코드 | 없음 | 포함 |
| `message` | 오류 메시지 | 없음 | 포함 |

- 실패 시에도 `data` 필드는 null로 포함된다. 프론트엔드가 `data` 존재 여부로 성공을 판별하지 않는지 확인한다.
- 백엔드 타입 이름은 `ApiResponse<T>`다.
- 오류는 `CustomException(ErrorCode)`를 던지면 전역 예외 처리기가 같은 형식으로 변환한다.
- 프론트엔드 호출 헬퍼가 `data`를 꺼내므로 호출부는 `data` 안쪽 타입만 다룬다.
- `errorCode`의 실제 JSON 필드명 표기(2026-11-25 기준)
  - backend `application-local/dev/prod.yml`에 Jackson `property-naming-strategy: SNAKE_CASE`가 설정되어 `error_code`로 직렬화된다.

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

- frontend_admin은 2026-10-31 기준 백엔드와 미연동 상태다. 임시 API가 같은 `/api/v1/...` 경로로 응답한다.
- 연동 시 같은 절차를 적용한다. [확인 필요: 관리자 페이지 타입 생성 방식]

## 미결

| 질문 | 결정 필요 주체 | 필요 시점 |
|---|---|---|
| 타입 재생성 알림 자동화 | PM | `.github` 공용 검사 설계 시 |
| 관리자 페이지 타입 생성 방식 | PM | 백엔드 연동 착수 전 |
