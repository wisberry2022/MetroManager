# RIF-07 · 철도 사업에 따른 지역 변화 및 성장 영향

PLN-072 · AGT-PLN-0024 · 2026-12-10 KST · v1.0 · OWNER 승인 · 범용 POST-MVP

기준 main `8123499c013470f87066bcfe0b97afec05493f1b`. [공식 작업 티켓](../tasks/PLN-072_RIF07_RAILWAY_REGIONAL_GROWTH.md) · [제출 결과](../tasks/PLN-072_RESULT.md) · [OWNER 결정 120건](RIF-07_DECISION_INDEX.md) · [기대 검증 24건 NOT_RUN](RIF-07-I_INTEGRATION_REVIEW.md#expected-cases).

철도는 지역 성장률을 직접 높이는 시설이 아니다. 실제 이용 조건을 바꾸며 지역의 인구·경제·교통·생활 환경은 각자의 활동 조건과 수용력·시차에 따라 변할 수 있다. 실제 지역 변화, 사업의 추정 기여, 회사 수송·계약·정산은 각각 별도의 기록이다.

## 승인 상세

| 소모듈 | 신규 정책 |
|---|---:|
| [RIF-07-A · 기본 체계](RIF-07-A_FOUNDATION.md) | 8 |
| [RIF-07-B · 영향 발생 조건과 공간 범위](RIF-07-B_TRIGGERS_AND_SCOPE.md) | 12 |
| [RIF-07-C · 인구 변화 및 지역 간 이동](RIF-07-C_POPULATION_AND_MIGRATION.md) | 14 |
| [RIF-07-D · 경제 성장 및 경제 활동의 이전](RIF-07-D_ECONOMY_AND_RELOCATION.md) | 16 |
| [RIF-07-E · 교통 수요 및 지역 매력도](RIF-07-E_TRANSPORT_AND_ATTRACTIVENESS.md) | 16 |
| [RIF-07-F · 수용력·성장 한계·부정적 영향](RIF-07-F_CAPACITY_AND_LIMITS.md) | 18 |
| [RIF-07-G · 시차·지속·감쇠·회복](RIF-07-G_TIMING_PERSISTENCE_RECOVERY.md) | 18 |
| [RIF-07-H · 철도 기여도 및 비교 기준](RIF-07-H_ATTRIBUTION_AND_COMPARISON.md) | 18 |
| [RIF-07-I · 통합 검토 및 기대 검증](RIF-07-I_INTEGRATION_REVIEW.md) | 0 |
| 합계 · A~H 전부 B안, 보류 0건 | 120 |

## 통합 적용 경계

- 시설 소재·지리적 인접·통과·정차·이용 가능·사업 권한을 구분한다. 영향권은 실제 접근·활동 연결로 평가한다. 주거·경제 활동의 이전과 세계 전체 순증, 잠재 수요와 실현 이동·수송을 각각 대조한다.
- [RIF-06](RIF-06_UPDATE_AND_HISTORY.md)의 실제 효력, 파생 평가, 후속 변화, 공개 시점과 이력을 유지한다. 실제 상태는 해당 효력에 따라 한 번 반영하며 동일 시점의 반복 증폭은 허용하지 않는다.
- 실제 전후 변화와 미시행 기준선 대비 추정은 별개다. 공동·귀속 불가·산정 불가를 다룰 수 있으나 분석이 실제 상태나 정산을 바꾸지 않는다. 승인된 열람 범위를 유지한다.
- [REG-00 및 RIF-00~06](README.md)은 그대로 유지한다. 시나리오 채택·제품 구현·정량 평가 모델·가중치·초기값·UI·운영 및 회사 보상 연계는 별도다. 기존 MVP·C01·세이브, 코드·CI·등록부는 변경하지 않는다.

[후속 미결과 소관](RIF-07-I_INTEGRATION_REVIEW.md#open-questions) · [누적 정책](DECISIONS.md) · [의존성](DEPENDENCIES.md)
