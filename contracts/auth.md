> 담당 역할: PM | Product Engineer
> 최종 검토일: 2026-12-27
> 적용 범위: backend, frontend, frontend_admin
> 상태: 확정

# 인증 계약

## 결정 사항

main(운영)은 등록하지 않은 경로를 모두 허용하므로 누락이 곧 무인증 노출로 이어진다. dev(다음 릴리스)는 등록하지 않은 경로를 막지만, 관리자 API에 권한 검사를 빠뜨리면 모든 관리자 역할이 쓸 수 있다.

| 항목 | 규칙 |
|---|---|
| 일반 사용자 | 소셜 로그인으로 access token 발급 |
| 관리자 | 아이디·비밀번호 로그인 |
| 접근 제어 위치 | main은 백엔드 `SecurityConfig`의 경로 매처다. dev는 여기에 컨트롤러의 `@PreAuthorize`(기능별 권한)와 `ScopeGuard`(데이터 범위)를 더한다 |
| 미등록 경로 | main(운영)은 모두 `permitAll`이다. dev(다음 릴리스)는 공개 경로만 화이트리스트로 열고 나머지는 차단한다. 차단한 경로는 로그인하지 않았으면 401, 로그인했으면 403으로 응답한다 |
| 인가 방식 | 역할이 아니라 permission 기반이다. JWT에 permission을 싣지 않고 요청마다 DB에서 조회한다(dev 기준) |

## 일반 사용자

| 단계 | 동작 |
|---|---|
| 1 | 소셜 로그인(Google, Kakao, Naver)으로 진입한다. 경로는 `/oauth2/authorize/*`이다 |
| 2 | access token을 수령한다 |
| 3 | 프론트엔드가 토큰을 localStorage의 `access_token` 키에 저장한다 |
| 4 | 요청마다 `Authorization: Bearer` 헤더로 전송한다 |
| 5 | 401 응답 시 쿠키 기반 재발급 API로 토큰을 재발급한다 |
| 6 | 재발급 중 실패한 요청은 큐에 모았다가 재시도한다 |

- 재발급 API: `POST /api/v1/auth/user/refresh`
- 처리 위치: frontend 저장소에서 토큰 저장은 `src/shared/auth/token-storage.ts`, 재발급과 재시도는 `src/shared/api/client.ts`가 맡는다.
- 이 절의 토큰 저장과 재발급 방식은 frontend에만 적용한다. 관리자 페이지는 아래 "관리자"를 따른다.

## 관리자

| 항목 | 내용 |
|---|---|
| 로그인 | 아이디·비밀번호 |
| 백엔드 역할 | main(운영)은 `SUPER`, `TEAM`이다. dev(다음 릴리스)는 `MASTER`, `SUPER`, `TEAM`, `HOST`이다 |
| 보호 범위 | `/api/v1/admin/**` 전체가 위 백엔드 역할로 보호된다. dev의 기능별 권한은 `DefaultPermissions`의 기본값에 계정별 추가·회수를 반영해 `EffectivePermissions`가 계산한다 |
| 관리자 페이지의 `CONTENT_ADMIN` | 백엔드에 없다. dev의 관리자 페이지가 서비스운영팀 `TEAM` 계정에 붙이는 화면용 역할이다. `MASTER`와 `HOST`는 main에 없고 dev에 있다(`products/admin.md` 참조) |
| 관리자 페이지 연동 상태 | main은 미연동이다. dev는 로그인, 세션 복구, 로그아웃을 연동했고 토큰 만료 후 갱신이 남았다(frontend_admin #340) |
| 관리자 페이지 토큰 | access token은 메모리에만 두고, 새로고침하면 쿠키로 `POST /api/v1/auth/admin/refresh`를 호출해 복구한다(dev 기준) |
| 탭 간 세션 | 브라우저 단위다. 백엔드는 계정당 Refresh Token 하나만 두고 다시 로그인하면 덮어쓴다. 쿠키를 모든 탭이 함께 쓰므로 새로고침한 탭은 마지막으로 로그인한 계정으로 열리며 탭마다 계정을 고정하지 않는다(frontend_admin #349) |

## 새 API 추가 시 주의

| 순서 | 작업 | 확인 |
|---|---|---|
| 1 | 로그인한 사용자용 경로를 `SecurityConfig`에 추가한다 | main은 누락하면 무인증으로 노출된다. dev는 누락하면 401 또는 403으로 막힌다 |
| 2 | 새 공개 API 경로를 dev 공개 경로 화이트리스트에 추가한다 | 누락하면 dev에서 비로그인 요청이 401로 막힌다 |
| 3 | 관리자 API에는 dev 기준으로 `@PreAuthorize`를 붙여 필요한 권한을 지정한다 | 누락하면 `HOST`를 포함한 모든 관리자 역할이 호출할 수 있다 |
| 4 | PR 본문에 `SecurityConfig` 변경 내용을 적는다 | 프론트엔드가 토큰 처리를 확인할 수 있다 |
| 5 | 관리자용 경로는 `/api/v1/admin/...`을 사용한다 | 경로 매처의 역할 보호가 적용되므로 `SecurityConfig`에 따로 추가하지 않는다 |

## 코드 위치

| 대상 | 위치 |
|---|---|
| 접근 제어 | backend 저장소 `SecurityConfig`, dev의 권한 계산은 `global/security/authz/` |
| 사용자 토큰 저장 | frontend 저장소 `src/shared/auth/token-storage.ts` |
| 사용자 토큰 재발급 | frontend 저장소 `src/shared/api/client.ts` |
| 관리자 로그인·세션 복구 | frontend_admin 저장소 `src/entities/auth/api/authApi.ts`(dev) |
| 컨트롤러 테스트의 인증 설정 | backend 저장소 `TestSecurityConfig` |

## 관련 문서

- 응답 형식과 오류 코드: `contracts/api.md`
- 환경 변수 키(JWT, OAuth)는 backend 저장소 `README.md`를 참조한다. 값은 적지 않는다.

## 미결

| 질문 | 결정 필요 주체 | 필요 시점 |
|---|---|---|
| 관리자 페이지의 토큰 만료 후 갱신 방식(frontend_admin #340) | PM | 백엔드 연동 완료 전 |
| `CONTENT_ADMIN` 역할의 백엔드 반영 | PM | 백엔드 연동 완료 전 |
