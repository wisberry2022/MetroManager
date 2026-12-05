# EMP-08 · 정책과 기대 검증 사례 색인

2026-12-05 KST · 기획 AGT-PLN-0009 · PLN-046 · POST-MVP 기획 v1.0

[통합 명세](EMP-08_LABOR_RELATIONS.md) · [정책·검증 색인](EMP-08_DECISION_INDEX.md) · [작업 티켓](../tasks/PLN-046_EMPLOYEE_LABOR_RELATIONS.md) · [정적 검토 결과](../tasks/PLN-046_RESULT.md)

## OWNER 승인 정책 19건

| 정책 ID | 전역 ID | 정책 | OWNER 선택 | 명세 |
| --- | --- | --- | --- | --- |
| EMP-08-A-Q01 | EMP-DEC-0281 | 신규 회사의 최초 노조 상태 | A안 | [A](EMP-08-A_UNION_PETITION.md) |
| EMP-08-A-Q02 | EMP-DEC-0282 | 집계 대상과 유효한 요청 | A안 | [A](EMP-08-A_UNION_PETITION.md) |
| EMP-08-A-Q03 | EMP-DEC-0283 | 설치 안건 접수 | B안 | [A](EMP-08-A_UNION_PETITION.md) |
| EMP-08-B-Q01 | EMP-DEC-0284 | 접수 후 투표 일정 | B안 | [B](EMP-08-B_VOTING_AND_DISSOLUTION.md) |
| EMP-08-B-Q02 | EMP-DEC-0285 | 설치 투표의 선거인과 가결 | B안 | [B](EMP-08-B_VOTING_AND_DISSOLUTION.md) |
| EMP-08-B-Q03 | EMP-DEC-0286 | 노조 해산 | A안 | [B](EMP-08-B_VOTING_AND_DISSOLUTION.md) |
| EMP-08-B-Q04 | EMP-DEC-0287 | 상시 유지비 | A안 | [B](EMP-08-B_VOTING_AND_DISSOLUTION.md) |
| EMP-08-C-Q01 | EMP-DEC-0288 | 정기 교섭 일정과 개시 비용 | B안 | [C](EMP-08-C_COLLECTIVE_BARGAINING.md) |
| EMP-08-C-Q02 | EMP-DEC-0289 | 교섭 의제의 우선순위 | A안 | [C](EMP-08-C_COLLECTIVE_BARGAINING.md) |
| EMP-08-C-Q03 | EMP-DEC-0290 | 안건별 수락·부분 수락·거절 | B안 | [C](EMP-08-C_COLLECTIVE_BARGAINING.md) |
| EMP-08-C-Q04 | EMP-DEC-0291 | 공개와 검증된 이행 | B안 | [C](EMP-08-C_COLLECTIVE_BARGAINING.md) |
| EMP-08-D-Q01 | EMP-DEC-0292 | 시위 제안 자격과 근거 | B안 | [D](EMP-08-D_COLLECTIVE_ACTION.md) |
| EMP-08-D-Q02 | EMP-DEC-0293 | 파업 제안 시각과 회차별 참여 | B안 | [D](EMP-08-D_COLLECTIVE_ACTION.md) |
| EMP-08-D-Q03 | EMP-DEC-0294 | 출발편별 실제 결원 판정 | A안 | [D](EMP-08-D_COLLECTIVE_ACTION.md) |
| EMP-08-D-Q04 | EMP-DEC-0295 | 복귀와 분쟁 종료 | B안 | [D](EMP-08-D_COLLECTIVE_ACTION.md) |
| EMP-08-E-Q01 | EMP-DEC-0296 | 합의 후 행동과 잔여 의무 | B안 | [E](EMP-08-E_RESOLUTION_AND_IMPACT.md) |
| EMP-08-E-Q02 | EMP-DEC-0297 | 파업 참여자 해고의 경영 결정 | B안 | [E](EMP-08-E_RESOLUTION_AND_IMPACT.md) |
| EMP-08-E-Q03 | EMP-DEC-0298 | 행정기관의 중재 | A안 | [E](EMP-08-E_RESOLUTION_AND_IMPACT.md) |
| EMP-08-E-Q04 | EMP-DEC-0299 | 장기화와 회사 평가 입력 | B안 | [E](EMP-08-E_RESOLUTION_AND_IMPACT.md) |

