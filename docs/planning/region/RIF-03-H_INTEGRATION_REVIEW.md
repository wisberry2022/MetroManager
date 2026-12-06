# RIF-03-H · 통합 정합성 검토

v1.0 · PLN-063 · AGT-PLN-0016 · 2026-12-06 KST · 범용 POST-MVP · 승인 정책 90건 대조 · 신규 정책 0건 · 제품 검증 NOT_RUN

[통합 명세](RIF-03_TRANSPORT.md) · [결정 색인](RIF-03_DECISION_INDEX.md) · [통합 검토](RIF-03-H_INTEGRATION_REVIEW.md) · [티켓](../tasks/PLN-063_RIF03_TRANSPORT.md) · [결과](../tasks/PLN-063_RESULT.md)

## 선행 정본 대조

기준 main은 `899ba3f16c15ee904fe540b1d43c979f2b7562ce`다. 대화에서 승인된 A~G와 아래 선행 정본의 정책 경계를 문서 수준에서 비교했다. 확인 범위에서 명시적 정책 충돌은 발견되지 않았다. 산식·데이터·연산 순서의 구현 정합성 또는 제품 시험을 완료했다는 뜻은 아니다.

| 선행 근거 | 대조 결과 |
|---|---|
| [REG-00](REG-00_FOUNDATION.md) | 실제 연결과 행정상 인접·사업 권한을 분리한다. 미해금 지역 존재·열람과 상세 활성화가 별개다. |
| [RIF-00 공개·열람](RIF-00-C_DISCLOSURE_AND_ACCESS.md) · [시점·이력·집계](RIF-00-E_TIME_HISTORY_AND_AGGREGATION.md) | 공개·일반 조사·사업 상세 조사 권한을 분리한다. 단순 열람과 신규 조사도 별개다. 시점·정정·부분 집계 및 비공개 보호를 유지한다. |
| [RIF-01](RIF-01_POPULATION.md) | 거주·활동·외부 방문 관계는 수요 입력이며 고유 인원·이동·승차는 별개다. 교통의 인구 효과는 간접적이다. |
| [RIF-02 고용·통근](RIF-02-C_EMPLOYMENT_COMMUTING.md) · [경제 변화](RIF-02-E_ECONOMY_DYNAMICS.md) | 주된 근무지 관계는 통근 잠재 입력이다. 실제 수송·GRDP·신규 고용을 직접 환산하지 않는다. 관측 변화와 기여, 이전과 신규를 분리한다. |

## 통합 검토에서 확인한 경계

| 항목 | 명세 적용 |
|---|---|
| H-CHECK-01 · 대표 수단 | 복합 이동의 대표 수단 분담률과 개별 수단 승차를 혼합하지 않는다. 대표 운영 주체 귀속 세칙은 미결이다. |
| H-CHECK-02 · 기간 경계 | 이월·연기·재선택을 신규 수요로 중복 생성하지 않는다. 동일 집단·시점·범위에서만 대조한다. |
| H-CHECK-03 · 계산 순서 | 이용 가능성과 접근성은 수단 선택에 영향을 주고, 선택·수용 제약은 혼잡 등을 바꿀 수 있다. 개념상 관계는 연산 순서를 확정하지 않는다. |
| H-CHECK-04 · 초기 이력 | 주요 교통 지표의 5년 이력을 유지하되 모든 세부 자료가 존재하거나 열람된다고 보지 않는다. |
| H-CHECK-05 · 정정 | 정보 정정과 재예측은 과거 세계 상태·실적·결정·정산의 자동 소급이 아니다. |
| H-CHECK-06 · 상태 | 확인된 접근 불가능·0·미조사·비공개·자료 부족·산출 불가를 구분한다. |
| H-CHECK-07 · 예시 | 탄력성·포화·적응·접근성 점수 및 조사 오차율 등 예시 수치·함수는 제품 산식이 아니다. |

### 설명용 수치 대조

- 같은 집단·기간에서 잠재 이동 100,000건 중 80,000건 실현, 20,000건 미실현이라는 설명은 이월·신규 편입 등이 없다는 가정이다. 실현 이동을 대표 수단별 32,000·24,000·16,000·8,000건으로 분류하면 80,000건이며, 그중 철도 대표 이동 32,000건은 철도 승차 38,000회와 다른 지표다.
- 동등한 범위에서 전체 목적 이동 200,000건, 대표 철도 이동 80,000건, 대표 운영 주체 기준 회사 귀속 50,000건이면 철도 분담률 40%, 회사 철도 점유율 62.5%, 전체 이동 대비 회사 비중 25%다. 철도 분모 0이면 철도 시장 점유율은 산출 불가다.
- 사업 전 50점, 사업 후 관측 76점, 동일 시점의 미시행 추정 58점이라면 관측 변화는 +26점이고, 추정 기준선 대비 차이는 +18점이다. 수치나 인과계수의 승인이 아니다.

<a id="expected-cases"></a>

## 기대 검증 사례 62건

