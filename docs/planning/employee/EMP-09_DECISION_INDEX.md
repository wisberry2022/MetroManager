# EMP-09 · 정책·검증 색인

2026-12-05 KST · 기획 AGT-PLN-0009 · PLN-047 · POST-MVP v1.0

[통합 명세](EMP-09_INTEGRATION_AND_BALANCE.md) · [PLN 티켓](../tasks/PLN-047_EMPLOYEE_INTEGRATION_AND_BALANCE.md) · [검토 결과](../tasks/PLN-047_RESULT.md)

## OWNER 승인 정책 16건

| 정책 ID | 전역 ID | 정책 | OWNER 선택 | 명세 |
| --- | --- | --- | --- | --- |
| EMP-09-A-Q01 | EMP-DEC-0300 | 기능 묶음별 도입 | B안 | [A](EMP-09-A_SCENARIO_TRANSITION.md) |
| EMP-09-A-Q02 | EMP-DEC-0301 | 기존 세이브의 전환 시각 | A안 | [A](EMP-09-A_SCENARIO_TRANSITION.md) |
| EMP-09-A-Q03 | EMP-DEC-0302 | 진행 중인 건의 승계 | A안 | [A](EMP-09-A_SCENARIO_TRANSITION.md) |
| EMP-09-B-Q01 | EMP-DEC-0303 | 동순위 선택 지출의 경합 | B안 | [B](EMP-09-B_EVENT_RECOVERY.md) |
| EMP-09-B-Q02 | EMP-DEC-0304 | 확인된 효과부터 복구 | A안 | [B](EMP-09-B_EVENT_RECOVERY.md) |
| EMP-09-B-Q03 | EMP-DEC-0305 | 마감 후 정정본 | B안 | [B](EMP-09-B_EVENT_RECOVERY.md) |
| EMP-09-C-Q01 | EMP-DEC-0306 | 제안 기회와 유효기간 | A안 | [C](EMP-09-C_NPC_COLLECTIVE_ACTION.md) |
| EMP-09-C-Q02 | EMP-DEC-0307 | 기회당 제안 의사 | B안 | [C](EMP-09-C_NPC_COLLECTIVE_ACTION.md) |
| EMP-09-C-Q03 | EMP-DEC-0308 | 회차별 개인 참여 | B안 | [C](EMP-09-C_NPC_COLLECTIVE_ACTION.md) |
| EMP-09-D-Q01 | EMP-DEC-0309 | 해고 결정을 인지한 직원의 처우 | B안 | [D](EMP-09-D_LABOR_IMPACT.md) |
| EMP-09-D-Q02 | EMP-DEC-0310 | 공개된 노사 사례의 사회적 책임 평가 | B안 | [D](EMP-09-D_LABOR_IMPACT.md) |
| EMP-09-D-Q03 | EMP-DEC-0311 | 이용자 신뢰의 원인 연결 | A안 | [D](EMP-09-D_LABOR_IMPACT.md) |
| EMP-09-E-Q01 | EMP-DEC-0312 | 장기 이탈 추적 | B안 | [E](EMP-09-E_LONG_TERM_BALANCE.md) |
| EMP-09-E-Q02 | EMP-DEC-0313 | 복지 경제 효율 | B안 | [E](EMP-09-E_LONG_TERM_BALANCE.md) |
| EMP-09-E-Q03 | EMP-DEC-0314 | 규모별 민감도 | A안 | [E](EMP-09-E_LONG_TERM_BALANCE.md) |
| EMP-09-E-Q04 | EMP-DEC-0315 | 처리할 일의 통지 | B안 | [E](EMP-09-E_LONG_TERM_BALANCE.md) |

## 기대 검증 사례 49건

A~F 순서로 6·8·7·8·8·12건이다. 기대 결과와 정적 계산을 기록한다. 제품 테스트의 실행 상태는 PLN-047 결과를 따른다.