## 기대 검증 사례 46건

A 7건, B 7건, C~F 각 8건이다. 아래 결과는 제품 테스트의 실행 기록과 구분한다.

| 검증 ID | 상황 | 기대 결과 | 명세 |
| --- | --- | --- | --- |
| EMP-08-A-V01 | 쉬움·극한에서 각각 신규 회사를 생성한다. | 각각 미설치·설치. 초기 만족도·평판 가감은 0. | [A](EMP-08-A_UNION_PETITION.md) |
| EMP-08-A-V02 | 기존 9명, 신규 직접고용 3명, 외부 4명. 기존 2명과 신규 1명이 요청한다. | N=12, H=3, T=3. 한 건 접수. | [A](EMP-08-A_UNION_PETITION.md) |
| EMP-08-A-V03 | 직원 한 명이 세 번, 다른 한 명이 한 번 요청한다. T=3이다. | H=2. 한 명 부족. | [A](EMP-08-A_UNION_PETITION.md) |
| EMP-08-A-V04 | 직접고용 41명 중 10명이 요청한다. | ⌈41/4⌉=11, 상한 적용 후 T=10. 접수. | [A](EMP-08-A_UNION_PETITION.md) |
| EMP-08-A-V05 | 직원 2명 전원이 요청한 뒤 1명이 입사한다. | 입사 직후 N=3, H=2. 세 번째 유효 요청에서 접수. | [A](EMP-08-A_UNION_PETITION.md) |
| EMP-08-A-V06 | 80명 중 10명이 요청해 접수한 뒤 1명 철회, 2명 추가. | 현재 H=11. 기존 접수 근거는 10명이며 열린 안건은 한 건. | [A](EMP-08-A_UNION_PETITION.md) |
| EMP-08-A-V07 | 임금이 체불되고 만족도가 매우 낮지만 실제 요청은 0건이다. | 설치 안건 0건. 체불 의무는 유지. | [A](EMP-08-A_UNION_PETITION.md) |
| EMP-08-B-V01 | 10일 09시 접수 후 경영진이 응답하지 않는다. | 12일 09시 자동 개시, 15일 09시 마감. 요청에서 이월한 표는 0. | [B](EMP-08-B_VOTING_AND_DISSOLUTION.md) |
| EMP-08-B-V02 | 고정 선거인 80명, 유효 39표 전부 찬성. | 참여 하한 40명 미달로 부결. | [B](EMP-08-B_VOTING_AND_DISSOLUTION.md) |
| EMP-08-B-V03 | 80명 중 40표가 유효하고 찬성이 각각 20표 또는 21표다. | 20표는 동률 부결, 21표는 설치. | [B](EMP-08-B_VOTING_AND_DISSOLUTION.md) |
| EMP-08-B-V04 | 개시 후 4명 입사, 기존 선거인 한 명이 반대에서 찬성으로 변경. | N=80 유지. 변경한 사람의 찬성 한 표만 반영. | [B](EMP-08-B_VOTING_AND_DISSOLUTION.md) |
| EMP-08-B-V05 | 극한 회사 선거인 80명의 해산 찬성 수가 53 또는 54다. | 53이면 존속, 54이면 해산. 기존 지급 의무는 보존. | [B](EMP-08-B_VOTING_AND_DISSOLUTION.md) |
| EMP-08-B-V06 | 마감 직후 저장을 다시 불러와 같은 투표를 마감한다. | 결과 한 건, 상태 전이 한 번. | [B](EMP-08-B_VOTING_AND_DISSOLUTION.md) |
| EMP-08-B-V07 | 설치 후 30일 동안 교섭·약정 집행이 없다. | 상시 노조 유지비 합계 0통화. | [B](EMP-08-B_VOTING_AND_DISSOLUTION.md) |
| EMP-08-C-V01 | 10일 09시 설치. 적격 안건 2건. | 40일 09시 교섭 개시, 47일 09시 마감. 비용 합계 12. | [C](EMP-08-C_COLLECTIVE_BARGAINING.md) |
| EMP-08-C-V02 | 예정일에 적격 안건 0건. | 비용 0. 경영진 무응답 기록도 0. | [C](EMP-08-C_COLLECTIVE_BARGAINING.md) |
| EMP-08-C-V03 | 확인된 체불 지지 2명, 식사 18명, 휴게실 12명. | 체불과 식사를 선정. 휴게실은 차기 재검토. | [C](EMP-08-C_COLLECTIVE_BARGAINING.md) |
| EMP-08-C-V04 | 식사 기존 6, 목표 8, 최대 30식/30일, 추가 여력 45. | 최대 60 필요. 15 부족하여 해당 제안 예약 0, 수정 가능. | [C](EMP-08-C_COLLECTIVE_BARGAINING.md) |
| EMP-08-C-V05 | 하한 7로 합의하고 최대 30식 중 실제 18식 모두 이행·공개. | 30 예약, 18 집행, 12 해제. 식사 수혜량 u=4×7/10=2.8. 기간 종료 후 공개 이행 사실 한 건. | [C](EMP-08-C_COLLECTIVE_BARGAINING.md) |
| EMP-08-C-V06 | 같은 합의에서 적격 이용 0식. | 예약 30 해제. 긍정·불이행 사실 0건. | [C](EMP-08-C_COLLECTIVE_BARGAINING.md) |
| EMP-08-C-V07 | 적격 안건에 7일간 응답 없이 같은 마감을 재처리. | 무응답 한 건. 추가 교섭비·합의·예약·자동 파업 0. | [C](EMP-08-C_COLLECTIVE_BARGAINING.md) |
| EMP-08-C-V08 | 교섭 중 노조가 해산되고 이전 약정의 지급분이 남았다. | 미체결 안건은 종료, 이전 지급 의무는 유지. | [C](EMP-08-C_COLLECTIVE_BARGAINING.md) |
| EMP-08-D-V01 | 식사 요구가 거절됐지만 제안자·참여자가 없다. | 행동·운행 손실 0. | [D](EMP-08-D_COLLECTIVE_ACTION.md) |
| EMP-08-D-V02 | 제안자 두 명 중 한 명의 연속 S가 −7.2, −6.9, −7.4다. | 두 명 모두 3회 기준을 충족하기 전에는 만족도 사유가 성립하지 않는다. | [D](EMP-08-D_COLLECTIVE_ACTION.md) |
| EMP-08-D-V03 | 동일 분쟁의 실제 시위 시작 후 47시간 59분과 48시간. | 전자는 일반 파업 제안 불가, 후자는 미해결일 때 가능. | [D](EMP-08-D_COLLECTIVE_ACTION.md) |
| EMP-08-D-V04 | 중대 체불 확인 24시간 시점에 잔액이 남거나 전액 시정됐다. | 미시정이면 직접 제안 가능, 전액 시정이면 해당 경로 종료. 자동 파업 0. | [D](EMP-08-D_COLLECTIVE_ACTION.md) |
| EMP-08-D-V05 | 동시 출발 6편, 참가자 4명 중 3자리가 중첩되고 적격 대체 1명. | 다른 제약이 없으면 4편 출발 가능, 2편 보류. 전원 비번이면 6편 가능. | [D](EMP-08-D_COLLECTIVE_ACTION.md) |
| EMP-08-D-V06 | 한 집합의 출발 6편 모두 필수 담당자가 이탈하고 대체자가 없다. | 해당 6편 보류. 다른 노선은 각 편의 인력으로 판정. | [D](EMP-08-D_COLLECTIVE_ACTION.md) |
| EMP-08-D-V07 | 10:10 참여 종료, 10:25 도착, 10:30 적격 배정. | 10:30부터 복귀. 이미 지난 편의 결과는 유지. | [D](EMP-08-D_COLLECTIVE_ACTION.md) |
| EMP-08-D-V08 | 동일 참여 의사와 회차 마감을 반복 처리한다. | 사람·회차당 한 번 집계, 중복 이탈·종료 없음. | [D](EMP-08-D_COLLECTIVE_ACTION.md) |
| EMP-08-E-V01 | 10:00 합의, 적격 재배정 10:30. 10:15 출발편에 실제 지연이 있었다. | 행동 종료 후에도 10:15 지연은 보존. 재배정 이후 가용. | [E](EMP-08-E_RESOLUTION_AND_IMPACT.md) |
| EMP-08-E-V02 | 기존 체불 50 중 30 지급 후 판정. | 잔액 20만 명령. 기존 채무와 중복 부과하지 않는다. | [E](EMP-08-E_RESOLUTION_AND_IMPACT.md) |
| EMP-08-E-V03 | 한 결정으로 확인된 참가자 3명 해고. 당시 외부 비공개, 이후 공개. | 고용 종료 3건, 내부 공통 원천 1건. 외부 부정 사실 0→1건. | [E](EMP-08-E_RESOLUTION_AND_IMPACT.md) |
| EMP-08-E-V04 | 설치 지지만 하고 파업에 참여하지 않은 재직자. | 파업 참여자 해고 대상 0명. | [E](EMP-08-E_RESOLUTION_AND_IMPACT.md) |
| EMP-08-E-V05 | 사철이 시청에 신청한 뒤 고용노동부에 완비 접수. | 시청 경로 불가. 적격 접수+48시간에 잔여 쟁점 한 번 판정. | [E](EMP-08-E_RESOLUTION_AND_IMPACT.md) |
| EMP-08-E-V06 | 중재 대기 중 남은 체불 20을 전액 지급. 다른 쟁점 없음. | 잔여 청구 0, 중복 명령 0. | [E](EMP-08-E_RESOLUTION_AND_IMPACT.md) |
| EMP-08-E-V07 | 48시간 경과. 두 완료 구간의 실제 피해 편수가 (2,0) 또는 (1,1). | 각각 총 2편. 장기화 신호는 각각 0건과 1건. | [E](EMP-08-E_RESOLUTION_AND_IMPACT.md) |
| EMP-08-E-V08 | 장기화 사건의 세 번째 완료 구간에서 결행 1편 추가. | 피해 편수만 증가. 장기화 신호는 누적 한 건. | [E](EMP-08-E_RESOLUTION_AND_IMPACT.md) |
| EMP-08-F-V01 | 직접고용 N=80, 요청 H=10. 개시 후 (유효표,찬성표)가 (39,39), (40,20), (40,21). | T=10으로 접수. 각 독립 투표의 마감 결과는 정족수 미달, 동률 부결, 설치. | [F](EMP-08-F_INTEGRATION_REVIEW.md) |
| EMP-08-F-V02 | 10일 09시 청원 접수, 경영진 미응답. 설치 투표 가결, 첫 교섭 적격 의제 존재. | 12일 09시 자동 투표, 15일 09시 설치, 45일 09시 교섭, 52일 09시 응답 마감. | [F](EMP-08-F_INTEGRATION_REVIEW.md) |
| EMP-08-F-V03 | 30식, 기존 6·목표 8·하한 7, 추가 여력 45. 적격 배식 18식. | 전체 수락에 15 부족. 부분 수락 예약 30, 집행 18, 해제 12. 교섭비 12 별도. | [F](EMP-08-F_INTEGRATION_REVIEW.md) |
| EMP-08-F-V04 | 중대 체불 50 중 30 지급 후 신청·명령. | 잔액 20. 신청·명령으로 채무나 시정 기산점을 새로 만들지 않는다. | [F](EMP-08-F_INTEGRATION_REVIEW.md) |
| EMP-08-F-V05 | 파업 제안에 1명만 참여. 별도 회차 4명 참여, 6편 중 3자리 중첩·대체 1명. | 첫 회차 개시 불가. 두 번째는 4편 출발 가능, 2편 보류. | [F](EMP-08-F_INTEGRATION_REVIEW.md) |
| EMP-08-F-V06 | 10:00 합의, 10:25 현장 도착, 10:30 배정, 교대 종료 12:00. | 10:30부터 90분 가용. 앞선 운행 결과는 보존. | [F](EMP-08-F_INTEGRATION_REVIEW.md) |
| EMP-08-F-V07 | 실제 파업 참가자 3명을 별도 결정으로 해고하고 외부에 공개. 설치 투표만 한 직원도 재직 중. | 고용 종료 3건, 공개 사회적 책임 부정 사실 1건. 투표만 한 직원은 대상 밖. 정산과 인력 공백은 유지. | [F](EMP-08-F_INTEGRATION_REVIEW.md) |
| EMP-08-F-V08 | 48시간에 실제 피해 (2,0)과 (1,1)을 비교. 일시 보류 후 정시 출발편도 존재. | 두 사례 모두 실제 피해 2편. 장기화 신호 0건과 1건. 정시 출발편 기여 0. | [F](EMP-08-F_INTEGRATION_REVIEW.md) |
