# DPT-03 부서 생산성·실제 업무량·필요 인력 추정

v1.0 · AGT-PLN-0020 · PLN-068 · 2026-12-08 KST

OWNER_POLICY_APPROVED / PLANNING_INTEGRATION_REVIEW_COMPLETE / IMPLEMENTATION_NOT_AUTHORIZED

별도 활성화된 POST-MVP 부서 관리의 승인 명세다. DPT-00~02 153건 위에 A~F 69건을 추가해 누적 222건이다. G 신규 결정 0건, 제품 기대 검증 14건 전부 NOT_RUN이다. 기존 MVP/C01·세이브, EMP 원본, 회사 상태값을 자동 변경하지 않는다. 정책 채택, 공식 게시, 구현·시나리오 활성화는 별개다.

| 모듈 | 정본 | OWNER 결정 |
| --- | --- | ---: |
| A | [부서 생산성의 기본 체계](DPT-03-A_FOUNDATION.md) | 7건 B안 |
| B | [개인 생산성과 부서 생산성](DPT-03-B_PRODUCTIVITY_MODEL.md) | 10건 B안 |
| C | [실제 업무량과 업무 수요](DPT-03-C_WORKLOAD_AND_DEMAND.md) | 12건 B안 |
| D | [외부 인력 및 부서 간 협업 기여](DPT-03-D_COLLABORATION_AND_EXTERNAL_STAFF.md) | 12건 B안 |
| E | [필요 인력 및 적정 인력 추정](DPT-03-E_STAFFING_ESTIMATION.md) | 14건 B안 |
| F | [집계 기간 및 정밀도](DPT-03-F_AGGREGATION_AND_PRECISION.md) | 14건 B안 |
| G | [통합 정합성 검토](DPT-03-G_INTEGRATION_REVIEW.md) | 신규 0건 |

## 공통 판정 흐름

1. 업무 원천의 승인 조건과 효력 시각을 확인하고 공통 업무 ID를 부여한다. 확정·예정·예측 수요를 분리한다.
2. 실제 수행·배정·검토 시 당시의 자격·권한·일정·독립성을 확인한다. 개별 업무의 효과는 EMP-03 및 유효 프로필로 판정하며 고정시간·필수 조건은 유지한다.
3. 동일 원장에서 책임 조직과 참여 기여, 실제 시간·작업량·단계·최종 결과·비용을 구분한다. 팀·부서와 내부·외부 집계에서 동일 시간이나 실적을 이중 인정하지 않는다.
4. 정규화 가능한 평가 자료를 가중 집계한다. 집계 창·자료 유효 조건·정밀도를 적용하며, 미산출·보류·유효값 0을 구분한다. 공개 평가는 별도다.
5. 기간·시간대별 표준 수요, 적격 공급과 부족 원인을 평가한다. 예상 필요 인력과 정원·실제 채용을 구분하고, 해당 근무 제약과 DPT-02의 기존 자리 검증을 지킨다.

## 변경하지 않는 기준

- 부서 생산성은 −10~+10 상대 지표이며 정확한 수치는 비공개다. 회사 지표·개인 생산성·만족도를 자동 조정하지 않는다.
- 부서 존속은 같은 시각의 최종 유효한 직접 고용 주 소속 인원으로 판단한다. 외부·겸임은 적격 범위에서 실제 일을 수행할 수 있어도 존속 인원은 아니다.
- 별도 적용 승인 없는 새 효과·업무 프로필, 콘텐츠 수치, 회사 지표, UI, 데이터 구조, 개발 구현, 세이브 전환은 포함하지 않는다.

[결정 색인](DPT-03_DECISION_INDEX.md) · [기대 검증](DPT-03_EXPECTED_VALIDATION.md) · [후속 미결](OPEN_QUESTIONS.md#dpt-03-후속-검토) · [공식 티켓](../tasks/PLN-068_DPT03_DEPARTMENT_PRODUCTIVITY.md) · [결과](../tasks/PLN-068_RESULT.md)

Agent-ID: AGT-PLN-0020
Task-ID: PLN-068
