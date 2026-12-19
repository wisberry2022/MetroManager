# DPT-08 · H · 예외 상황 및 통합 정합성 검토

2026-12-19 KST · v1.0 · Planning AGT-PLN-0031 · PLN-080 · POST-MVP

[승인 정본](DPT-08_BUDGETS_RESOURCES_AND_COLLABORATION.md) · [결정 색인](DPT-08_DECISION_INDEX.md) · [통합 검토](DPT-08-H_INTEGRATION_REVIEW.md) · [기대 검증](DPT-08_EXPECTED_VALIDATION.md)

OWNER 통합 채택 16건이다. A~G의 경계 사례를 연결하며 신규 전역 결정은 0건이다. [선행 기준과 후속 범위](DEPENDENCIES.md#dpt-08)

## DPT-08-H-R01

**예산과 유동성** · [A-Q03](DPT-08-A_BUDGET_AUTHORITY.md#dpt-08-a-q03) · [B-Q02](DPT-08-B_BUDGET_CYCLE.md#dpt-08-b-q02)

현금 10억에 연간 한도 12억을 편성할 수 있다. 수입 전망과 지급 시점별 부족 위험을 알린다. 확정·지급 시 실제 재원과 권한을 확인하며 자동 차입하지 않는다.

## DPT-08-H-R02

**잔액과 조정 가능액** · [A-Q08](DPT-08-A_BUDGET_AUTHORITY.md#dpt-08-a-q08) · [B-Q04](DPT-08-B_BUDGET_CYCLE.md#dpt-08-b-q04) · [B-Q07](DPT-08-B_BUDGET_CYCLE.md#dpt-08-b-q07) · [B-Q09](DPT-08-B_BUDGET_CYCLE.md#dpt-08-b-q09)

표시 잔액 = 유효 배정액 − 유효 예약액 − 집행액이다. 초과분은 음수로 남긴다. 재량 지출·삭감·전용 가능액은 max(0, 표시 잔액 − 아직 차감하지 않은 보호 의무) 이내다. 1억에서 예약 5천만과 집행 3천만을 빼면 2천만이다. 추가 보호분이 1천만이면 1천만만 조정한다. 이미 예약한 급여는 다시 빼지 않는다.

## DPT-08-H-R03

**연말 정산** · [B-Q03](DPT-08-B_BUDGET_CYCLE.md#dpt-08-b-q03) · [B-Q11](DPT-08-B_BUDGET_CYCLE.md#dpt-08-b-q11) · [G-Q03](DPT-08-G_COST_ALLOCATION_AND_SETTLEMENT.md#dpt-08-g-q03)

동일 의무가 예약과 계속사업에 겹치면 한 번만 이월한다. 새해 정식 한도에 임시 집행과 남은 예약을 반영한다. 전년도 발생 미지급은 지급 시 현금과 채무만 갱신한다.

## DPT-08-H-R04

**배정 순서와 효력** · [C-Q02](DPT-08-C_RESOURCE_ALLOCATION.md#dpt-08-c-q02) · [C-Q04](DPT-08-C_RESOURCE_ALLOCATION.md#dpt-08-c-q04) · [D-Q09](DPT-08-D_PRIORITY_AND_CONFLICTS.md#dpt-08-d-q09)

자격·안전·휴식·시간을 검증하고 진행·미인계 및 확정 의무를 보호한다. 필수·긴급 수요, 유효한 고정 배정, 중요도·기한·대체 가능성, 방침과 목표 비중, 잔여시간 순으로 검토한다. DPT-07의 더 엄격한 제한은 유지한다. 비중 변경은 DPT-07-H-R07의 다음 유효 신규 배정부터 적용한다. 7일·30일 평가창으로 배정 기간을 대체하지 않는다.

## DPT-08-H-R05

**대기 인력의 중복 방지** · [C-Q06](DPT-08-C_RESOURCE_ALLOCATION.md#dpt-08-c-q06) · [C-Q09](DPT-08-C_RESOURCE_ALLOCATION.md#dpt-08-c-q09) · [C-Q10](DPT-08-C_RESOURCE_ALLOCATION.md#dpt-08-c-q10)

8명 중 일반 5명과 대기 3명이 있으면 보유 인원은 8명이다. 대기 중 양립하는 보조 업무를 맡겨도 별도 인력이 생기지 않는다. 긴급 투입 시 중단한 작업의 잔량도 남긴다.

## DPT-08-H-R06

**긴급도와 공백** · [D-Q01](DPT-08-D_PRIORITY_AND_CONFLICTS.md#dpt-08-d-q01) · [D-Q16](DPT-08-D_PRIORITY_AND_CONFLICTS.md#dpt-08-d-q16)

P1~P5는 업무 처리 순서이고 0~4는 공백과 위험에 대한 대응 수준이다. P1을 적격자가 충족해 공백이 0인 경우 등급만으로 자동 정지하지 않는다. 사고 자체의 정지 규칙은 유지한다.

## DPT-08-H-R07

**남은 동률의 처리** · [D-Q04](DPT-08-D_PRIORITY_AND_CONFLICTS.md#dpt-08-d-q04) · [D-Q09](DPT-08-D_PRIORITY_AND_CONFLICTS.md#dpt-08-d-q09) · [D-Q12](DPT-08-D_PRIORITY_AND_CONFLICTS.md#dpt-08-d-q12) · [D-Q13](DPT-08-D_PRIORITY_AND_CONFLICTS.md#dpt-08-d-q13)

기존 의무와 유효 예약을 먼저 보호한다. 중요도·기한·대체·연기·분할을 검토하고 권한과 효력 시점에 맞는 CEO 지시를 적용한다. 겸임 직원에게 여전히 동률이면 DPT-07에 따라 주 소속을 우선한다. 경미한 나머지 동률만 배정 가능 대기기간이 긴 순, 최초 유효 접수가 빠른 순, 안정적 업무 ID 순으로 푼다. 설치 슬롯 등 중대한 미해결 충돌은 권한자에게 넘긴다.

## DPT-08-H-R08

**부분 지원** · [E-Q08](DPT-08-E_COLLABORATION_AND_SUPPORT.md#dpt-08-e-q08) · [E-Q10](DPT-08-E_COLLABORATION_AND_SUPPORT.md#dpt-08-e-q10) · [E-Q16](DPT-08-E_COLLABORATION_AND_SUPPORT.md#dpt-08-e-q16)

24인시 요청 중 12인시 승인, 10인시 실제 수행이면 요청 대비 미충족은 14인시, 승인분 중 미수행은 2인시다. 두 부족분을 합하지 않는다. 결과물 완료는 별도로 판정한다.

## DPT-08-H-R09

**종료와 실제 인계** · [D-Q11](DPT-08-D_PRIORITY_AND_CONFLICTS.md#dpt-08-d-q11) · [E-Q14](DPT-08-E_COLLABORATION_AND_SUPPORT.md#dpt-08-e-q14) · [E-Q16](DPT-08-E_COLLABORATION_AND_SUPPORT.md#dpt-08-e-q16)

18시 지원 기한에는 신규 배정 권한이 만료된다. 적격자가 18시 20분에 실제 인수하면 인수 시각과 책임 해제, 이동 후 복귀 시각을 각각 기록한다. 남은 책임을 추적하되 자동 연장하지 않는다. 계속 근무 권한·휴식 한계가 충족되지 않으면 대체·공백 절차를 적용하고 실제 소요는 기록한다.

## DPT-08-H-R10

**기여율과 진척도** · [F-Q02](DPT-08-F_CONTRIBUTION_AND_OUTCOMES.md#dpt-08-f-q02) · [F-Q09](DPT-08-F_CONTRIBUTION_AND_OUTCOMES.md#dpt-08-f-q09)

목표 100 중 35·21·14 인정 시 직접 기여율은 인정량 70을 분모로 50%·30%·20%다. 목표 대비 진척은 70%이고 완료는 0건이다. 인정량이 0이면 비율을 미산출한다.

## DPT-08-H-R11

**재작업과 생산성** · [F-Q10](DPT-08-F_CONTRIBUTION_AND_OUTCOMES.md#dpt-08-f-q10) · [F-Q11](DPT-08-F_CONTRIBUTION_AND_OUTCOMES.md#dpt-08-f-q11) · [F-Q13](DPT-08-F_CONTRIBUTION_AND_OUTCOMES.md#dpt-08-f-q13)

100 중 20 무효 후 20을 복구하면 유효량은 100, 실제 작업량은 120이다. 원인과 수행자를 구분한다. DPT-03의 대표 30일·단기 7일 각각 유효 480게임분 이상과 실제 3일 이상 등 자료 요건을 확인한다. 충족 시 (80×3 + 20×6) ÷ 100 = +3.6이며 내부 DP를 공개하거나 협업 가산하지 않는다.

## DPT-08-H-R12

**부담과 귀속** · [G-Q04](DPT-08-G_COST_ALLOCATION_AND_SETTLEMENT.md#dpt-08-g-q04) · [G-Q09](DPT-08-G_COST_ALLOCATION_AND_SETTLEMENT.md#dpt-08-g-q09) · [G-Q11](DPT-08-G_COST_ALLOCATION_AND_SETTLEMENT.md#dpt-08-g-q11)

월 기본급 320만, 주 소속·지원·공통 인정시간 100·40·20시간, 지원 수당 20만이면 실제 귀속은 200·100·40만이다. 수당은 수혜 부서 부담, 기본급 이전 승인 없음으로 가정하면 예산 집행은 320·20·0만이다. 양쪽이 가리키는 회사 총비용은 340만이다.

## DPT-08-H-R13

**분모 미확인** · [G-Q04](DPT-08-G_COST_ALLOCATION_AND_SETTLEMENT.md#dpt-08-g-q04) · [G-Q08](DPT-08-G_COST_ALLOCATION_AND_SETTLEMENT.md#dpt-08-g-q08) · [G-Q15](DPT-08-G_COST_ALLOCATION_AND_SETTLEMENT.md#dpt-08-g-q15)

총 160시간 중 100·40시간만 귀속이 확인되면 320만을 200만·80만과 미배분 40만으로 둔다. 총시간마저 미확인이라면 확인한 140시간을 전체로 간주하지 않는다. 근거가 복원되면 내부 귀속을 정정한다.

## DPT-08-H-R14

**잔여 단위와 환급** · [G-Q17](DPT-08-G_COST_ALLOCATION_AND_SETTLEMENT.md#dpt-08-g-q17) · [G-Q18](DPT-08-G_COST_ALLOCATION_AND_SETTLEMENT.md#dpt-08-g-q18)

최소 단위로 환산한 배분액의 각 몫을 내림한 후 잔여가 큰 순으로 한 단위씩 배분 몫에 더한다. 잔여가 같으면 안정적 조직 ID 순이다. 최소 단위 1에서 100을 균등 배분하면 34·33·33이다. 환급은 원배분을 따라 역반영한다. 내부 배분으로 지급 총액이나 EMP 산식을 바꾸지 않는다.

## DPT-08-H-R15

**폐쇄·통합·분리** · [D-Q13](DPT-08-D_PRIORITY_AND_CONFLICTS.md#dpt-08-d-q13) · [E-Q16](DPT-08-E_COLLABORATION_AND_SUPPORT.md#dpt-08-e-q16) · [F-Q16](DPT-08-F_CONTRIBUTION_AND_OUTCOMES.md#dpt-08-f-q16) · [G-Q18](DPT-08-G_COST_ALLOCATION_AND_SETTLEMENT.md#dpt-08-g-q18)

변경 전 원본 ID와 과거 귀속을 보존한다. 미완료 업무·예약·미지급은 유효 승계 또는 별도 정리하며 해제 승인된 미사용분만 회수한다. 동일 효력 시점의 최종 인원 0을 비용이나 지원 이력만으로 존속 처리하지 않는다.

## DPT-08-H-R16

**활성화 경계** · [A-Q01](DPT-08-A_BUDGET_AUTHORITY.md#dpt-08-a-q01) · [C-Q13](DPT-08-C_RESOURCE_ALLOCATION.md#dpt-08-c-q13) · [F-Q15](DPT-08-F_CONTRIBUTION_AND_OUTCOMES.md#dpt-08-f-q15) · [G-Q10](DPT-08-G_COST_ALLOCATION_AND_SETTLEMENT.md#dpt-08-g-q10)

POST-MVP 별도 활성화 대상이다. Gate 2 쉬움·시철, C01 독립 인력 충족과 승차·잔류, EMP 급여·만족도·복지·퇴직·징계, 기존 DPT 및 REG/RIF 원본을 유지한다. UI 공개·저장 형식·제품 구현·요율과 콘텐츠 수치를 추가 승인하지 않는다.

Agent-ID: AGT-PLN-0031
Task-ID: PLN-080
