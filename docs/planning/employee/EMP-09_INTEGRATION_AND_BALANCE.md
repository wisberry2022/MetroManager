# EMP-09 · 직원 시스템 통합과 장기 밸런스 v1.0

2026-12-05 KST · 기획 AGT-PLN-0009 · PLN-047 · POST-MVP v1.0 · 기준 main `0d2db8465c21e70df5e051e362a25676f15f31bb`

OWNER가 A~E 정책 16건을 승인했다. F 통합 검토를 거쳐 티켓·명세·색인, 커밋·푸시, PR·CI 및 필수 검사·리뷰 요건 충족 후 main squash 병합의 공식 게시 승인을 받았다.

| 세부 명세 | 정책 | 기대 사례 | OWNER 선택 순서 |
| --- | --- | --- | --- |
| [EMP-09-A · 시나리오 적용과 세이브 전환](EMP-09-A_SCENARIO_TRANSITION.md) | 3 | 6 | B · A · A |
| [EMP-09-B · 동시 사건·복구와 보고 정정](EMP-09-B_EVENT_RECOVERY.md) | 3 | 8 | B · A · B |
| [EMP-09-C · NPC의 집단행동 제안·참여](EMP-09-C_NPC_COLLECTIVE_ACTION.md) | 3 | 7 | A · B · B |
| [EMP-09-D · 노사 사건의 만족도·회사 평가 연계](EMP-09-D_LABOR_IMPACT.md) | 3 | 8 | B · B · A |
| [EMP-09-E · 장기 밸런스 검증과 관리 알림](EMP-09-E_LONG_TERM_BALANCE.md) | 4 | 8 | B · B · A · B |
| [EMP-09-F · 통합 정합성 검토](EMP-09-F_INTEGRATION_REVIEW.md) | 0 | 12 | 통합 검토 |

[정책·검증 색인](EMP-09_DECISION_INDEX.md) · [PLN 티켓](../tasks/PLN-047_EMPLOYEE_INTEGRATION_AND_BALANCE.md) · [검토 결과](../tasks/PLN-047_RESULT.md)

## 적용과 검증

신규 기능은 시나리오가 승인한 묶음에 대해서만 적용한다. 기존 저장에서는 전환 확인 다음 게임일 자정부터 새 건에 적용하며 진행 건과 이미 발생한 의무의 근거를 보존한다. 같은 시각의 충돌이나 재접속에서도 기존 사건의 접수 순서·완료 효과·난수 판정 결과를 추적한다.

직원 경험, 회사의 공개 결정, 여객의 실제 여정은 서로 다른 원천과 시각으로 평가한다. 승인률·기한·상한은 명세의 설정값이다. 사례의 가상 회사 인원·식수·예산과 독립 확률 가정은 검산 입력이다. E의 30·90·360일은 검증 관찰점이며 E-Q04는 실제 알림 정책이다. 내부 점수와 확률은 기획·검증용 정밀값이다.

## EMP-08 미결 처리

| EMP-08 이월 항목 | EMP-09에서 결정한 내용 |
| --- | --- |
| NPC의 제안·참여 의사 생성 | [C-Q01~03](EMP-09-C_NPC_COLLECTIVE_ACTION.md)에서 자격 충족 시점과 24시간 기회, 주체별 제안 확률 및 개인의 회차별 참여를 결정했다. 회사의 무조건부 파업 빈도는 제품 검증에서 측정한다. |
| 노사 사건의 점수 환산 | [D-Q01~03](EMP-09-D_LABOR_IMPACT.md)에서 인지 직원의 처우 상한, 적격 공개 결정의 사회적 책임 사례, 실제 여정 결과의 신뢰 사유 연결을 결정했다. 세 평가의 효력 시각과 표본은 각각 추적한다. |

## 적용 준비 및 제품 검증

시나리오별 기능 묶음의 실제 채택과 인피니트 설정 항목은 개별 적용 결정에 남는다. 기존 세이브 전환·부분 복구 실험, 360게임일 플레이, 실제 이탈·제안·파업·결행 빈도, 소규모 회사의 평판 민감도, 대규모 처리 성능과 알림 사용성은 제품 검증 범위다. [EMP-00 적용 경계](EMP-00_FOUNDATION.md) · [EMP-04 장기 위험](EMP-04-F_INTEGRATION_REVIEW.md) · [EMP-05 이탈 기준](EMP-05-D_RENEWAL_AND_RETIREMENT.md) · [EMP-07 복지 비용](EMP-07-A_CAFETERIA.md) · [EMP-08 사건](EMP-08_LABOR_RELATIONS.md) · [회사 평가 기준](../company-state/README.md)
