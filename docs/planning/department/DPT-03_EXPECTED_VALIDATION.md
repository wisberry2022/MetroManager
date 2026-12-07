# DPT-03 — 기대 검증 사례

v1.0 · AGT-PLN-0020 · PLN-068 · 2026-12-08 KST

제품 수용 기대 사례 14건, 실행 0건이다. 수치와 상황은 설명용 데이터이며 제품 설정이나 통과 결과가 아니다. [결정 색인](DPT-03_DECISION_INDEX.md) · [통합 검토](DPT-03-G_INTEGRATION_REVIEW.md)

| 사례 ID | 정책 | 입력 | 기대 결과 | 실행 |
| --- | --- | --- | --- | --- |
| DPT-03-V01 | [A-Q03](DPT-03-A_FOUNDATION.md#dpt-03-a-q03) · [B-Q02](DPT-03-B_PRODUCTIVITY_MODEL.md#dpt-03-b-q02) · [E-Q03](DPT-03-E_STAFFING_ESTIMATION.md#dpt-03-e-q03) · [E-Q07](DPT-03-E_STAFFING_ESTIMATION.md#dpt-03-e-q07) | 높은 개인 생산성의 적격자가 고정시간 운행을 수행 | 운행시간과 필수 동시 근무 인원은 감소하지 않는다. 승인된 품질·위험만 해당 구간에서 평가할 수 있다. | NOT_RUN |
| DPT-03-V02 | [B-Q03](DPT-03-B_PRODUCTIVITY_MODEL.md#dpt-03-b-q03) · [F-Q08](DPT-03-F_AGGREGATION_AND_PRECISION.md#dpt-03-f-q08) · [C-Q05](DPT-03-C_WORKLOAD_AND_DEMAND.md#dpt-03-c-q05) | 요구량 충족 마지막 게임분의 초과 작업량이 절삭됨 | 인정 작업량은 요구량까지만이고 다음 업무로 자동 이전하지 않는다. 절삭을 속도 저하로 오인하거나 불명확한 필수 역산값을 확정하지 않는다. | NOT_RUN |
| DPT-03-V03 | [B-Q04](DPT-03-B_PRODUCTIVITY_MODEL.md#dpt-03-b-q04) · [F-Q08](DPT-03-F_AGGREGATION_AND_PRECISION.md#dpt-03-f-q08) | 기준 품질 98, 결과 품질 100, 승인 품질 가중치 0.5 | 상한에 걸린 100점으로 단일 상대 점수를 역산할 수 없다. 필수 요소에 승인된 대체 기준이 없으면 평가 보류다. | NOT_RUN |
| DPT-03-V04 | [B-Q05](DPT-03-B_PRODUCTIVITY_MODEL.md#dpt-03-b-q05) · [B-Q09](DPT-03-B_PRODUCTIVITY_MODEL.md#dpt-03-b-q09) | 승인된 위험 보정이 적용됐으나 실제 사고가 1건 발생 | 적용된 위험 보정 근거와 실제 사고 실적을 분리 보존한다. 단일 사건 결과로 상대 생산성을 역산하거나 사고를 재판정하지 않는다. | NOT_RUN |
| DPT-03-V05 | [C-Q04](DPT-03-C_WORKLOAD_AND_DEMAND.md#dpt-03-c-q04) · [C-Q05](DPT-03-C_WORKLOAD_AND_DEMAND.md#dpt-03-c-q05) · [C-Q09](DPT-03-C_WORKLOAD_AND_DEMAND.md#dpt-03-c-q09) | 100단위 수행 후 독립 검토 대기, 이후 30단위 재작업 | 검토 대기 중 최종 완료 0건. 누적 인정 수행량은 130단위가 될 수 있으나 원본 업무의 최종 완료는 최대 한 건이다. | NOT_RUN |
| DPT-03-V06 | [B-Q08](DPT-03-B_PRODUCTIVITY_MODEL.md#dpt-03-b-q08) · [D-Q06](DPT-03-D_COLLABORATION_AND_EXTERNAL_STAFF.md#dpt-03-d-q06) · [D-Q10](DPT-03-D_COLLABORATION_AND_EXTERNAL_STAFF.md#dpt-03-d-q10) | 분할 가능한 업무를 책임 부서 60단위, 타 부서 지원 25단위, 외부 15단위 수행 | 책임 부서의 고유 처리량 100단위, 회사 고유 처리량 100단위다. 부서별 기여는 추적하되 같은 25단위나 같은 지원 효과를 다시 가산하지 않는다. | NOT_RUN |
| DPT-03-V07 | [A-Q04](DPT-03-A_FOUNDATION.md#dpt-03-a-q04) · [D-Q05](DPT-03-D_COLLABORATION_AND_EXTERNAL_STAFF.md#dpt-03-d-q05) · [E-Q06](DPT-03-E_STAFFING_ESTIMATION.md#dpt-03-e-q06) · [F-Q12](DPT-03-F_AGGREGATION_AND_PRECISION.md#dpt-03-f-q12) | 원업무 수행자가 부서 이동 후 같은 업무의 독립 검토 시도 | 이동 전 귀속과 원업무 수행 이력을 보존한다. 소속·직책 변경으로 동일인 독립 검토 제한이 해제되지 않는다. | NOT_RUN |
| DPT-03-V08 | [D-Q02](DPT-03-D_COLLABORATION_AND_EXTERNAL_STAFF.md#dpt-03-d-q02) · [E-Q05](DPT-03-E_STAFFING_ESTIMATION.md#dpt-03-e-q05) · [E-Q09](DPT-03-E_STAFFING_ESTIMATION.md#dpt-03-e-q09) · [F-Q05](DPT-03-F_AGGREGATION_AND_PRECISION.md#dpt-03-f-q05) · [F-Q10](DPT-03-F_AGGREGATION_AND_PRECISION.md#dpt-03-f-q10) | 외부 계약 종료 전후 유효 공급 80시간 → 64시간, 표준 수요 100시간 불변 | 기준 부하율은 125.0%에서 정확값 156.25%로 변한다(설명용 0.1% 예시 156.3%). 과거 수행과 승인 정원은 바뀌지 않는다. | NOT_RUN |
| DPT-03-V09 | [C-Q03](DPT-03-C_WORKLOAD_AND_DEMAND.md#dpt-03-c-q03) · [C-Q10](DPT-03-C_WORKLOAD_AND_DEMAND.md#dpt-03-c-q10) · [E-Q10](DPT-03-E_STAFFING_ESTIMATION.md#dpt-03-e-q10) · [F-Q05](DPT-03-F_AGGREGATION_AND_PRECISION.md#dpt-03-f-q05) | 신규 노선 개통이 연기되거나 업무가 외부 승인만 대기 | 유효한 계획 변경에 맞춰 미래 추정을 갱신한다. 미발생 수요를 현재 적체·완료로 기록하지 않고 외부 대기를 내부 작업시간으로 세지 않는다. | NOT_RUN |
| DPT-03-V10 | [B-Q10](DPT-03-B_PRODUCTIVITY_MODEL.md#dpt-03-b-q10) · [F-Q01](DPT-03-F_AGGREGATION_AND_PRECISION.md#dpt-03-f-q01) · [F-Q06](DPT-03-F_AGGREGATION_AND_PRECISION.md#dpt-03-f-q06) | 동일 창 내 적격 자료가 각각 480분·3일, 479분·3일, 480분·2일 | 첫 사례만 최소 자료량 충족이며 필수 범위·자료는 별도 확인한다. 나머지는 보류다. 7일·30일 창은 각각 판정한다. | NOT_RUN |
| DPT-03-V11 | [B-Q06](DPT-03-B_PRODUCTIVITY_MODEL.md#dpt-03-b-q06) · [D-Q08](DPT-03-D_COLLABORATION_AND_EXTERNAL_STAFF.md#dpt-03-d-q08) · [D-Q09](DPT-03-D_COLLABORATION_AND_EXTERNAL_STAFF.md#dpt-03-d-q09) · [F-Q07](DPT-03-F_AGGREGATION_AND_PRECISION.md#dpt-03-f-q07) | 대상 1,000인력게임분 중 유효 800분. 별도 사례는 대상 전체 인력시간 미확인 | 첫 경우 충족률 80.0%이며 필수 누락을 면제하지 않는다. 두 번째 경우 충족률은 미산출이고 누락의 원인을 별도 기록한다. | NOT_RUN |
| DPT-03-V12 | [F-Q01](DPT-03-F_AGGREGATION_AND_PRECISION.md#dpt-03-f-q01) · [F-Q02](DPT-03-F_AGGREGATION_AND_PRECISION.md#dpt-03-f-q02) · [F-Q04](DPT-03-F_AGGREGATION_AND_PRECISION.md#dpt-03-f-q04) · [F-Q13](DPT-03-F_AGGREGATION_AND_PRECISION.md#dpt-03-f-q13) | 120일차 종료 평가 후 동일 진행 상태로 저장·로드 | 대표 91~120일차, 단기 114~120일차다. 이미 처리된 평가와 효과를 재생성하지 않는다. | NOT_RUN |
| DPT-03-V13 | [A-Q07](DPT-03-A_FOUNDATION.md#dpt-03-a-q07) · [B-Q10](DPT-03-B_PRODUCTIVITY_MODEL.md#dpt-03-b-q10) · [F-Q11](DPT-03-F_AGGREGATION_AND_PRECISION.md#dpt-03-f-q11) | 직전 유효값이 있으나 현재 필수 평가 자료 미확인 | 현재 보류로 원인을 기록하고, 마지막 유효값·시점을 별도 보존한다. 현재 점수 0 또는 과거값으로 대체하지 않는다. | NOT_RUN |
| DPT-03-V14 | [D-Q03](DPT-03-D_COLLABORATION_AND_EXTERNAL_STAFF.md#dpt-03-d-q03) · [F-Q12](DPT-03-F_AGGREGATION_AND_PRECISION.md#dpt-03-f-q12) · [F-Q14](DPT-03-F_AGGREGATION_AND_PRECISION.md#dpt-03-f-q14) | 같은 이름·유형의 부서가 최종 직접 고용 주 소속 인원 0으로 폐쇄된 뒤 재설치 | 외부·겸임이 남아도 존속 대체 불가. 과거 실적·평가 원본은 옛 조직에 남고 새 조직이 생산성을 자동 승계하지 않는다. | NOT_RUN |

Agent-ID: AGT-PLN-0020
Task-ID: PLN-068