A~G 배분은 7/8/9/9/8/11/10이다. 아래는 향후 제품 인수 시 확인할 조건이며 실행 0건이다. 사례가 교차 참조하는 정책은 [결정 색인](RIF-03_DECISION_INDEX.md)에서도 역방향으로 추적할 수 있다.

### RIF-03-A · 교통 정보 기본 정의 (7건)

<a id="rif-03-t001"></a>

**RIF-03-T001 · 교통수단 계층** · NOT_RUN

정책 [RIF-03-A-Q01](RIF-03_TRANSPORT.md#rif-03-a-q01) · [RIF-03-A-Q02](RIF-03_TRANSPORT.md#rif-03-a-q02) · [RIF-03-B-Q01](RIF-03_TRANSPORT.md#rif-03-b-q01)

기대 결과 — 여객 철도·버스·개인 교통의 대분류와 세부 분류 관계를 유지한다.

<a id="rif-03-t002"></a>

**RIF-03-T002 · 공간 단위** · NOT_RUN

정책 [RIF-03-A-Q03](RIF-03_TRANSPORT.md#rif-03-a-q03) · [RIF-03-E-Q02](RIF-03_TRANSPORT.md#rif-03-e-q02)

기대 결과 — 도시와 하위 구역의 집계를 구분하고 승인된 경계를 사용한다.

<a id="rif-03-t003"></a>

**RIF-03-T003 · 공급·수요 분리** · NOT_RUN

정책 [RIF-03-A-Q04](RIF-03_TRANSPORT.md#rif-03-a-q04) · [RIF-03-B-Q05](RIF-03_TRANSPORT.md#rif-03-b-q05) · [RIF-03-D-Q10](RIF-03_TRANSPORT.md#rif-03-d-q10)

기대 결과 — 배차로 공급이 늘어도 실제 이용은 고정 비례로 증가하지 않으며 공급 증가와 대기 변화는 구분된다.

<a id="rif-03-t004"></a>

**RIF-03-T004 · 이동·승차 분리** · NOT_RUN

정책 [RIF-03-A-Q05](RIF-03_TRANSPORT.md#rif-03-a-q05) · [RIF-03-C-Q10](RIF-03_TRANSPORT.md#rif-03-c-q10) · [RIF-03-D-Q07](RIF-03_TRANSPORT.md#rif-03-d-q07)

기대 결과 — 버스에서 철도로 환승한 편도 이동은 목적 이동 1건, 승차 2회, 환승 1회다. 귀가가 별도 이동이면 한 번만 센다.

<a id="rif-03-t005"></a>

**RIF-03-T005 · 시간 단위** · NOT_RUN

정책 [RIF-03-A-Q06](RIF-03_TRANSPORT.md#rif-03-a-q06) · [RIF-03-C-Q09](RIF-03_TRANSPORT.md#rif-03-c-q09) · [RIF-03-E-Q09](RIF-03_TRANSPORT.md#rif-03-e-q09)

기대 결과 — 시간대별 이동·운행·혼잡 특성과 장기 집계를 구분하고 목적별 요일·계절 차이를 표현할 수 있다.

<a id="rif-03-t006"></a>

**RIF-03-T006 · 권한 분리** · NOT_RUN

정책 [RIF-03-A-Q07](RIF-03_TRANSPORT.md#rif-03-a-q07) · [RIF-03-B-Q09](RIF-03_TRANSPORT.md#rif-03-b-q09) · [RIF-03-G-Q03](RIF-03_TRANSPORT.md#rif-03-g-q03)

기대 결과 — 공개 정보와 실제 연결이 있어도 미해금 지역의 사업 권한이 생기지 않는다.

<a id="rif-03-t007"></a>

**RIF-03-T007 · 회사 실적 분리** · NOT_RUN

정책 [RIF-03-A-Q08](RIF-03_TRANSPORT.md#rif-03-a-q08) · [RIF-03-B-Q04](RIF-03_TRANSPORT.md#rif-03-b-q04) · [RIF-03-D-Q14](RIF-03_TRANSPORT.md#rif-03-d-q14)

기대 결과 — 외부 철도 운영 실적을 플레이어 회사 실적으로 귀속하지 않는다.

### RIF-03-B · 지역 교통 인프라 (8건)

<a id="rif-03-t008"></a>

**RIF-03-T008 · 교통수단 차등** · NOT_RUN

정책 [RIF-03-B-Q01](RIF-03_TRANSPORT.md#rif-03-b-q01) · [RIF-03-B-Q10](RIF-03_TRANSPORT.md#rif-03-b-q10)

기대 결과 — 동일 인구의 도시라도 다른 주요 수단과 시설·서비스 구성을 가질 수 있다.

<a id="rif-03-t009"></a>

**RIF-03-T009 · 미개통 시설** · NOT_RUN

정책 [RIF-03-B-Q02](RIF-03_TRANSPORT.md#rif-03-b-q02) · [RIF-03-F-Q11](RIF-03_TRANSPORT.md#rif-03-f-q11)

기대 결과 — 완공 상태더라도 미개통 철도에 여객 공급을 부여하지 않는다.

<a id="rif-03-t010"></a>

**RIF-03-T010 · 상세 활성화** · NOT_RUN

정책 [RIF-03-B-Q03](RIF-03_TRANSPORT.md#rif-03-b-q03) · [RIF-03-F-Q05](RIF-03_TRANSPORT.md#rif-03-f-q05)

기대 결과 — 상세 연산이 제한된 지역도 주요 연결·교통 상태의 존재를 유지한다.

<a id="rif-03-t011"></a>

**RIF-03-T011 · 운영 주체** · NOT_RUN

정책 [RIF-03-B-Q04](RIF-03_TRANSPORT.md#rif-03-b-q04)

기대 결과 — 시설 소유자와 서비스 운영 주체를 구분하고 외부 시설을 회사 자산으로 보지 않는다.

<a id="rif-03-t012"></a>

**RIF-03-T012 · 공급 능력** · NOT_RUN

정책 [RIF-03-B-Q05](RIF-03_TRANSPORT.md#rif-03-b-q05)

기대 결과 — 동일 범위에서 빈도·정원·명목 공급·실질 공급·수송량을 구분한다.

<a id="rif-03-t013"></a>

**RIF-03-T013 · 서비스 범위** · NOT_RUN

정책 [RIF-03-B-Q06](RIF-03_TRANSPORT.md#rif-03-b-q06) · [RIF-03-D-Q02](RIF-03_TRANSPORT.md#rif-03-d-q02)

기대 결과 — 도시 내 철도가 있어도 그 서비스 구역 밖이나 비운행 시간에는 해당 대안을 제공하지 않는다.

<a id="rif-03-t014"></a>

**RIF-03-T014 · 환승 관계** · NOT_RUN

정책 [RIF-03-B-Q07](RIF-03_TRANSPORT.md#rif-03-b-q07) · [RIF-03-D-Q06](RIF-03_TRANSPORT.md#rif-03-d-q06) · [RIF-03-D-Q07](RIF-03_TRANSPORT.md#rif-03-d-q07)

기대 결과 — 가까운 시설이라도 실제 연결이 없으면 환승할 수 없으며 연결이 있으면 보완 경로가 될 수 있다.

<a id="rif-03-t015"></a>

**RIF-03-T015 · 운행 중단** · NOT_RUN

정책 [RIF-03-B-Q08](RIF-03_TRANSPORT.md#rif-03-b-q08) · [RIF-03-F-Q09](RIF-03_TRANSPORT.md#rif-03-f-q09)

기대 결과 — 서비스가 일시 중단되어도 물리 시설이 자동 소멸하지 않는다.

### RIF-03-C · 지역 이동 및 잠재 수요 (9건)

<a id="rif-03-t016"></a>

**RIF-03-T016 · 수요 생성** · NOT_RUN

정책 [RIF-03-C-Q01](RIF-03_TRANSPORT.md#rif-03-c-q01) · [RIF-03-B-Q10](RIF-03_TRANSPORT.md#rif-03-b-q10) · [RIF-03-F-Q02](RIF-03_TRANSPORT.md#rif-03-f-q02)

기대 결과 — 동일 인구여도 산업·활동 시설 특성에 따라 잠재 수요가 달라질 수 있다.

<a id="rif-03-t017"></a>

**RIF-03-T017 · 목적별 분류** · NOT_RUN

정책 [RIF-03-C-Q02](RIF-03_TRANSPORT.md#rif-03-c-q02) · [RIF-03-C-Q10](RIF-03_TRANSPORT.md#rif-03-c-q10)

기대 결과 — 복합 행태에서도 동일한 편도 목적 이동을 복수 목적 또는 자동 왕복으로 중복 생성하지 않는다.

<a id="rif-03-t018"></a>

**RIF-03-T018 · 집단 기반** · NOT_RUN

정책 [RIF-03-C-Q03](RIF-03_TRANSPORT.md#rif-03-c-q03) · [RIF-03-D-Q04](RIF-03_TRANSPORT.md#rif-03-d-q04)

기대 결과 — 개별 주민의 영구 추적 없이 여러 집단의 수요 특성을 표현한다. 겹치는 집단으로 고유 인구를 부풀리지 않는다.

<a id="rif-03-t019"></a>

**RIF-03-T019 · 방향성 OD** · NOT_RUN

정책 [RIF-03-C-Q04](RIF-03_TRANSPORT.md#rif-03-c-q04) · [RIF-03-B-Q09](RIF-03_TRANSPORT.md#rif-03-b-q09)

기대 결과 — A→B와 B→A 수요는 다를 수 있다. OD 존재가 교통 연결이나 사업 권한을 뜻하지 않는다.

<a id="rif-03-t020"></a>

**RIF-03-T020 · 상위 집계** · NOT_RUN

정책 [RIF-03-C-Q05](RIF-03_TRANSPORT.md#rif-03-c-q05) · [RIF-03-G-Q16](RIF-03_TRANSPORT.md#rif-03-g-q16)

기대 결과 — 동일 도 내 도시 간 목적 이동은 도 내부로 집계하더라도 상위 계층에서 새 이동으로 추가하지 않는다.

<a id="rif-03-t021"></a>

**RIF-03-T021 · 통근 관계** · NOT_RUN

정책 [RIF-03-C-Q06](RIF-03_TRANSPORT.md#rif-03-c-q06)

기대 결과 — 주된 근무지 관계가 2만 명이어도 특정일 실제 출근자와 실제 철도 이용자는 별도다.

<a id="rif-03-t022"></a>

**RIF-03-T022 · 방문객** · NOT_RUN

정책 [RIF-03-C-Q07](RIF-03_TRANSPORT.md#rif-03-c-q07)

기대 결과 — 외부 방문 이동을 반영하되 방문객을 도착지 상주인구에 추가하거나 같은 이동을 다시 생성하지 않는다.

<a id="rif-03-t023"></a>

**RIF-03-T023 · 미실현 수요** · NOT_RUN

정책 [RIF-03-C-Q08](RIF-03_TRANSPORT.md#rif-03-c-q08) · [RIF-03-C-Q12](RIF-03_TRANSPORT.md#rif-03-c-q12)

기대 결과 — 개통이 모든 미실현 수요를 자동 실현하지 않으며, 잠재 수요와 조건부 철도 전망·실적은 동일 값이 아니다.

<a id="rif-03-t024"></a>

**RIF-03-T024 · 유발 수요** · NOT_RUN

정책 [RIF-03-C-Q11](RIF-03_TRANSPORT.md#rif-03-c-q11)

기대 결과 — 기존 수단·철도 간 전환을 미실현 수요 실현 및 신규 목적 이동과 구분한다.

### RIF-03-D · 교통수단 선택 및 경쟁 (9건)

<a id="rif-03-t025"></a>

**RIF-03-T025 · 이용 가능 조건** · NOT_RUN

정책 [RIF-03-D-Q02](RIF-03_TRANSPORT.md#rif-03-d-q02) · [RIF-03-B-Q06](RIF-03_TRANSPORT.md#rif-03-b-q06)

기대 결과 — 연결·운행 시간 또는 자격이 충족되지 않은 대안에 선택 수요를 배정하지 않는다.

<a id="rif-03-t026"></a>

**RIF-03-T026 · 상대 경쟁력** · NOT_RUN

정책 [RIF-03-D-Q01](RIF-03_TRANSPORT.md#rif-03-d-q01) · [RIF-03-D-Q03](RIF-03_TRANSPORT.md#rif-03-d-q03) · [RIF-03-D-Q06](RIF-03_TRANSPORT.md#rif-03-d-q06) · [RIF-03-D-Q10](RIF-03_TRANSPORT.md#rif-03-d-q10)

기대 결과 — 운임·시간·편의·혼잡·신뢰성 변화에 따라 상대 경쟁력과 선택 수요가 달라질 수 있다. 동일 버스가 한 OD에서는 경쟁, 다른 OD에서는 연계가 될 수 있다.

<a id="rif-03-t027"></a>

**RIF-03-T027 · 집단별 특성** · NOT_RUN

정책 [RIF-03-D-Q04](RIF-03_TRANSPORT.md#rif-03-d-q04)

기대 결과 — 통근·통학 등 목적과 집단에 따라 시간·비용 민감도 차이를 허용하며 획일적 선택을 강제하지 않는다.

<a id="rif-03-t028"></a>

**RIF-03-T028 · 복수 수단 공존** · NOT_RUN

정책 [RIF-03-D-Q05](RIF-03_TRANSPORT.md#rif-03-d-q05)

기대 결과 — 가장 유리한 수단에 전체 수요를 자동 배정하지 않는다. 대표 수단, 실현 이동 분모와 사전 선택 비중을 구분한다.

<a id="rif-03-t029"></a>

**RIF-03-T029 · 복합 이동** · NOT_RUN

정책 [RIF-03-D-Q07](RIF-03_TRANSPORT.md#rif-03-d-q07) · [RIF-03-A-Q05](RIF-03_TRANSPORT.md#rif-03-a-q05)

기대 결과 — 하나의 버스+철도 목적 이동을 대표 수단 분담률의 분모에 두 번 넣지 않고 승차·환승은 별도로 센다.

<a id="rif-03-t030"></a>

**RIF-03-T030 · 환승 부담** · NOT_RUN

정책 [RIF-03-D-Q08](RIF-03_TRANSPORT.md#rif-03-d-q08) · [RIF-03-E-Q04](RIF-03_TRANSPORT.md#rif-03-e-q04) · [RIF-03-E-Q06](RIF-03_TRANSPORT.md#rif-03-e-q06)

기대 결과 — 환승 이동·대기·추가 비용과 별도 불편을 구분하고 이미 포함된 시간·비용은 다시 더하지 않는다.

<a id="rif-03-t031"></a>

**RIF-03-T031 · 운임 영향** · NOT_RUN

정책 [RIF-03-D-Q09](RIF-03_TRANSPORT.md#rif-03-d-q09)

기대 결과 — 운임이 달라지면 선택 수요와 수입이 각각 변할 수 있으며, 운임 인상이 수입 증가를 보장하지 않는다.

<a id="rif-03-t032"></a>

**RIF-03-T032 · 수용 제약** · NOT_RUN

정책 [RIF-03-D-Q11](RIF-03_TRANSPORT.md#rif-03-d-q11) · [RIF-03-D-Q12](RIF-03_TRANSPORT.md#rif-03-d-q12) · [RIF-03-B-Q05](RIF-03_TRANSPORT.md#rif-03-b-q05)

기대 결과 — 대기·연기·포기에는 수송 실적이나 수입을 부여하지 않는다. 이월은 신규로 다시 생성하지 않으며 이용 불가와 수요 적응은 별개다.

<a id="rif-03-t033"></a>

**RIF-03-T033 · 시장 점유율** · NOT_RUN

정책 [RIF-03-D-Q14](RIF-03_TRANSPORT.md#rif-03-d-q14) · [RIF-03-D-Q05](RIF-03_TRANSPORT.md#rif-03-d-q05)

기대 결과 — 동등한 기간·공간·귀속 단위만 비교하고 분모 0 또는 필수 원자료 누락이면 산출 불가로 표시한다.

### RIF-03-E · 교통 접근성 (8건)

<a id="rif-03-t034"></a>

**RIF-03-T034 · 시설 수와 접근성** · NOT_RUN

정책 [RIF-03-E-Q01](RIF-03_TRANSPORT.md#rif-03-e-q01) · [RIF-03-F-Q11](RIF-03_TRANSPORT.md#rif-03-f-q11)

기대 결과 — 역 수가 증가해도 운행과 실질 이동 조건이 개선되지 않으면 접근성 개선이 보장되지 않는다.

<a id="rif-03-t035"></a>

**RIF-03-T035 · 목적지 유형** · NOT_RUN

정책 [RIF-03-E-Q03](RIF-03_TRANSPORT.md#rif-03-e-q03) · [RIF-03-E-Q02](RIF-03_TRANSPORT.md#rif-03-e-q02)

기대 결과 — 같은 하위 구역에서도 일자리·의료 등 목적지 유형별 도달 조건이 다를 수 있다.

<a id="rif-03-t036"></a>

**RIF-03-T036 · 전체 이동시간** · NOT_RUN

정책 [RIF-03-E-Q04](RIF-03_TRANSPORT.md#rif-03-e-q04) · [RIF-03-E-Q06](RIF-03_TRANSPORT.md#rif-03-e-q06)

기대 결과 — 접근·최초 대기·탑승·환승·최종 접근을 중복 없이 합산한다. 동일 부담을 종합 평가에 두 번 적용하지 않는다.

<a id="rif-03-t037"></a>

**RIF-03-T037 · 실질 이동 비용** · NOT_RUN

정책 [RIF-03-E-Q05](RIF-03_TRANSPORT.md#rif-03-e-q05)

기대 결과 — 복합 이동에 실제 적용되는 총이용 비용을 평가하고 지역 GRDP를 이용자 소득으로 쓰지 않는다.

<a id="rif-03-t038"></a>

**RIF-03-T038 · 지형 제약** · NOT_RUN

정책 [RIF-03-E-Q07](RIF-03_TRANSPORT.md#rif-03-e-q07)

기대 결과 — 교량이나 접근 경로가 없는 하천 건너편을 직선거리만으로 접근 가능 범위에 넣지 않는다.

<a id="rif-03-t039"></a>

**RIF-03-T039 · 활동 기회** · NOT_RUN

정책 [RIF-03-E-Q08](RIF-03_TRANSPORT.md#rif-03-e-q08) · [RIF-03-E-Q13](RIF-03_TRANSPORT.md#rif-03-e-q13)

기대 결과 — 도달 가능 일자리가 늘어도 실제 신규 고용이 자동 발생하지 않으며 여러 경로가 같은 기회를 중복시키지 않는다.

<a id="rif-03-t040"></a>

**RIF-03-T040 · 접근성 격차** · NOT_RUN

정책 [RIF-03-E-Q10](RIF-03_TRANSPORT.md#rif-03-e-q10) · [RIF-03-E-Q11](RIF-03_TRANSPORT.md#rif-03-e-q11) · [RIF-03-E-Q14](RIF-03_TRANSPORT.md#rif-03-e-q14)

기대 결과 — 동일 평균이라도 하위 구역·집단 간 격차를 구분한다. 종합 지표의 집계 범위와 실제·공개·추정·누락 상태를 구분한다.

<a id="rif-03-t041"></a>

**RIF-03-T041 · 사업 기여도** · NOT_RUN

정책 [RIF-03-E-Q12](RIF-03_TRANSPORT.md#rif-03-e-q12) · [RIF-03-E-Q13](RIF-03_TRANSPORT.md#rif-03-e-q13) · [RIF-03-F-Q14](RIF-03_TRANSPORT.md#rif-03-f-q14)

기대 결과 — 관측된 접근성 변화 전량을 플레이어에게 자동 귀속하지 않고 미시행 기준선의 가정과 불확실성을 보존한다.

### RIF-03-F · 초기 교통 환경 및 동적 변화 (11건)

<a id="rif-03-t042"></a>

**RIF-03-T042 · 초기 정합성** · NOT_RUN

정책 [RIF-03-F-Q01](RIF-03_TRANSPORT.md#rif-03-f-q01) · [RIF-03-F-Q02](RIF-03_TRANSPORT.md#rif-03-f-q02) · [RIF-03-F-Q06](RIF-03_TRANSPORT.md#rif-03-f-q06)

기대 결과 — 시나리오 기준과 승인된 가변 조건을 지키며 인구·경제·공간 자료와 대조한다. 공급 부족은 정합성 오류가 아니다.

<a id="rif-03-t043"></a>

**RIF-03-T043 · 초기 이력** · NOT_RUN

정책 [RIF-03-F-Q03](RIF-03_TRANSPORT.md#rif-03-f-q03) · [RIF-03-G-Q04](RIF-03_TRANSPORT.md#rif-03-g-q04)

기대 결과 — 주요 지표의 초기 5년 시나리오 이력이 시작 상태와 연결되고 플레이어 실적이나 전체 세부 정보 공개로 오인되지 않는다.

<a id="rif-03-t044"></a>

**RIF-03-T044 · 저장·불러오기** · NOT_RUN

정책 [RIF-03-F-Q04](RIF-03_TRANSPORT.md#rif-03-f-q04) · [RIF-03-F-Q16](RIF-03_TRANSPORT.md#rif-03-f-q16)

기대 결과 — 확정된 초기 상태와 누적 변화·진행 중 영향을 복원하며 불러오기 때 다시 생성하지 않는다.

<a id="rif-03-t045"></a>

**RIF-03-T045 · 미해금 지역** · NOT_RUN

정책 [RIF-03-F-Q05](RIF-03_TRANSPORT.md#rif-03-f-q05) · [RIF-03-F-Q16](RIF-03_TRANSPORT.md#rif-03-f-q16)

기대 결과 — 미해금 기간의 교통 변화와 필요한 이력을 보존하고 해금으로 초기화하지 않는다.

<a id="rif-03-t046"></a>

**RIF-03-T046 · 독립 변화** · NOT_RUN

정책 [RIF-03-F-Q07](RIF-03_TRANSPORT.md#rif-03-f-q07) · [RIF-03-F-Q08](RIF-03_TRANSPORT.md#rif-03-f-q08) · [RIF-03-D-Q13](RIF-03_TRANSPORT.md#rif-03-d-q13)

기대 결과 — 플레이어 사업 없이도 외부 노선과 서비스가 신설·축소될 수 있으며 경쟁과 보완 환경이 달라질 수 있다.

<a id="rif-03-t047"></a>

**RIF-03-T047 · 일시적 변화** · NOT_RUN

정책 [RIF-03-F-Q09](RIF-03_TRANSPORT.md#rif-03-f-q09) · [RIF-03-F-Q10](RIF-03_TRANSPORT.md#rif-03-f-q10) · [RIF-03-D-Q12](RIF-03_TRANSPORT.md#rif-03-d-q12)

기대 결과 — 일시 중단과 구조적 폐쇄를 구분하고 물리적 이용 불가와 수요 적응의 반영 시차를 구분한다.

<a id="rif-03-t048"></a>

**RIF-03-T048 · 사업 단계** · NOT_RUN

정책 [RIF-03-F-Q11](RIF-03_TRANSPORT.md#rif-03-f-q11) · [RIF-03-B-Q02](RIF-03_TRANSPORT.md#rif-03-b-q02)

기대 결과 — 계획·승인·완공만으로 여객 공급이 발생하지 않으며 실제 운영에서 제공되는 서비스만 반영한다.

<a id="rif-03-t049"></a>

**RIF-03-T049 · 한계효과** · NOT_RUN

정책 [RIF-03-F-Q12](RIF-03_TRANSPORT.md#rif-03-f-q12)

기대 결과 — 같은 공급 증대가 항상 같은 효과를 만들지 않으며 수용 제약과 네트워크 보완 차이를 허용한다.

<a id="rif-03-t050"></a>

**RIF-03-T050 · 서비스 폐지** · NOT_RUN

정책 [RIF-03-F-Q13](RIF-03_TRANSPORT.md#rif-03-f-q13) · [RIF-03-E-Q13](RIF-03_TRANSPORT.md#rif-03-e-q13)

기대 결과 — 폐지 시 접근 악화를 허용하되 대체 교통·시차·적응을 고려하고 기존 인구·경제 영향을 즉시 모두 되돌리지 않는다.

<a id="rif-03-t051"></a>

**RIF-03-T051 · 복수 사업** · NOT_RUN

정책 [RIF-03-F-Q14](RIF-03_TRANSPORT.md#rif-03-f-q14) · [RIF-03-E-Q08](RIF-03_TRANSPORT.md#rif-03-e-q08)

기대 결과 — 복수 노선의 중첩 주민·활동 기회를 한 번만 세며 환승을 통해 새로 생긴 연결 효과와 구별한다.

<a id="rif-03-t052"></a>

**RIF-03-T052 · 순환 증폭** · NOT_RUN

정책 [RIF-03-F-Q15](RIF-03_TRANSPORT.md#rif-03-f-q15) · [RIF-03-E-Q13](RIF-03_TRANSPORT.md#rif-03-e-q13)

기대 결과 — 동일 시점에 인구·경제·교통 효과를 서로 반복 반영하지 않는다.

### RIF-03-G · 교통 정보 제공·조사·예측·이력 (10건)

<a id="rif-03-t053"></a>

**RIF-03-T053 · 정보 분리** · NOT_RUN

정책 [RIF-03-G-Q01](RIF-03_TRANSPORT.md#rif-03-g-q01) · [RIF-03-E-Q14](RIF-03_TRANSPORT.md#rif-03-e-q14)

기대 결과 — 내부 실제값·공개·조사·전망을 구별하고 공개·조사 결과가 최신 실제 상태를 자동 노출하지 않는다.

<a id="rif-03-t054"></a>

**RIF-03-T054 · 공개 범위** · NOT_RUN

정책 [RIF-03-G-Q02](RIF-03_TRANSPORT.md#rif-03-g-q02) · [RIF-03-G-Q03](RIF-03_TRANSPORT.md#rif-03-g-q03) · [RIF-03-A-Q07](RIF-03_TRANSPORT.md#rif-03-a-q07)

기대 결과 — 미해금 구역에서 승인된 공개 자료는 조회할 수 있으나 상세 조사와 사업 권한을 자동으로 얻지 않는다.

<a id="rif-03-t055"></a>

**RIF-03-T055 · 정보 시점** · NOT_RUN

정책 [RIF-03-G-Q04](RIF-03_TRANSPORT.md#rif-03-g-q04)

기대 결과 — 자료 기준·산출·공개·확보 시점과 최신성·신뢰도를 각각 구분한다.

<a id="rif-03-t056"></a>

**RIF-03-T056 · 조사 범위** · NOT_RUN

정책 [RIF-03-G-Q05](RIF-03_TRANSPORT.md#rif-03-g-q05) · [RIF-03-G-Q06](RIF-03_TRANSPORT.md#rif-03-g-q06) · [RIF-03-G-Q07](RIF-03_TRANSPORT.md#rif-03-g-q07)

기대 결과 — 목적에 맞는 조사와 승인된 기간·자원·인력 조건을 적용하고 특정 OD 조사 결과를 다른 지역에 자동 확대하지 않는다.

<a id="rif-03-t057"></a>

**RIF-03-T057 · 조사 불확실성** · NOT_RUN

정책 [RIF-03-G-Q08](RIF-03_TRANSPORT.md#rif-03-g-q08)

기대 결과 — 정밀 조사도 참값 일치를 보장하지 않고 과거 자료의 조사 품질과 최신성을 구분한다.

<a id="rif-03-t058"></a>

**RIF-03-T058 · 조건부 예측** · NOT_RUN

정책 [RIF-03-G-Q09](RIF-03_TRANSPORT.md#rif-03-g-q09) · [RIF-03-G-Q10](RIF-03_TRANSPORT.md#rif-03-g-q10) · [RIF-03-G-Q11](RIF-03_TRANSPORT.md#rif-03-g-q11) · [RIF-03-C-Q12](RIF-03_TRANSPORT.md#rif-03-c-q12)

기대 결과 — 운임·배차 등 대안을 비교하고 선택 기대와 수용 제약 반영 전망을 구분한다. 미래 실제값을 보장하지 않는다.

<a id="rif-03-t059"></a>

**RIF-03-T059 · 과거 전망 보존** · NOT_RUN

정책 [RIF-03-G-Q12](RIF-03_TRANSPORT.md#rif-03-g-q12) · [RIF-03-G-Q14](RIF-03_TRANSPORT.md#rif-03-g-q14)

기대 결과 — 재예측이나 통계 정정 시 이전 결과·가정·당시 판단 근거가 보존되고 과거 승인과 실적은 자동 소급되지 않는다.

<a id="rif-03-t060"></a>

**RIF-03-T060 · 실적 비교** · NOT_RUN

정책 [RIF-03-G-Q13](RIF-03_TRANSPORT.md#rif-03-g-q13)

기대 결과 — 동일 공간·기간·단위에서만 전망과 실적을 대조하고 차이만으로 원인별 기여도나 보상을 확정하지 않는다.

<a id="rif-03-t061"></a>

**RIF-03-T061 · 정보 상태** · NOT_RUN

정책 [RIF-03-G-Q14](RIF-03_TRANSPORT.md#rif-03-g-q14) · [RIF-03-E-Q14](RIF-03_TRANSPORT.md#rif-03-e-q14) · [RIF-03-D-Q05](RIF-03_TRANSPORT.md#rif-03-d-q05)

기대 결과 — 확인된 0·접근 불가능·미조사·비공개·자료 부족·산출 불가를 동일한 수치로 처리하지 않는다.

<a id="rif-03-t062"></a>

**RIF-03-T062 · 역산 방지** · NOT_RUN

정책 [RIF-03-G-Q15](RIF-03_TRANSPORT.md#rif-03-g-q15) · [RIF-03-G-Q16](RIF-03_TRANSPORT.md#rif-03-g-q16)

기대 결과 — 집계·비교·알림·전망을 조합해 승인되지 않은 내부 수치를 복원할 수 없고, 선별 보고는 열람 가능 자료에 근거한다.

<a id="open-questions"></a>

## 미결 사항 24개 묶음

승인 정책은 유지한다. 아래는 적용 세칙이며 타 부서 일정을 배정하거나 결정을 선점하지 않는다.

| ID | 미결 결정 | 후속 연계 | 상태 |
|---|---|---|---|
| RIF-03-OQ-01 | 교통수단 세부 분류 및 코드 체계 | RIF 후속 | OPEN |
| RIF-03-OQ-02 | 도시별 초기 인프라·서비스·운영 주체 데이터 | 시나리오·REG | OPEN |
| RIF-03-OQ-03 | 지도·교통축·공간 연결·시설 위치 | REG-01·02 | OPEN |
| RIF-03-OQ-04 | 초기 OD·이동 목적·집단별 수요 데이터 | RIF-01·02 연계 | OPEN |
| RIF-03-OQ-05 | 초기 5년 교통 이력의 세부 지표·생성 조건 | RIF 후속 | OPEN |
| RIF-03-OQ-06 | 이동 수요 생성 산식 및 목적별 발생률 | 밸런스 | OPEN |
| RIF-03-OQ-07 | 시간대·요일·계절·이벤트 보정 기준 | 밸런스 | OPEN |
| RIF-03-OQ-08 | 편도·복귀·복합 목적 이동 분류 세칙 | RIF 후속 | OPEN |
| RIF-03-OQ-09 | 수단 이용 가능 세칙 및 선택 알고리즘 | 기획·개발 | OPEN |
| RIF-03-OQ-10 | 집단별 시간·비용·편의성 민감도 | 밸런스 | OPEN |
| RIF-03-OQ-11 | 대표 교통수단 및 복수 운영 주체 귀속 기준 | RIF 후속 | OPEN |
| RIF-03-OQ-12 | 실질 수송 능력·대기·초과 수요 재선택 세칙 | 운영·개발 | OPEN |
| RIF-03-OQ-13 | 접근성 지표·척도·가중치·집계 기준 | RIF 후속 | OPEN |
| RIF-03-OQ-14 | 시설 접근 범위 및 도달 가능 활동 기회 산정 | REG-02·RIF | OPEN |
| RIF-03-OQ-15 | 사업 미시행 기준선·복수 사업 기여도 산정 | RIF 후속 | OPEN |
| RIF-03-OQ-16 | 외부 교통 변화의 조건·빈도·이벤트 | 밸런스 | OPEN |
| RIF-03-OQ-17 | 수요 적응·시차·한계효과·회복 계수 | 밸런스 | OPEN |
| RIF-03-OQ-18 | 접근성과 인구·경제·지역 매력도의 영향 관계 | RIF-01·02·04 | OPEN |
| RIF-03-OQ-19 | 공개 지표 목록·공개 주기·정보 상세도 | RIF-00 후속 | OPEN |
| RIF-03-OQ-20 | 조사 비용·기간·직원 자격·담당 부서 | EMP·DPT·재무 | OPEN |
| RIF-03-OQ-21 | 조사 신뢰도·예측 범위·재예측 조건 | RIF 후속 | OPEN |
| RIF-03-OQ-22 | 보고 임계값·정정·보존 기간·정보 보호 방식 | RIF·개발 | OPEN |
| RIF-03-OQ-23 | 인피니트 설정 항목·허용 범위 | 시나리오 기획 | OPEN |
| RIF-03-OQ-24 | 시나리오 적용·저장·갱신·성능·제품 검증 | HQ·개발 | OPEN |

RIF-02의 초기 통근 관계·실제 이동 경로와 접근성 계수([OQ-07·09](RIF-02-G_INTEGRATION_REVIEW.md#open-questions))는 RIF-03의 방향성 OD와 접근성 정책을 입력으로 쓰되, 데이터·경로·산식·영향 계수는 이번 게시로 닫지 않는다. REG-01·02의 승인 공간 원본, RIF-04의 매력도 정책, EMP·DPT 및 재무·사업의 인력·정산 세칙은 각 소관에 남긴다.