| 검증 ID | 상황 | 기대 결과 | 세부 명세 |
| --- | --- | --- | --- |
| EMP-09-A-V01 | 확장 승인 없이 C01 기존 세이브를 연다. | 신규 묶음 0개. 직접고용 6명과 기존 채용·임금 규칙 유지. | [A](EMP-09-A_SCENARIO_TRANSITION.md) |
| EMP-09-A-V02 | 가상 시나리오 세 묶음 중 두 묶음만 승인·선행조건 충족. | 두 묶음 적용, 나머지 묶음의 보류 사유 표시. | [A](EMP-09-A_SCENARIO_TRANSITION.md) |
| EMP-09-A-V03 | 12일 15:20 확인 후 18:00에 다시 접속. | 효력은 13일 00:00, 전환 한 번. | [A](EMP-09-A_SCENARIO_TRANSITION.md) |
| EMP-09-A-V04 | 12일 23:59 또는 13일 00:00에 확인. | 각각 13일 00:00 및 14일 00:00에 효력 발생. | [A](EMP-09-A_SCENARIO_TRANSITION.md) |
| EMP-09-A-V05 | 전환 전 열린 공고 3건, 전환 후 새 공고 2건. | 종전 규칙 3건·신규 규칙 2건, 지급 완료 비용 재청구 0건. | [A](EMP-09-A_SCENARIO_TRANSITION.md) |
| EMP-09-A-V06 | 체불 50 중 30 지급 후 전환. | 잔액 20, 원래 지급기한 유지. 전환으로 추가 채무 0. | [A](EMP-09-A_SCENARIO_TRANSITION.md) |
| EMP-09-B-V01 | 종전 투표 마감과 새 기능 전환이 13일 00:00에 겹친다. | 종전 투표를 한 번 마감. 23:59 표 포함, 마감 시각 표 제외. | [B](EMP-09-B_EVENT_RECOVERY.md) |
| EMP-09-B-V02 | 동순위 요청 각 6, 여력 10. 재접속 후 화면 순서 역전. | 먼저 접수한 동부 6 예약. 서부는 2 부족, 여력 4. | [B](EMP-09-B_EVENT_RECOVERY.md) |
| EMP-09-B-V03 | 각 6인 두 요청에 회사별 여력 5·6·12. | 예약 0·1·2건, 여력 5·0·0. | [B](EMP-09-B_EVENT_RECOVERY.md) |
| EMP-09-B-V04 | 체불 50 중 30 송금 완료, 직원 내역 누락 후 세 번 재접속. | 내역 한 건 복구. 추가 송금 0, 체불 잔액 20. | [B](EMP-09-B_EVENT_RECOVERY.md) |
| EMP-09-B-V05 | 같은 시각·금액으로 서로 다른 직원 두 명에게 실제 지급. | 서로 다른 지급 두 건 보존. 같은 지급의 사본만 제외. | [B](EMP-09-B_EVENT_RECOVERY.md) |
| EMP-09-B-V06 | 12일 23:50 지급을 13일 09:00에 확인. | 12일 원본 50과 정정 잔액 20 연결. 추가 현금 지출 0. | [B](EMP-09-B_EVENT_RECOVERY.md) |
| EMP-09-B-V07 | 실제 지급 자체가 13일 09:00에 발생. | 12일 마감 50 유지, 13일 현재 잔액 20. | [B](EMP-09-B_EVENT_RECOVERY.md) |
| EMP-09-B-V08 | 지급 요청만 있고 송금 완료 여부 불명. | 확인 보류, 자동 재송금·완납 표시 모두 0. | [B](EMP-09-B_EVENT_RECOVERY.md) |
| EMP-09-C-V01 | 중대 위반 미시정 23시간 59분, 일반 파업 경로도 미충족. | 직접 제안 판정 0회. 24시간에 미시정이면 첫 기회. | [C](EMP-09-C_NPC_COLLECTIVE_ACTION.md) |
| EMP-09-C-V02 | 10일 09:00 첫 제안 실패 후 세 번 재접속. | 재추첨 없음. 계속 미해결이면 다음 기회 11일 09:00. | [C](EMP-09-C_NPC_COLLECTIVE_ACTION.md) |
| EMP-09-C-V03 | 비노조 회사의 다른 직원 두 명이 하루 차이로 한 명씩 제안. | 같은 기회에 2명이 모이지 않아 공동 제안 0건. | [C](EMP-09-C_NPC_COLLECTIVE_ACTION.md) |
| EMP-09-C-V04 | 중대 위반 제안에 노조가 성공하고 참여 의사는 1명. | 제안 1건, 행동 개시 0건. | [C](EMP-09-C_NPC_COLLECTIVE_ACTION.md) |
| EMP-09-C-V05 | 파업 적격자 4명 모두 직접 피해, 성격 보정 0. | 개인 30%, 기대 1.2명, 접수 후 최소 2명 확률 34.83%. | [C](EMP-09-C_NPC_COLLECTIVE_ACTION.md) |
| EMP-09-C-V06 | 대범함·직접 피해 직원이 파업 첫 교대 참여 후 다음 교대도 적격. | 첫 기회 35%, 다음 교대 새 판정 30%. 참여 이월 없음. | [C](EMP-09-C_NPC_COLLECTIVE_ACTION.md) |
| EMP-09-C-V07 | 참여자 2명으로 행동 개시, 출발 업무와 이탈 시간 중첩 없음. | 행동 1건, 귀속 출발 보류 0편. | [C](EMP-09-C_NPC_COLLECTIVE_ACTION.md) |
| EMP-09-D-V01 | 한 결정으로 3명 해고. 네 만족도 영역 +4인 재직 직원이 인지, 외부 비공개. | 개인 S +4.0→+3.0, 공개 부정 표본 0건. | [D](EMP-09-D_LABOR_IMPACT.md) |
| EMP-09-D-V02 | 체불 T=−5인 직원이 같은 공지 재열람. | T=−5 유지. 기간 연장·중첩 감점 0. | [D](EMP-09-D_LABOR_IMPACT.md) |
| EMP-09-D-V03 | 10일 09:00 인지, 다른 변화 없음. | 17일 08:59까지 상한, 09:00부터 종전 산식. | [D](EMP-09-D_LABOR_IMPACT.md) |
| EMP-09-D-V04 | 정상 공사 안내 9건, 3명 해고 결정 한 건 최초 공개. | 부정 표본 1건, 사회적 책임 9.0. 재보도 추가 0. | [D](EMP-09-D_LABOR_IMPACT.md) |
| EMP-09-D-V05 | 공개 식사 합의의 적격 이용 0건 / 별도 합의 실제 18식 모두 이행 확인. | 전자는 표본 0건, 후자는 긍정 표본 1건. | [D](EMP-09-D_LABOR_IMPACT.md) |
| EMP-09-D-V06 | 결행편의 승객 두 명이 대체편으로 목적지 도착. | 두 여정 완료. 결행은 운행 기록에 보존. | [D](EMP-09-D_LABOR_IMPACT.md) |
| EMP-09-D-V07 | 확정 100여정 중 98완료, 장기화 신호 발생. | 이용자 신뢰 8.0, 장기화 추가 감점 0. | [D](EMP-09-D_LABOR_IMPACT.md) |
| EMP-09-D-V08 | 다음 날 같은 공개 부정 사실의 중복 입력 발견. | 원본에 정정본 연결, 같은 사건 한 건만 산입. | [D](EMP-09-D_LABOR_IMPACT.md) |
| EMP-09-E-V01 | 입사 후 29·30일, S=0. | 누적 의사 확률 0%·0.50%. 조회로 판정 추가 없음. | [E](EMP-09-E_LONG_TERM_BALANCE.md) |
| EMP-09-E-V02 | S=0, 다른 종료 없이 360일 추적. | 최대 12기회, 누적 5.84%. 실제 고용 종료 별도. | [E](EMP-09-E_LONG_TERM_BALANCE.md) |
| EMP-09-E-V03 | 적격 방문 12명, 직원 부담 4, 준비 10식과 15식. | 비용 100·142, 미배식 2·0명, 잔여 0·3식. | [E](EMP-09-E_LONG_TERM_BALANCE.md) |
| EMP-09-E-V04 | 10식 준비 후 방문과 배식 0 확인. | 140통화 지출, 건당 비용 산출 불가, 잔여 10식. | [E](EMP-09-E_LONG_TERM_BALANCE.md) |
| EMP-09-E-V05 | 제안 접수 후 적격 4명 또는 20명, 모두 p=30%. | 최소 인원 충족 확률 34.83%·99.24%. 확률로 결행을 생성하지 않음. | [E](EMP-09-E_LONG_TERM_BALANCE.md) |
| EMP-09-E-V06 | 같은 공개 부정 1건, 정상 안내 1건과 9건. | 사회적 책임 5.0·9.0, 양쪽 부정 결정은 한 건. | [E](EMP-09-E_LONG_TERM_BALANCE.md) |
| EMP-09-E-V07 | 유효 상대 한 명 −4, 경험 없는 직원 세 명 추가. | 팀원 만족도 −4.0. 실제 유효 경험만 평균에 포함. | [E](EMP-09-E_LONG_TERM_BALANCE.md) |
| EMP-09-E-V08 | 일반 권장 12건·긴급 결정 1건 후 재접속. | 긴급 1건, 일일 요약 1건. 상세 권장 12건 유지, 중복 통지 0. | [E](EMP-09-E_LONG_TERM_BALANCE.md) |
| EMP-09-F-V01 | 12일 15:20 전환 확인, 종전 투표 마감도 13일 00:00. | 520게임분 뒤 전환. 종전 투표 한 번 마감, 23:59 표 포함·00:00 표 제외. | [F](EMP-09-F_INTEGRATION_REVIEW.md) |
| EMP-09-F-V02 | 체불 50 중 30을 12일 23:50에 실제 지급. 전환 후 13일 09:00 근거 복구. | 잔액 20, 재송금 0. 당시 보고에 정정본 연결. 실제 지급이 13일이면 12일 잔액 50 유지. | [F](EMP-09-F_INTEGRATION_REVIEW.md) |
| EMP-09-F-V03 | 기존 의무·예약 보호 후 여력 10, 동순위 각 6인 두 요청, 재접속. | 먼저 접수한 한 건 6 예약, 여력 4, 다음 요청 2 부족, 추가 예약 없음. | [F](EMP-09-F_INTEGRATION_REVIEW.md) |
| EMP-09-F-V04 | 중대 위반 24시간 미시정 노조 회사, 제안률 35%, 네 직원의 회차별 독립 참여율 30%. | 접수 후 최소 인원 확률 34.83%. 두 단계도 독립인 가상 사례의 제안부터 개시까지 12.19%. | [F](EMP-09-F_INTEGRATION_REVIEW.md) |
| EMP-09-F-V05 | 참가자 4명 중 동시 출발 6편의 필수 업무 중첩 3명, 적격 대체 1명. | 다른 제약이 없으면 4편 가능·2편 보류. 출발 전 복구돼 정시에 운행한 편은 실제 피해에서 제외. | [F](EMP-09-F_INTEGRATION_REVIEW.md) |
| EMP-09-F-V06 | 한 결정으로 세 명 해고, 4개 영역 +4인 재직 직원이 인지 후 외부 공개. | 인지 후 S=+3.0. 공개 전 외부 사례 0. 정상 안내 9건이면 공개 후 부정 1건과 평판 9.0. | [F](EMP-09-F_INTEGRATION_REVIEW.md) |
| EMP-09-F-V07 | 파업 결행 후 일부 대체편 이용. 확정 여정 100건 중 원목적지 완료 98건. | 신뢰 8.0. 대체 완료도 포함, 결행·장기화 추가 감점 0. | [F](EMP-09-F_INTEGRATION_REVIEW.md) |
| EMP-09-F-V08 | 입사일부터 S=0, 독립 판정과 다른 고용 종료 없음, 30·90·360일. | 누적 의사 확률 0.50%·1.49%·5.84%. 실제 종료는 별도 추적. | [F](EMP-09-F_INTEGRATION_REVIEW.md) |
| EMP-09-F-V09 | 두 식사 회차에서 비용·배식 100/10과 142/12, 첫 회차 미수혜 2명. | 기간 단가 242/22=11.00통화/식. 미배식 인원 보존. | [F](EMP-09-F_INTEGRATION_REVIEW.md) |
| EMP-09-F-V10 | 공개 부정 1건과 정상 사례 1건·9건 비교. 유효 상대 −4 한 명인 직원에게 무경험 동료 3명 추가. | 평판 5.0·9.0. 팀원 만족도 −4.0 유지. 직원 머릿수를 두 지표의 분모로 쓰지 않는다. | [F](EMP-09-F_INTEGRATION_REVIEW.md) |
| EMP-09-F-V11 | 일반 재평가 권장 12건, 다음 요약 전 기한 종료 결정 1건 후 재접속. | 즉시 1건과 요약 1건, 상세 12건. 중복 통지와 강제 재평가 없음. | [F](EMP-09-F_INTEGRATION_REVIEW.md) |
| EMP-09-F-V12 | 기존 C01 저장을 열고 시나리오 확장 승인은 없음. | 신규 묶음 0개. 기존 채용·임금·운행 규칙 유지. 현재 평가·과거 기록의 자동 변경 없음. | [F](EMP-09-F_INTEGRATION_REVIEW.md) |
