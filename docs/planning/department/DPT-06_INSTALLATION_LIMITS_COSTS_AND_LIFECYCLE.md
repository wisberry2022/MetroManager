# DPT-06 — 부서·팀 설치 한도, 비용 및 생애주기

v1.0 · AGT-PLN-0027 · PLN-073 · 2026-12-12 KST

OWNER_POLICY_APPROVED / PLANNING_INTEGRATION_REVIEW_APPROVED / IMPLEMENTATION_NOT_AUTHORIZED

별도 활성화가 승인될 POST-MVP 부서 관리의 기획 기준선이다. OWNER가 A~F 82건을 모두 B안으로 채택하고 G-R01~R10과 공식 게시를 승인했다. G의 신규 정책은 0건이고 누적 승인 정책은 461건이다. [제품 기대 검증 72건](DPT-06_EXPECTED_VALIDATION.md)은 모두 NOT_RUN이다. [결정 색인](DPT-06_DECISION_INDEX.md) · [통합 검토](DPT-06-G_INTEGRATION_REVIEW.md) · [공식 티켓](../tasks/PLN-073_DPT06_INSTALLATION_LIMITS_COSTS_AND_LIFECYCLE.md).

| 모듈 | 승인 정본 | 정책 수 | 전역 결정 범위 |
| --- | --- | --- | --- |
| A | [설치 한도의 기본 체계](DPT-06-A_INSTALLATION_LIMIT_FRAMEWORK.md) | 8 | DPT-DEC-0380~0387 |
| B | [설치 한도 산정 및 초과 처리](DPT-06-B_LIMIT_CALCULATION_AND_OVERFLOW.md) | 12 | DPT-DEC-0388~0399 |
| C | [설치·유지·개편·종료 비용](DPT-06-C_ORGANIZATION_COSTS.md) | 14 | DPT-DEC-0400~0413 |
| D | [최초 고용과 실제 조직 설치](DPT-06-D_INITIAL_EMPLOYMENT_AND_INSTALLATION.md) | 16 | DPT-DEC-0414~0429 |
| E | [조직 통합·분리·개편](DPT-06-E_REORGANIZATION.md) | 16 | DPT-DEC-0430~0445 |
| F | [조직 폐지·자동 폐쇄·책임 이전](DPT-06-F_CLOSURE_AND_RESPONSIBILITY_TRANSFER.md) | 16 | DPT-DEC-0446~0461 |

## 통합 판정

1. 실제 조직만 정해진 설치 한도를 점유한다. 조직의 수·정원·업무 구성·수행과 효과·권한을 각각 검증한다. 재직 인원과 유효한 실제 소속, 겸임·외부 지원을 구분한다.
2. 계획형 설치·개편은 같은 효력의 유효 최종 상태를 기준으로 독립 조건을 검증한다. 상호 의존하는 조직·자리·고용·소속·비용을 부분 확정하지 않는다. 독립적으로 확정된 퇴사나 자격 만료는 별도 처리한다.
3. 같은 효력 최종 0명이면 기존 DPT의 자동 폐쇄를 적용한다. 한도 초과 자체로 유효 조직을 폐쇄하거나 효과·비용을 가중하지 않는다. 실제 폐쇄로 해당 슬롯과 종속 권한은 해제하되 책임·업무·발생 원가·의무·이력은 보존한다.
4. 실제 신설·유지·실질 개편·정리를 구분해서 비용을 산정한다. 조직 폐쇄로 누적 비용을 회피하거나 재설치로 과거 ID·DP·권한을 자동 복원할 수 없다. 같은 업무·비용의 중복 반영을 금지한다.

## 적용하지 않는 범위

기존 MVP/C01, 직원 관리 원본, 회사 상태값, REG/RIF, 제품 코드·데이터·UI·세이브·출시 및 시나리오 활성화는 변경하지 않는다. 개별 업무 카탈로그·실제 비용 계수·경합·저장·제품 검증은 [후속 미결](OPEN_QUESTIONS.md#dpt-06-followups)로 추적한다. DPT-07~10을 이 승인으로 자동 착수하지 않는다.

Agent-ID: AGT-PLN-0027
Task-ID: PLN-073
