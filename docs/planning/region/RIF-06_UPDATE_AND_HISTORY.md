# RIF-06 · 지역 상태·정보 갱신 및 이력

- 버전 v1.0 · OWNER 승인 · 범용 POST-MVP · PLN-070 · AGT-PLN-0023 · 2026-12-08 KST.
- 기준 main `db9b9040639a9c62eef9bd1d245d3277b4eb7faa`. [공식 작업 티켓](../tasks/PLN-070_RIF06_UPDATE_AND_HISTORY.md) · [결과](../tasks/PLN-070_RESULT.md).
- [OWNER 결정 색인](RIF-06_DECISION_INDEX.md) · [기대 검증 56건 NOT_RUN](RIF-06-H_INTEGRATION_REVIEW.md#expected-cases) · [후속 미결 24개 OPEN](RIF-06-H_INTEGRATION_REVIEW.md#open-questions).

지역은 해금 전에도 하나의 게임 세계 안에서 상태를 유지하고 변한다. 실제 상태의 갱신과 통계 생산·공개·회사 확보·사용은 따로 진행한다. 상세도, 사업 권한, 정보 접근을 묶지 않는다.

## 승인 상세

| 모듈 | 정책 | 범위 |
|---|---:|---|
| [RIF-06-A · 갱신 기본 구조](RIF-06-A_UPDATE_FOUNDATION.md) | 8 | 전국 상태, 게임 시간, 원본 연속성 및 시나리오 적용의 분리 |
| [RIF-06-B · 지역 활성화 수준](RIF-06-B_ACTIVATION_LEVELS.md) | 12 | L0~L2, 전환과 실제 상호작용 |
| [RIF-06-C · 지표별 정기 갱신 주기](RIF-06-C_UPDATE_FREQUENCY.md) | 14 | 공통 게임 달력, 지표별 실제 상태·파생 지표 주기 |
| [RIF-06-D · 사건 기반 갱신](RIF-06-D_EVENT_UPDATES.md) | 14 | E0~E2, 실제 효력·영향 범위·회복·중복 방지 |
| [RIF-06-E · 정보 시점과 공개 시차](RIF-06-E_INFORMATION_TIMING.md) | 16 | T0~T4, 자료 유형·공개 시차·회사 조사와 정보 권한 |
| [RIF-06-F · 지역 이력 보존](RIF-06-F_HISTORY_RETENTION.md) | 16 | H0~H2, 보존 기간·집계·보호 및 당시 기준 |
| [RIF-06-G · 갱신 순서와 영향 경로](RIF-06-G_UPDATE_SEQUENCE.md) | 18 | S0~S7, 귀속 기간·영향 경로·실패와 연속성 |
| [RIF-06-H · 통합 정합성 검토](RIF-06-H_INTEGRATION_REVIEW.md) | 0 | 정적 검토 및 제품 기대 사례·후속 미결 |
| 전체 | 98 | A~G 전부 B안. 결정 보류 0건. |

## 적용 경계

- [REG-00 및 RIF-00~05](README.md)는 그대로 유지한다. 개별 지표·시설·운영·회사 정산의 실제값은 소관 정본을 참조한다.
- L은 갱신 상세도, E는 사건에 대한 효과 유형, T는 정보 시점, H는 보존 의무, S는 논리적 진행 순서다. 하나의 구분을 다른 구분의 자동 결정으로 사용하지 않는다.
- 실제 효력은 정기 통계나 공개를 기다리지 않는다. 새 효과는 배정된 게임 기간에 한 번만 적용하고 파생 영향은 승인된 범위와 다음 시점에서만 이어 간다.
- 이전 버전과 유효 이력의 출처·당시 경계·정의를 보존한다. 해금·하향·저장·정정은 상태 재생성이나 기발생 효과 재실행의 이유가 되지 않는다.
- 시나리오 채택, 적용 도시·사업·UI·구현·스케줄러·계수·장기 검증·릴리스 및 기존 MVP·C01·세이브 변경은 이 게시의 범위가 아니다.
