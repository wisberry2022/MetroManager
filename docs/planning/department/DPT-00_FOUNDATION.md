# DPT-00 — 부서 관리 기반 통합 명세

v1.0 · AGT-PLN-0015 · PLN-062 · 2026-12-06 KST

OWNER_POLICY_APPROVED / PLANNING_INTEGRATION_REVIEW_COMPLETE / IMPLEMENTATION_NOT_AUTHORIZED

- 게시 기준 main `038823a6fee2ef0e8d8cb7be25782c655f3275fe`. Agent-ID 등록은 [INF-027](../../infra/tasks/INF-027_PLANNING_AGENT_REGISTRATION.md)을 따른다.
- OWNER가 DPT-00 A~E의 문항별 B안을 모두 채택했다. F 통합 검토는 신규 정책 결정이 아니다. 승인된 정책의 공개용 요약을 기록하고 대화 원문은 게시하지 않는다.
- 적용 범위는 활성화가 별도로 승인될 POST-MVP 환경이다. 기존 MVP/C01, EMP의 개인 계산식, 회사 상태값 기준선 또는 현재 제품을 자동 변경하지 않는다.

| 세부 정본 | 승인 정책 | 기대 검증 |
| --- | --- | --- |
| [DPT-00-A · 부서 정의 및 적용 범위](DPT-00-A_DEFINITION_AND_SCOPE.md) | 5 | 6 |
| [DPT-00-B · 생명주기 및 필수 부서](DPT-00-B_LIFECYCLE.md) | 8 | 10 |
| [DPT-00-C · 직원 관리 시스템 연계](DPT-00-C_EMPLOYEE_INTEGRATION.md) | 9 | 9 |
| [DPT-00-D · 생산성 및 상태값](DPT-00-D_PRODUCTIVITY_AND_EFFECTS.md) | 10 | 9 |
| [DPT-00-E · 정보 공개 및 기획 확장](DPT-00-E_INFORMATION_AND_EXTENSION.md) | 9 | 6 |
| [DPT-00-F · 통합 검토](DPT-00-F_INTEGRATION_REVIEW.md) | 0 | 위 사례 통합 |
| 합계 | 41 | 40 |

## 통합 기준선

1. **존속과 업무 수행은 별개다.** DPT 활성화 환경의 실제 부서에는 유효한 직접 고용 주 소속 직원이 최소 한 명 필요하다. 같은 효력 시각의 유효 변동을 처리한 뒤 0명이면 자동 폐쇄한다. 필수 기능 공백은 부서 존속과 별개로 관리한다.
2. **성과는 실제 업무를 따른다.** 유효한 직무·배정·자격·권한·시간을 확인한다. 부서의 실제 기여와 개인 생산성을 구분하고 동일 업무 결과·시간·성과를 중복 계상하지 않는다.
3. **효과는 검증 가능한 경로를 따른다.** 부서 생산성 −10~+10과 회사 상태값 0~10은 별개다. 실제 업무 결과에 근거하여 승인된 말단 지표를 평가하고 부모는 직접 자식 평균으로 재산출한다. 타 부서 효과는 동일 시점 재귀 없이 다음 유효 평가에 적용한다.
4. **운영 사실과 평가를 나눠 공개한다.** 부서 생산성은 유효 평가에 따른 단계로만 안내한다. 기존 정의 부서의 내부 구성은 숨기며, 사용자 지정 부서에서 플레이어가 설정하는 범위만 예외로 한다.

## 정본과 승인 경계

[결정 색인](DPT-00_DECISION_INDEX.md) · [후속 의존성 및 기존 기준선](DEPENDENCIES.md) · [미결 20건](OPEN_QUESTIONS.md) · [공식 티켓](../tasks/PLN-062_DEPARTMENT_FOUNDATION.md) · [결과](../tasks/PLN-062_RESULT.md). 40개 기대 사례는 제품 검증 결과가 아니다. 본 게시 범위는 정책 문서이며 제품 적용·배포·릴리스 또는 DPT-01 정책 승인을 포함하지 않는다.

Agent-ID: AGT-PLN-0015
Task-ID: PLN-062
