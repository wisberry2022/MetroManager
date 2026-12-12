# INF-037 — 기획 두 역할의 등록부 전환 검증

v1.0 · AGT-INF-0002 · [전환 결정과 인계 근거](INF-037_PLANNING_SUCCESSIONS.md) · 작성 시각 `2026-12-12T19:33:47+09:00`

| 담당 | 종료 행 (버전 1 → 2) | 시작 행 (버전 1) | 두 행의 공통 효력 |
| --- | --- | --- | --- |
| 지역·지역 정보 | AGT-PLN-0026 RETIRED | AGT-PLN-0029 ACTIVE · 11세대 | 2026-12-12T19:31:50+09:00 |
| 부서 관리 | AGT-PLN-0027 RETIRED | AGT-PLN-0030 ACTIVE · 8세대 | 2026-12-12T19:31:50+09:00 |

## 변경과 검증

기준 main은 `83680795fcbe5aef0eec1c62fbbe2cdf9b8d1e58`, 등록부 blob은 `18a22a44556ccb56e50bac4897a66e83a472cfd7`다. 전임 두 명의 최초 활성화 값 `2026-12-10T21:31:28+09:00`과 과거 계보를 유지한다. [등록부](../agents/registry.json), 티켓과 이 결과 문서만 변경한다.

| 검사 | 작성 시 결과 |
| --- | --- |
| `python tools/policy.py doctor` | PASS. 전용 작업 공간에서 로컬 훅과 도구 확인 |
| `agent_registry.validate`와 전환 대조 | PASS. 42 → 44행(ACTIVE 11, RETIRED 33, PENDING 0). 두 계보의 세대·선행자, 효력 일치와 소관별 ACTIVE 1명, 전임 각 6필드 변경·버전 증가, 나머지 40행과 root 보존 확인 |
| `agent_registry.compare` | `REGISTRY_TRANSITION_REVIEW_REQUIRED`. 기존 행의 수동 전환에서 비교가 멈춰 두 쌍의 근거와 변경 필드를 별도로 대조했다. 신규 ACTIVE 자동 검증 통과로 해석하지 않는다 |
| `department_policy` · `git diff --cached --check` · 문서 링크 | PASS. INF 경로 3개와 브랜치·티켓·제목, UTF-8/LF, 상대 링크 10개, 등록 근거 앵커 확인 |
| `python tools/policy.py check` | PASS. 작업 파일 1,370개와 GDScript 83개 검사 |

원격 main 보호와 필수 검사 2개의 적용 대상(everyone)을 확인했다. 보호 설정 세부 항목은 조회 권한이 제한돼 NOT_VERIFIED다.

두 전환은 제출 시점에 `REGISTRY_RECORD_PENDING`이다. GitHub API 제출의 단일 부모·변경 경로·tree·제출 head, 필수 policy 및 department-policy, 병합 SHA와 main 재조회 시각은 PR에 기록한다. 네 행의 일치가 확인된 뒤 각 전환을 `REGISTRY_RECORDED`로 보고한다. 로컬 커밋 훅과 preflight는 API 제출로 NOT_RUN이다.

agent-provenance-report는 REPORT_ONLY이며 identity_authenticated=false / approval_authenticated=false / enforcement_enabled=false를 유지한다. 실제 업무 개시 시각은 두 건 모두 NOT_RECORDED다. 후임의 자료 확인과 지정 효력은 [티켓](INF-037_PLANNING_SUCCESSIONS.md)에 구분했다.

게임 명세와 일반 정책 변경은 필요하지 않다. 게임 자동 시험·Godot 로드·플레이·GUI·빌드·DEV-017 운영시험은 NOT_RUN이다.

Agent-ID: AGT-INF-0002
Task-ID: INF-037
