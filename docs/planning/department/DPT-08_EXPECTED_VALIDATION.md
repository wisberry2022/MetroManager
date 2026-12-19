# DPT-08 · 기대 검증

2026-12-19 KST · v1.0 · Planning AGT-PLN-0031 · PLN-080 · POST-MVP

[승인 정본](DPT-08_BUDGETS_RESOURCES_AND_COLLABORATION.md) · [결정 색인](DPT-08_DECISION_INDEX.md) · [통합 검토](DPT-08-H_INTEGRATION_REVIEW.md) · [기대 검증](DPT-08_EXPECTED_VALIDATION.md)

각 행은 승인 정책 한 건의 대표 조건과 기대 결과다. 화살표 왼쪽은 입력과 상황, 오른쪽은 확인할 결과다. 복합 경계는 [H의 대조 사례](DPT-08-H_INTEGRATION_REVIEW.md)도 함께 적용한다. 금액과 시간 예시는 밸런스 기본값으로 사용하지 않는다. 제품 실행 결과는 전부 NOT_RUN이다.

| 검증 ID | 주 근거 | 조건 → 기대 결과 | 실행 |
|---|---|---|---|
| DPT-08-VAL-A01 | [DPT-08-A-Q01](DPT-08-A_BUDGET_AUTHORITY.md#dpt-08-a-q01) | 회사 현금 10억 중 시설관리부 예산 2억 편성 → 회사 현금 10억 유지, 시설 한도 2억 표시. | NOT_RUN |
| DPT-08-VAL-A02 | [DPT-08-A-Q02](DPT-08-A_BUDGET_AUTHORITY.md#dpt-08-a-q02) | 5,000만 중 4,800만 집행 후 500만 구매 요청 → 부족 300만을 알리고 무단 확정을 막는다. | NOT_RUN |
| DPT-08-VAL-A03 | [DPT-08-A-Q03](DPT-08-A_BUDGET_AUTHORITY.md#dpt-08-a-q03) | 현금 10억, 부서 한도 2억에서 3천만 구매·지급 → 현금 9.7억, 부서 잔액 1.7억. | NOT_RUN |
| DPT-08-VAL-A04 | [DPT-08-A-Q04](DPT-08-A_BUDGET_AUTHORITY.md#dpt-08-a-q04) | 부서 1억, 두 팀 4천만·3,500만 → 공통분 2,500만, 총액 1억. | NOT_RUN |
| DPT-08-VAL-A05 | [DPT-08-A-Q05](DPT-08-A_BUDGET_AUTHORITY.md#dpt-08-a-q05) | 부서 잔액 500만, 교육 한도 잔액 50만, 교육 요청 80만 → 30만의 항목 조정 필요. | NOT_RUN |
| DPT-08-VAL-A06 | [DPT-08-A-Q06](DPT-08-A_BUDGET_AUTHORITY.md#dpt-08-a-q06) | 시설관리부가 차년도 안을 제출하고 CEO 승인이 남음 → 제안 상태 유지, 지출 한도 미변경. | NOT_RUN |
| DPT-08-VAL-A07 | [DPT-08-A-Q07](DPT-08-A_BUDGET_AUTHORITY.md#dpt-08-a-q07) | 소모품 100만 이하 위임자가 80만 장기 계약 신청 → 소모품 위임으로 체결할 수 없다. | NOT_RUN |
| DPT-08-VAL-A08 | [DPT-08-A-Q08](DPT-08-A_BUDGET_AUTHORITY.md#dpt-08-a-q08) | 남은 200만에 필수 작업 500만, 추가 재원 없음 → 300만 부족 보고, 허용 대안 탐색 후 미해결 영향 기록. | NOT_RUN |
| DPT-08-VAL-B01 | [DPT-08-B-Q01](DPT-08-B_BUDGET_CYCLE.md#dpt-08-b-q01) | 7월 설립 후 8월 긴급 조정 → 연말까지 최초 예산을 사용하며 분기 전에도 조정 가능. | NOT_RUN |
| DPT-08-VAL-B02 | [DPT-08-B-Q02](DPT-08-B_BUDGET_CYCLE.md#dpt-08-b-q02) | 전년 실적이 없는 신설 부서에 계약과 인력 계획만 존재 → 근거 범위를 표시한 초안, 자동 확정 없음. | NOT_RUN |
| DPT-08-VAL-B03 | [DPT-08-B-Q03](DPT-08-B_BUDGET_CYCLE.md#dpt-08-b-q03) | 임시 집행 100만, 예약 50만을 포함한 정식 총액 500만 → 다른 보호분이 없으면 잔액 350만. | NOT_RUN |
| DPT-08-VAL-B04 | [DPT-08-B-Q04](DPT-08-B_BUDGET_CYCLE.md#dpt-08-b-q04) | 5,000만에서 1,000만 요청 → 요청만으로 차감 없음. 확정·발생·지급 후 잔액은 각각 4,000만. | NOT_RUN |
| DPT-08-VAL-B05 | [DPT-08-B-Q05](DPT-08-B_BUDGET_CYCLE.md#dpt-08-b-q05) | 1,000만 예약 계약 취소, 수수료 50만 확정 → 950만 재사용 가능, 50만 집행. | NOT_RUN |
| DPT-08-VAL-B06 | [DPT-08-B-Q06](DPT-08-B_BUDGET_CYCLE.md#dpt-08-b-q06) | 한도 1,000만에 독립 구매 700만과 600만 경합, 전자 우선 → 700만 확정, 후자는 300만 부족. | NOT_RUN |
| DPT-08-VAL-B07 | [DPT-08-B-Q07](DPT-08-B_BUDGET_CYCLE.md#dpt-08-b-q07) | 교육 2,000만, 장비 3,000만에서 교육비 500만 전용 승인 → 1,500만·3,500만, 총액 동일. | NOT_RUN |
| DPT-08-VAL-B08 | [DPT-08-B-Q08](DPT-08-B_BUDGET_CYCLE.md#dpt-08-b-q08) | 홍보부에서 시설관리부로 600만 이전 요청, 이동 가능액 400만 → 원안 보류, 양쪽 한도 유지. | NOT_RUN |
| DPT-08-VAL-B09 | [DPT-08-B-Q09](DPT-08-B_BUDGET_CYCLE.md#dpt-08-b-q09) | 1억 중 집행 5천만·예약 3천만·기타 보호 1천만 → 최대 삭감액 1천만. | NOT_RUN |
| DPT-08-VAL-B10 | [DPT-08-B-Q10](DPT-08-B_BUDGET_CYCLE.md#dpt-08-b-q10) | 예비비 1천만 중 허용된 긴급 대응 300만 배정 → 예비비 700만, 총예산 동일. | NOT_RUN |
| DPT-08-VAL-B11 | [DPT-08-B-Q11](DPT-08-B_BUDGET_CYCLE.md#dpt-08-b-q11) | 일반 잔여 3천만, 서로 다른 예약·계속사업 각 2천만 → 회수 3천만, 보호 이월 4천만, 수익 없음. | NOT_RUN |
| DPT-08-VAL-B12 | [DPT-08-B-Q12](DPT-08-B_BUDGET_CYCLE.md#dpt-08-b-q12) | 집행률 70%의 원인이 필수 정비 연기 → 절감 우수로 자동 평가하지 않고 미이행과 위험을 확인한다. | NOT_RUN |
| DPT-08-VAL-C01 | [DPT-08-C-Q01](DPT-08-C_RESOURCE_ALLOCATION.md#dpt-08-c-q01) | 자동 배분 중 중요 업무 한 건만 수동 확정 → 해당 배정을 보존하며 나머지 가용 범위만 재편성. | NOT_RUN |
| DPT-08-VAL-C02 | [DPT-08-C-Q02](DPT-08-C_RESOURCE_ALLOCATION.md#dpt-08-c-q02) | 5명 총 40시간 중 기존 의무 18시간 → 추가 총량 22인시, 특정 시각 3명 충족은 별도 확인. | NOT_RUN |
| DPT-08-VAL-C03 | [DPT-08-C-Q03](DPT-08-C_RESOURCE_ALLOCATION.md#dpt-08-c-q03) | 전담 직원에게 2시간 여유, 전용 불허 → 다른 업무로 자동 이동하지 않는다. | NOT_RUN |
| DPT-08-VAL-C04 | [DPT-08-C-Q04](DPT-08-C_RESOURCE_ALLOCATION.md#dpt-08-c-q04) | 비중 변경 시 업무가 이미 진행 중 → 다음 유효 배정부터 반영하며 평가 창 종료를 기다리지 않는다. | NOT_RUN |
| DPT-08-VAL-C05 | [DPT-08-C-Q05](DPT-08-C_RESOURCE_ALLOCATION.md#dpt-08-c-q05) | 100인시, 목표 50·30·20%, 수요 30·45·25인시, 전원 적격 → 30·45·25로 배분 가능, 원래 목표 유지. | NOT_RUN |
| DPT-08-VAL-C06 | [DPT-08-C-Q06](DPT-08-C_RESOURCE_ALLOCATION.md#dpt-08-c-q06) | 09~11시 서류 검토 뒤 11~12시 회의, 전환 소요 없음 → 최대 3인시 인정. | NOT_RUN |
| DPT-08-VAL-C07 | [DPT-08-C-Q07](DPT-08-C_RESOURCE_ALLOCATION.md#dpt-08-c-q07) | 타 역사 이동 30분이 일정에 이미 반영됨 → 전환 명목으로 다시 30분을 차감하지 않는다. | NOT_RUN |
| DPT-08-VAL-C08 | [DPT-08-C-Q08](DPT-08-C_RESOURCE_ALLOCATION.md#dpt-08-c-q08) | A만 전문 점검 가능, A·B 모두 일반 가능, 동시 요청 → A 전문, B 일반을 우선 검토. | NOT_RUN |
| DPT-08-VAL-C09 | [DPT-08-C-Q09](DPT-08-C_RESOURCE_ALLOCATION.md#dpt-08-c-q09) | 필수 3명과 별도 자율 예비 1명 목표, 3명 충족 → 예비 부족과 필수 결원을 구분. | NOT_RUN |
| DPT-08-VAL-C10 | [DPT-08-C-Q10](DPT-08-C_RESOURCE_ALLOCATION.md#dpt-08-c-q10) | 8시간 대기 중 자료 정리 5시간 → 의무 8시간, 일반 실적 5시간, 나머지 대기 3시간. | NOT_RUN |
| DPT-08-VAL-C11 | [DPT-08-C-Q11](DPT-08-C_RESOURCE_ALLOCATION.md#dpt-08-c-q11) | 20명 중 일반 15명·예비 2명 필요, 다른 수요 없음 → 여유 3명분 표시, 자동 전출·급여 삭감 없음. | NOT_RUN |
| DPT-08-VAL-C12 | [DPT-08-C-Q12](DPT-08-C_RESOURCE_ALLOCATION.md#dpt-08-c-q12) | 야간 결원에 무자격자만 있고 연장 승인 없음 → 결원 기록, 자동 연장·무자격 투입 금지. | NOT_RUN |
| DPT-08-VAL-C13 | [DPT-08-C-Q13](DPT-08-C_RESOURCE_ALLOCATION.md#dpt-08-c-q13) | 직원 10명, 작업당 2명과 공간 1개, 공간 3개 → 동시 최대 3작업, 남는 4명 활용 재검토. | NOT_RUN |
| DPT-08-VAL-C14 | [DPT-08-C-Q14](DPT-08-C_RESOURCE_ALLOCATION.md#dpt-08-c-q14) | 야간 유자격자 부족이 반복됨 → 시간대·자격 원인과 교육/채용 대안 제시, 정원 자동 변경 없음. | NOT_RUN |
| DPT-08-VAL-D01 | [DPT-08-D-Q01](DPT-08-D_PRIORITY_AND_CONFLICTS.md#dpt-08-d-q01) | P1 장애에 적격 대응 인력 확보, 공백·예상 위험 없음 → P1과 심각도 0이 공존 가능. | NOT_RUN |
| DPT-08-VAL-D02 | [DPT-08-D-Q02](DPT-08-D_PRIORITY_AND_CONFLICTS.md#dpt-08-d-q02) | 일반 예방 점검 중 즉각적인 안전 위험 확인 → 위험 근거로 긴급 재판정, 원래 등급 보존. | NOT_RUN |
| DPT-08-VAL-D03 | [DPT-08-D-Q03](DPT-08-D_PRIORITY_AND_CONFLICTS.md#dpt-08-d-q03) | 즉각적 위험 미해소 상태에서 P1을 P5로 하향 시도 → 변경 제한. | NOT_RUN |
| DPT-08-VAL-D04 | [DPT-08-D-Q04](DPT-08-D_PRIORITY_AND_CONFLICTS.md#dpt-08-d-q04) | 개통 우선 지시와 기존 긴급 장애 대응이 충돌 → 지시만으로 장애 대응을 중단하지 않는다. | NOT_RUN |
| DPT-08-VAL-D05 | [DPT-08-D-Q05](DPT-08-D_PRIORITY_AND_CONFLICTS.md#dpt-08-d-q05) | 유효 10시간에 잔여 2·9·14시간 → 여유 8·1·−4시간, 마지막은 지연 예상. | NOT_RUN |
| DPT-08-VAL-D06 | [DPT-08-D-Q06](DPT-08-D_PRIORITY_AND_CONFLICTS.md#dpt-08-d-q06) | 외부 승인 대기 8일 후 배정 가능 상태로 전환 → 8일 전체를 일반 배정 대기로 올리지 않는다. | NOT_RUN |
| DPT-08-VAL-D07 | [DPT-08-D-Q07](DPT-08-D_PRIORITY_AND_CONFLICTS.md#dpt-08-d-q07) | 입찰 창이 닫히고 제출 불가 확인 → 해당 규칙으로 실패 처리, 준비 비용과 지연 기록 보존. | NOT_RUN |
| DPT-08-VAL-D08 | [DPT-08-D-Q08](DPT-08-D_PRIORITY_AND_CONFLICTS.md#dpt-08-d-q08) | 개통 확인이 점검 자료에 의존하고 참고 홍보물은 선택 → 필수 자료만 필요 시점 재산정. | NOT_RUN |
| DPT-08-VAL-D09 | [DPT-08-D-Q09](DPT-08-D_PRIORITY_AND_CONFLICTS.md#dpt-08-d-q09) | 같은 직원에게 새 요청이 왔지만 관제 인수 미완료 → 이탈 제한, 대체자 탐색. | NOT_RUN |
| DPT-08-VAL-D10 | [DPT-08-D-Q10](DPT-08-D_PRIORITY_AND_CONFLICTS.md#dpt-08-d-q10) | 인력 5명 충족, 장비 2대 중 1대, 예산 3천만 중 2천만 → 불가분 작업 보류, 독립 자료 검토만 가능. | NOT_RUN |
| DPT-08-VAL-D11 | [DPT-08-D-Q11](DPT-08-D_PRIORITY_AND_CONFLICTS.md#dpt-08-d-q11) | 인수 조건 업무에 대체자가 도착했지만 인수 전 → 기존 책임 유지, 즉시 재배치 금지. | NOT_RUN |
| DPT-08-VAL-D12 | [DPT-08-D-Q12](DPT-08-D_PRIORITY_AND_CONFLICTS.md#dpt-08-d-q12) | 겸임 직원의 양측 업무가 모든 선행 조건에서 동률, 지원 요청이 먼저 접수됨 → 주 소속 우선. | NOT_RUN |
| DPT-08-VAL-D13 | [DPT-08-D-Q13](DPT-08-D_PRIORITY_AND_CONFLICTS.md#dpt-08-d-q13) | 설치 슬롯 1개에 두 유효 계획, 정책상 우열 없음 → 권한자에게 전달, ID 순 설치나 비용 단독 확정 금지. | NOT_RUN |
| DPT-08-VAL-D14 | [DPT-08-D-Q14](DPT-08-D_PRIORITY_AND_CONFLICTS.md#dpt-08-d-q14) | 비용 절감형에서 의무 점검 생략안이 가장 저렴함 → 후보에서 제외. | NOT_RUN |
| DPT-08-VAL-D15 | [DPT-08-D-Q15](DPT-08-D_PRIORITY_AND_CONFLICTS.md#dpt-08-d-q15) | 42건 중 35건 P2, 공급 부족 → 영향과 조정 수단 안내, 처리속도 보너스 없음. | NOT_RUN |
| DPT-08-VAL-D16 | [DPT-08-D-Q16](DPT-08-D_PRIORITY_AND_CONFLICTS.md#dpt-08-d-q16) | 하나의 결원으로 여러 업무가 중단되고 필수 공백 4 발생 → 긴급 대응·기본 정지와 원인 통합, 각 업무 이력 유지. | NOT_RUN |
| DPT-08-VAL-E01 | [DPT-08-E-Q01](DPT-08-E_COLLABORATION_AND_SUPPORT.md#dpt-08-e-q01) | 전산부 직원이 2주간 개통 준비 지원 → 주 소속 유지, 대상 부서 정원·존속 인원 증가 없음. | NOT_RUN |
| DPT-08-VAL-E02 | [DPT-08-E-Q02](DPT-08-E_COLLABORATION_AND_SUPPORT.md#dpt-08-e-q02) | 직접 수행자가 부서 이동 후 같은 업무의 독립 검토자로 지정됨 → 기존 수행 이력으로 독립성 재검증, 충돌 배정 제한. | NOT_RUN |
| DPT-08-VAL-E03 | [DPT-08-E-Q03](DPT-08-E_COLLABORATION_AND_SUPPORT.md#dpt-08-e-q03) | 경영기획부 총괄 사업의 시설 점검은 시설관리부 주관 → 개별 점검에 두 주 책임을 부여하지 않는다. | NOT_RUN |
| DPT-08-VAL-E04 | [DPT-08-E-Q04](DPT-08-E_COLLABORATION_AND_SUPPORT.md#dpt-08-e-q04) | 희망 직원이 이미 전담 중 → 희망만으로 전담을 취소하지 않고 대안 검토. | NOT_RUN |
| DPT-08-VAL-E05 | [DPT-08-E-Q05](DPT-08-E_COLLABORATION_AND_SUPPORT.md#dpt-08-e-q05) | 요청 위임이 없는 직원이 초안 제출 → 관리자 검토 가능, 공식 발송과 인력 확정 없음. | NOT_RUN |
| DPT-08-VAL-E06 | [DPT-08-E-Q06](DPT-08-E_COLLABORATION_AND_SUPPORT.md#dpt-08-e-q06) | 2명·3일·일 4시간 요청 → 24인시로 표시하되 실제 공급과 비용 미확정. | NOT_RUN |
| DPT-08-VAL-E07 | [DPT-08-E-Q07](DPT-08-E_COLLABORATION_AND_SUPPORT.md#dpt-08-e-q07) | 인력 제공 위임만 있고 추가 출장비 승인 필요 → 지출 승인 전 확정 대기. | NOT_RUN |
| DPT-08-VAL-E08 | [DPT-08-E-Q08](DPT-08-E_COLLABORATION_AND_SUPPORT.md#dpt-08-e-q08) | 지원 확정 후 아직 이동 중 → 수행시간과 인수 완료 실적이 자동 생성되지 않는다. | NOT_RUN |
| DPT-08-VAL-E09 | [DPT-08-E-Q09](DPT-08-E_COLLABORATION_AND_SUPPORT.md#dpt-08-e-q09) | 지원 시 제공 부서 필수 근무자 부족 → 사유와 함께 조정·거절 가능. | NOT_RUN |
| DPT-08-VAL-E10 | [DPT-08-E-Q10](DPT-08-E_COLLABORATION_AND_SUPPORT.md#dpt-08-e-q10) | 동시 5명 필요, 3명만 가능 → 인원 기준 60%여도 불가분 작업 미개시. | NOT_RUN |
| DPT-08-VAL-E11 | [DPT-08-E-Q11](DPT-08-E_COLLABORATION_AND_SUPPORT.md#dpt-08-e-q11) | 가용 3명, P1 2명과 분할 가능 P3 2명 경합 → P1에 2명, 조건 충족 시 P3에 1명, 부족 1명 표시. | NOT_RUN |
| DPT-08-VAL-E12 | [DPT-08-E-Q12](DPT-08-E_COLLABORATION_AND_SUPPORT.md#dpt-08-e-q12) | 주간 한도 60인시 중 58인시 사용, 추가 4인시 요청 → 4인시 전부 자동 확정 금지. | NOT_RUN |
| DPT-08-VAL-E13 | [DPT-08-E-Q13](DPT-08-E_COLLABORATION_AND_SUPPORT.md#dpt-08-e-q13) | 지원받는 관리자가 무관한 추가 업무 지시 → 승인된 범위 확인 후 변경 절차 필요. | NOT_RUN |
| DPT-08-VAL-E14 | [DPT-08-E-Q14](DPT-08-E_COLLABORATION_AND_SUPPORT.md#dpt-08-e-q14) | 주 소속 장애 발생, 지원 중인 업무가 인계 필수 → 요청만으로 이탈 금지, 대체·실제 인수 후 이동 검증. | NOT_RUN |
| DPT-08-VAL-E15 | [DPT-08-E-Q15](DPT-08-E_COLLABORATION_AND_SUPPORT.md#dpt-08-e-q15) | 동일 역할 지원을 이름만 바꿔 재요청 → 누적 이력 유지, 자동 무기한 연장 없음. | NOT_RUN |
| DPT-08-VAL-E16 | [DPT-08-E-Q16](DPT-08-E_COLLABORATION_AND_SUPPORT.md#dpt-08-e-q16) | 작업량 100 중 80 인정 후 기간 종료 → 지원 종료, 20 미완료와 원기한 유지, 후속 담당 검증. | NOT_RUN |
| DPT-08-VAL-F01 | [DPT-08-F-Q01](DPT-08-F_CONTRIBUTION_AND_OUTCOMES.md#dpt-08-f-q01) | 주관 1곳과 지원 3곳이 공동 완료 → 회사 최종 완료 1건, 4개 역할의 실제 근거 유지. | NOT_RUN |
| DPT-08-VAL-F02 | [DPT-08-F-Q02](DPT-08-F_CONTRIBUTION_AND_OUTCOMES.md#dpt-08-f-q02) | 60시간에 40건, 40시간에 60건을 동등 기준으로 인정 → 기여율 40%·60%. | NOT_RUN |
| DPT-08-VAL-F03 | [DPT-08-F-Q03](DPT-08-F_CONTRIBUTION_AND_OUTCOMES.md#dpt-08-f-q03) | 점검 15건과 검토 2시간에 환산 근거 없음 → 단일 합계나 임의 기여율 미산출. | NOT_RUN |
| DPT-08-VAL-F04 | [DPT-08-F-Q04](DPT-08-F_CONTRIBUTION_AND_OUTCOMES.md#dpt-08-f-q04) | 계획 50·30·20%, 실제 인정 30·45·25% → 후자를 실적으로 기록하고 계획은 비교용 보존. | NOT_RUN |
| DPT-08-VAL-F05 | [DPT-08-F-Q05](DPT-08-F_CONTRIBUTION_AND_OUTCOMES.md#dpt-08-f-q05) | 총괄 부서가 조율만 수행 → 조율 근거 인정, 직접 작업량 자동 배정 없음. | NOT_RUN |
| DPT-08-VAL-F06 | [DPT-08-F-Q06](DPT-08-F_CONTRIBUTION_AND_OUTCOMES.md#dpt-08-f-q06) | 2시간 자문 제공, 채택 여부 미확인 → 유효한 자문시간 기록, 해결 효과 보류. | NOT_RUN |
| DPT-08-VAL-F07 | [DPT-08-F-Q07](DPT-08-F_CONTRIBUTION_AND_OUTCOMES.md#dpt-08-f-q07) | 승인 6건, 보완 3건, 부적합 1건 모두 유효 → 검토 실적 10건, 승인 6건. | NOT_RUN |
| DPT-08-VAL-F08 | [DPT-08-F-Q08](DPT-08-F_CONTRIBUTION_AND_OUTCOMES.md#dpt-08-f-q08) | 점검 100건 중 내부 45+15, 외부 40 → 전체 100, 외부 작업량 40%, 내부 중 첫 조직 75%. | NOT_RUN |
| DPT-08-VAL-F09 | [DPT-08-F-Q09](DPT-08-F_CONTRIBUTION_AND_OUTCOMES.md#dpt-08-f-q09) | 목표 100에 35·21·14 인정 → 수행분 50·30·20%, 전체 70%, 미완료 30, 최종 완료 0건. | NOT_RUN |
| DPT-08-VAL-F10 | [DPT-08-F-Q10](DPT-08-F_CONTRIBUTION_AND_OUTCOMES.md#dpt-08-f-q10) | A 100 중 무효 20을 B가 전부 재수행 → 총 수행 120, 고유 유효량 100, 최종 기여 80·20. | NOT_RUN |
| DPT-08-VAL-F11 | [DPT-08-F-Q11](DPT-08-F_CONTRIBUTION_AND_OUTCOMES.md#dpt-08-f-q11) | 외부 납품 지연의 관리 책임이 불명확 → 계약 사실 기록, 참여율 비례 처벌이나 자동 징계 없음. | NOT_RUN |
| DPT-08-VAL-F12 | [DPT-08-F-Q12](DPT-08-F_CONTRIBUTION_AND_OUTCOMES.md#dpt-08-f-q12) | 긴급 지원 전부터 적체 존재 → 기존 지연과 지원 이후 영향 분리. | NOT_RUN |
| DPT-08-VAL-F13 | [DPT-08-F-Q13](DPT-08-F_CONTRIBUTION_AND_OUTCOMES.md#dpt-08-f-q13) | 필수 평가 조건 충족, 자체 80시간 +3·지원 20시간 +6 → 내부 산출 +3.6, 추가 가산 없음. | NOT_RUN |
| DPT-08-VAL-F14 | [DPT-08-F-Q14](DPT-08-F_CONTRIBUTION_AND_OUTCOMES.md#dpt-08-f-q14) | 직접 기여 60%와 40%, 승인된 공통 효과 +0.4 → 회사 반영 +0.4 한 번. | NOT_RUN |
| DPT-08-VAL-F15 | [DPT-08-F-Q15](DPT-08-F_CONTRIBUTION_AND_OUTCOMES.md#dpt-08-f-q15) | 지원 조직 기여 40%, 개인 수행 기록 없음 → 개인에게 40%나 성과급 자동 부여 금지. | NOT_RUN |
| DPT-08-VAL-F16 | [DPT-08-F-Q16](DPT-08-F_CONTRIBUTION_AND_OUTCOMES.md#dpt-08-f-q16) | 완료된 건을 분할 재등록 후 재로드 → 완료 중복 없음, 확인 오류만 원본에 정정으로 연결. | NOT_RUN |
| DPT-08-VAL-G01 | [DPT-08-G-Q01](DPT-08-G_COST_ALLOCATION_AND_SETTLEMENT.md#dpt-08-g-q01) | 사업과 부서에 같은 계약 100만 표시 → 회사 원가 100만, 두 보고액 합산 금지. | NOT_RUN |
| DPT-08-VAL-G02 | [DPT-08-G-Q02](DPT-08-G_COST_ALLOCATION_AND_SETTLEMENT.md#dpt-08-g-q02) | 신규 노선 투입 급여 → 인건비로 기록하고 사업 분석에도 연결, 사업비 추가 발생 없음. | NOT_RUN |
| DPT-08-VAL-G03 | [DPT-08-G-Q03](DPT-08-G_COST_ALLOCATION_AND_SETTLEMENT.md#dpt-08-g-q03) | 점검 인수 때 100만 발생, 이후 전액 지급 → 예약 해제, 비용 100만 유지, 채무 0, 현금 지출 100만. | NOT_RUN |
| DPT-08-VAL-G04 | [DPT-08-G-Q04](DPT-08-G_COST_ALLOCATION_AND_SETTLEMENT.md#dpt-08-g-q04) | 300만, 주 소속 120시간·지원 40시간 → 225만·75만, 회사 300만. | NOT_RUN |
| DPT-08-VAL-G05 | [DPT-08-G-Q05](DPT-08-G_COST_ALLOCATION_AND_SETTLEMENT.md#dpt-08-g-q05) | 시급 2만, 주 소속 360분·지원 120분 → 12만·4만, 합계 16만. | NOT_RUN |
| DPT-08-VAL-G06 | [DPT-08-G-Q06](DPT-08-G_COST_ALLOCATION_AND_SETTLEMENT.md#dpt-08-g-q06) | 400만, 계획 70 대 30, 실제 60 대 40 → 예상 280만·120만, 확정 240만·160만. | NOT_RUN |
| DPT-08-VAL-G07 | [DPT-08-G-Q07](DPT-08-G_COST_ALLOCATION_AND_SETTLEMENT.md#dpt-08-g-q07) | 두 직원 21시 50분~22시 10분 인계 → 경과 20분, 총 40인분, 야간 각 10분, 기존 근무 중첩분 기본급 중복 없음. | NOT_RUN |
| DPT-08-VAL-G08 | [DPT-08-G-Q08](DPT-08-G_COST_ALLOCATION_AND_SETTLEMENT.md#dpt-08-g-q08) | 월급 320만, 총 160시간 중 20시간 귀속 미상 → 40만 미배분, 총 160시간 자체가 불명확하면 임의 비례 확정 금지. | NOT_RUN |
| DPT-08-VAL-G09 | [DPT-08-G-Q09](DPT-08-G_COST_ALLOCATION_AND_SETTLEMENT.md#dpt-08-g-q09) | 기본급 귀속 225만·75만에 지원 업무 발생 수당 20만 → 225만·95만, 총 320만. | NOT_RUN |
| DPT-08-VAL-G10 | [DPT-08-G-Q10](DPT-08-G_COST_ALLOCATION_AND_SETTLEMENT.md#dpt-08-g-q10) | 기본시급 180, 유효 실제 대행 3시간이 두 번 기록됨 → 기존 10%에 따른 수당 54 한 번, 해당 조직 귀속. | NOT_RUN |
| DPT-08-VAL-G11 | [DPT-08-G-Q11](DPT-08-G_COST_ALLOCATION_AND_SETTLEMENT.md#dpt-08-g-q11) | 300만 중 지원 25%, 이전 없음 → 귀속 225만·75만, 집행 300만·0. 75만 이전 승인 시 집행도 225만·75만. | NOT_RUN |
| DPT-08-VAL-G12 | [DPT-08-G-Q12](DPT-08-G_COST_ALLOCATION_AND_SETTLEMENT.md#dpt-08-g-q12) | 수혜 잔액 0, 이전·추가비 없는 지원 → 잔액만으로 거절하지 않는다. 추가 수당 20만 예상 시 재원 검증. | NOT_RUN |
| DPT-08-VAL-G13 | [DPT-08-G-Q13](DPT-08-G_COST_ALLOCATION_AND_SETTLEMENT.md#dpt-08-g-q13) | 부서 자체 300만, 팀 100만·80만·120만 → 통합 600만, 회사에 900만으로 반영하지 않는다. | NOT_RUN |
| DPT-08-VAL-G14 | [DPT-08-G-Q14](DPT-08-G_COST_ALLOCATION_AND_SETTLEMENT.md#dpt-08-g-q14) | 100만, 사용 50·30·20시간 → 50만·30만·20만. 사용량이 모두 0이면 사용량 비율 산출 금지. | NOT_RUN |
| DPT-08-VAL-G15 | [DPT-08-G-Q15](DPT-08-G_COST_ALLOCATION_AND_SETTLEMENT.md#dpt-08-g-q15) | 계정별 계약 10개 중 6개와 4개 사용 → 확인된 사용 계정 기준 적용, 근거 없는 전사 자문료는 공통 유지. | NOT_RUN |
| DPT-08-VAL-G16 | [DPT-08-G-Q16](DPT-08-G_COST_ALLOCATION_AND_SETTLEMENT.md#dpt-08-g-q16) | 회계총무부가 개통 전산 외주 계약 행정만 담당 → 사업비와 담당 업무 연결, 회계총무부 자체 운영비로 전액 부과 금지. | NOT_RUN |
| DPT-08-VAL-G17 | [DPT-08-G-Q17](DPT-08-G_COST_ALLOCATION_AND_SETTLEMENT.md#dpt-08-g-q17) | 최소 단위 1, 100을 세 조직 균등 배분 → 동일 잔여 시 안정적 ID 순으로 34·33·33, 총 100. | NOT_RUN |
| DPT-08-VAL-G18 | [DPT-08-G-Q18](DPT-08-G_COST_ALLOCATION_AND_SETTLEMENT.md#dpt-08-g-q18) | 부서 1,500·4,000·2,000·1,000만, 공통 1,200만, 미배분 300만 → 총 1억, 미배분 재귀속 후도 동일. | NOT_RUN |

Agent-ID: AGT-PLN-0031
Task-ID: PLN-080
