# RIF-04-I · 통합 정합성 검토

v1.0 · PLN-065 · AGT-PLN-0018 · 2026-12-07 KST · ac2066621a3f3da38f951a0d8f1c28bef812e2ce
승인 정책 96건 대조 · 신규 정책 0건 · 기대 검증 36건 NOT_RUN · 미결 18개 OPEN

[승인 명세](RIF-04_ATTRACTIVENESS.md) · [결정 색인](RIF-04_DECISION_INDEX.md) · [통합 검토](RIF-04-I_INTEGRATION_REVIEW.md) · [작업 티켓](../tasks/PLN-065_RIF04_ATTRACTIVENESS.md) · [결과](../tasks/PLN-065_RESULT.md)

## 승인 대조

| 소모듈 | 승인 정책 | 기대 검증 |
|---|---:|---:|
| [A · 기본 정의](RIF-04_ATTRACTIVENESS.md#rif-04-a) | 8 | 3 |
| [B · 구성 요소](RIF-04_ATTRACTIVENESS.md#rif-04-b) | 9 | 4 |
| [C · 거주 매력도](RIF-04_ATTRACTIVENESS.md#rif-04-c) | 10 | 4 |
| [D · 경제·기업 입지 매력도](RIF-04_ATTRACTIVENESS.md#rif-04-d) | 12 | 4 |
| [E · 방문·관광 매력도](RIF-04_ATTRACTIVENESS.md#rif-04-e) | 12 | 4 |
| [F · 교통 접근성 및 철도 사업의 영향](RIF-04_ATTRACTIVENESS.md#rif-04-f) | 14 | 6 |
| [G · 초기 매력도 및 동적 변화](RIF-04_ATTRACTIVENESS.md#rif-04-g) | 15 | 5 |
| [H · 매력도 정보 제공·조사·예측·이력](RIF-04_ATTRACTIVENESS.md#rif-04-h) | 16 | 6 |
| 합계 | 96 | 36 |

## 선행 정본과 업무 경계

| 정본 | 대조 결과 |
|---|---|
| [REG-00](REG-00_FOUNDATION.md) | 도시와 승인된 하위 구역을 사용한다. 행정·지리·교통 연결, 해금, 정보 열람, 사업 권한은 별개다. 미해금 상태를 초기화하지 않는다. |
| [RIF-00](RIF-00_FOUNDATION.md) | 자료 유형·시점·신뢰도·누락·접근·정정·집계 기준을 유지한다. 비교 가능 자료를 정렬해도 투자 추천이나 비공개 정보 추론은 허용하지 않는다. |
| [RIF-01](RIF-01_POPULATION.md) | 상주 인구와 유동 인구, 희망과 실제 전입·전출을 구분한다. 국내 이동 양측 및 도시 내부 재배치를 대조한다. |
| [RIF-02](RIF-02_ECONOMY.md) | 실제 일자리·충원·이동·생산지 부가가치와 시장 잠재치·회사 매출을 구분한다. 이전은 신규 생산으로 중복하지 않는다. |
| [RIF-03](RIF-03_TRANSPORT.md) | 실제 운행·통합 접근성·수요·수송을 원천으로 사용한다. 대표 수단·목적 이동·승차·회사 귀속을 구분하고, 기여 추정과 실제 변화도 분리한다. |
| [EMP-02](../employee/EMP-02_ORGANIZATION.md) · [EMP-EXT](../employee/EMP-EXT.md) · [DPT-00](../department/DPT-00_FOUNDATION.md) · [DPT-01](../department/DPT-01_STANDARD_DEPARTMENTS.md) | 내부 조직·자격·권한·실제 가용성·완료를 분리한다. JOB-02는 연계 후보일 뿐 새 연구 과업·전담·독점·자격을 자동 생성하지 않는다. |
| [회사 상태값](../company-state/README.md) · [Gate 2](../PLN-001_GATE2_FINAL_APPROVAL.md) | 기존 회사 평가·사업·회계·현재 시나리오의 규칙을 변경하지 않는다. 실제 적용·기술 설계·검증은 관련 소관의 별도 승인 범위다. |

## 통합 판정

1. 철도 개통으로 기존 주민의 수단 선택이 달라질 수 있다. 주택이 없어 전입이 발생하지 않으면 새 인구나 그에 따른 수요를 추가하지 않는다. 나중에 실제 전입이 성립하면 변경된 상태가 후속 이동 수요의 입력이 된다. 이 관계는 고정된 엔진 실행 순서를 정한 것이 아니다.
2. 같은 목적지에 도달하는 경로가 추가된다고 기회가 복제되지 않는다. 실제 배차·실질 공급·환승·신뢰성이 개선되거나 새 기회가 생긴 부분은 전체 교통망에서 평가할 수 있다.
3. 축제의 희망 참여자와 실제 방문·승차, 경제 소비와 수송 수익은 단위가 다르다. 중복 방문객 제거는 목적 이동과 승차의 정당한 별도 기록을 지우는 것이 아니다.
4. 정정은 실제 환경 변화가 아니다. 비공개 실제값이 변했어도 순위·보조 등급·그래프·전망·알림으로 그 변화를 역추론할 수 없어야 한다.
5. 검토 범위에서 선행 정책을 변경하는 충돌은 발견하지 않았다. 구체적인 상충 조건·부서 정책 변경 요구가 구현 준비 중 발견되면 기존 권한 내에서 RFC/별도 결정으로 처리한다.

<a id="expected-cases"></a>

## 기대 검증 사례 36건

아래는 제품 수용 기준의 기대 결과다. 모형 가정은 공식 수치나 알고리즘이 아니며 실제 자동 테스트·플레이 검증을 실행하지 않았다.

<a id="rif-04-t001"></a>

### RIF-04-T001 · 기본 정의

- 관련 승인 정책 — [A-Q01](RIF-04_ATTRACTIVENESS.md#rif-04-a-q01) · [A-Q04](RIF-04_ATTRACTIVENESS.md#rif-04-a-q04)
- 조건 — 동일 도시의 생활 여건이 변한다.
- 기대 결과 — 매력도 연속값이 바뀔 수 있고 보조 등급이 실제 수치를 대체하지 않는다.
- 상태 — NOT_RUN

<a id="rif-04-t002"></a>

### RIF-04-T002 · 기본 정의

- 관련 승인 정책 — [A-Q02](RIF-04_ATTRACTIVENESS.md#rif-04-a-q02) · [A-Q03](RIF-04_ATTRACTIVENESS.md#rif-04-a-q03) · [A-Q05](RIF-04_ATTRACTIVENESS.md#rif-04-a-q05)
- 조건 — 종합 평가가 같은 대도시와 중소도시, 그리고 두 도시의 하위 구역을 비교한다.
- 기대 결과 — 도시 규모가 우위를 보장하지 않고 목적과 구역별 평가 차이가 유지된다.
- 상태 — NOT_RUN

<a id="rif-04-t003"></a>

### RIF-04-T003 · 기본 정의

- 관련 승인 정책 — [A-Q06](RIF-04_ATTRACTIVENESS.md#rif-04-a-q06) · [A-Q07](RIF-04_ATTRACTIVENESS.md#rif-04-a-q07) · [A-Q08](RIF-04_ATTRACTIVENESS.md#rif-04-a-q08)
- 조건 — 높은 매력도와 낮은 사업 적합성이 공존하며 공개 정보만 보유한다.
- 기대 결과 — 높은 점수가 실제 성장, 사업 승인·수익, 비공개 실제값 접근을 부여하지 않는다.
- 상태 — NOT_RUN

<a id="rif-04-t004"></a>

### RIF-04-T004 · 구성 요소

- 관련 승인 정책 — [B-Q01](RIF-04_ATTRACTIVENESS.md#rif-04-b-q01) · [B-Q02](RIF-04_ATTRACTIVENESS.md#rif-04-b-q02) · [B-Q03](RIF-04_ATTRACTIVENESS.md#rif-04-b-q03)
- 조건 — 공통 환경의 의료 접근은 개선되나 관광 자원은 그대로다.
- 기대 결과 — 동일 원천을 사용하고 생활·경제·교통·자연·사회·문화 요소를 목적마다 다른 중요도로 평가한다.
- 상태 — NOT_RUN

<a id="rif-04-t005"></a>

### RIF-04-T005 · 구성 요소

- 관련 승인 정책 — [B-Q04](RIF-04_ATTRACTIVENESS.md#rif-04-b-q04) · [B-Q05](RIF-04_ATTRACTIVENESS.md#rif-04-b-q05)
- 조건 — 교통과 경제가 양호하지만 거주에 필수적인 조건이 심각하게 부족하다.
- 기대 결과 — 장점과 부담을 함께 보며 필수 제약의 영향이 자동 상쇄되지 않는다.
- 상태 — NOT_RUN

<a id="rif-04-t006"></a>

### RIF-04-T006 · 구성 요소

- 관련 승인 정책 — [B-Q06](RIF-04_ATTRACTIVENESS.md#rif-04-b-q06) · [B-Q07](RIF-04_ATTRACTIVENESS.md#rif-04-b-q07)
- 조건 — 경쟁 도시가 좋아지고 외부 병원에 접근할 수 있게 된다.
- 기대 결과 — 절대 수준과 비교 경쟁력을 구분하며 외부 병원은 내부 보유량으로 세지 않는다.
- 상태 — NOT_RUN

<a id="rif-04-t007"></a>

### RIF-04-T007 · 구성 요소

- 관련 승인 정책 — [B-Q08](RIF-04_ATTRACTIVENESS.md#rif-04-b-q08) · [B-Q09](RIF-04_ATTRACTIVENESS.md#rif-04-b-q09)
- 조건 — 시간·비용이 접근성에 이미 포함돼 있고 두 도시의 종합점은 같다.
- 기대 결과 — 이동 부담을 재가산하지 않으며 목적별 선호를 종합점으로 일괄 보정하지 않는다.
- 상태 — NOT_RUN

<a id="rif-04-t008"></a>

### RIF-04-T008 · 거주 매력도

- 관련 승인 정책 — [C-Q01](RIF-04_ATTRACTIVENESS.md#rif-04-c-q01) · [C-Q02](RIF-04_ATTRACTIVENESS.md#rif-04-c-q02) · [C-Q03](RIF-04_ATTRACTIVENESS.md#rif-04-c-q03)
- 조건 — 집단별 주거비 부담이 다르고 신규 전입 희망에 비해 가용 주택이 부족하다.
- 기대 결과 — 선호와 부담이 다를 수 있고 미충족 희망은 전입이나 수송으로 확정되지 않는다.
- 상태 — NOT_RUN

<a id="rif-04-t009"></a>

### RIF-04-T009 · 거주 매력도

- 관련 승인 정책 — [C-Q04](RIF-04_ATTRACTIVENESS.md#rif-04-c-q04) · [C-Q05](RIF-04_ATTRACTIVENESS.md#rif-04-c-q05) · [C-Q07](RIF-04_ATTRACTIVENESS.md#rif-04-c-q07)
- 조건 — 외부 업무도시로 통근이 쉬워지지만 일부 구역에 공사나 운영 부담이 있다.
- 기대 결과 — 외부 고용을 자체 일자리로 세지 않고 실제 접근 경로·구역별 편익·외부효과를 각각 본다.
- 상태 — NOT_RUN

<a id="rif-04-t010"></a>

### RIF-04-T010 · 거주 매력도

- 관련 승인 정책 — [C-Q06](RIF-04_ATTRACTIVENESS.md#rif-04-c-q06) · [C-Q09](RIF-04_ATTRACTIVENESS.md#rif-04-c-q09)
- 조건 — 거주 선호가 하락했으나 기존 주민은 생활 기반을 유지할 수 있다.
- 기대 결과 — 신규 전입과 거주 유지·전출이 다르게 반응하며 실제 이사와 평가 시차를 구분한다.
- 상태 — NOT_RUN

<a id="rif-04-t011"></a>

### RIF-04-T011 · 거주 매력도

- 관련 승인 정책 — [C-Q08](RIF-04_ATTRACTIVENESS.md#rif-04-c-q08) · [C-Q10](RIF-04_ATTRACTIVENESS.md#rif-04-c-q10)
- 조건 — 한 도시 안에서 전입·전출 대조가 되는 재배치가 발생하고, 이후 도시 간 이동도 생긴다.
- 기대 결과 — 도시 내부 이동은 도시 총량을 유지하고 국내 도시 간 이동은 양측이 대조된다. 같은 갱신에서 추가 인구나 시설을 반복 생성하지 않는다.
- 상태 — NOT_RUN

<a id="rif-04-t012"></a>

### RIF-04-T012 · 경제·기업 입지 매력도

- 관련 승인 정책 — [D-Q01](RIF-04_ATTRACTIVENESS.md#rif-04-d-q01) · [D-Q02](RIF-04_ATTRACTIVENESS.md#rif-04-d-q02) · [D-Q03](RIF-04_ATTRACTIVENESS.md#rif-04-d-q03) · [D-Q08](RIF-04_ATTRACTIVENESS.md#rif-04-d-q08)
- 조건 — 여객 노선 개선으로 여러 산업이 새로운 시장과 노동권에 접근한다.
- 기대 결과 — 산업별 차이를 허용하되 접근 가능 인력을 충원이나 접근 시장을 매출로 치환하지 않고 화물 편익을 부여하지 않는다.
- 상태 — NOT_RUN

<a id="rif-04-t013"></a>

### RIF-04-T013 · 경제·기업 입지 매력도

- 관련 승인 정책 — [D-Q04](RIF-04_ATTRACTIVENESS.md#rif-04-d-q04) · [D-Q05](RIF-04_ATTRACTIVENESS.md#rif-04-d-q05) · [D-Q06](RIF-04_ATTRACTIVENESS.md#rif-04-d-q06)
- 조건 — 산업 집적 편익은 크지만 임대료 부담과 가용 사업 공간 제약이 있다.
- 기대 결과 — 입지 선호와 실제 진입·확장이 다르고, 같은 비용이나 혼잡을 다시 감점하지 않는다.
- 상태 — NOT_RUN

<a id="rif-04-t014"></a>

### RIF-04-T014 · 경제·기업 입지 매력도

- 관련 승인 정책 — [D-Q07](RIF-04_ATTRACTIVENESS.md#rif-04-d-q07) · [D-Q09](RIF-04_ATTRACTIVENESS.md#rif-04-d-q09) · [D-Q10](RIF-04_ATTRACTIVENESS.md#rif-04-d-q10)
- 조건 — 신규 사업장·기존 확장·이전·철수 및 취소된 계획이 함께 존재한다.
- 기대 결과 — 활동 단계별로 평가하며 이전과 신규 창출, 계획과 실가동·고용을 구분한다.
- 상태 — NOT_RUN

<a id="rif-04-t015"></a>

### RIF-04-T015 · 경제·기업 입지 매력도

- 관련 승인 정책 — [D-Q11](RIF-04_ATTRACTIVENESS.md#rif-04-d-q11) · [D-Q12](RIF-04_ATTRACTIVENESS.md#rif-04-d-q12)
- 조건 — 실제 경제 지표는 상승했지만 회사의 운송 실적은 그대로다.
- 기대 결과 — 실제 변화만 후속 평가하고 같은 시점 반복 성장·자동 운송·수익 보너스는 발생하지 않는다.
- 상태 — NOT_RUN

<a id="rif-04-t016"></a>

### RIF-04-T016 · 방문·관광 매력도

- 관련 승인 정책 — [E-Q01](RIF-04_ATTRACTIVENESS.md#rif-04-e-q01) · [E-Q02](RIF-04_ATTRACTIVENESS.md#rif-04-e-q02) · [E-Q03](RIF-04_ATTRACTIVENESS.md#rif-04-e-q03) · [E-Q04](RIF-04_ATTRACTIVENESS.md#rif-04-e-q04)
- 조건 — 계절 행사 종료와 평일·주말 시설 운영 조건 변화를 비교한다.
- 기대 결과 — 목적·시간별 선호와 실제 이용 가능성이 다르며 종료 행사 효과가 상시 매력도로 자동 남지 않는다.
- 상태 — NOT_RUN

<a id="rif-04-t017"></a>

### RIF-04-T017 · 방문·관광 매력도

- 관련 승인 정책 — [E-Q05](RIF-04_ATTRACTIVENESS.md#rif-04-e-q05) · [E-Q08](RIF-04_ATTRACTIVENESS.md#rif-04-e-q08) · [E-Q09](RIF-04_ATTRACTIVENESS.md#rif-04-e-q09)
- 조건 — 축제 희망 인원이 행사장과 교통의 수용 범위를 넘는 경우다.
- 기대 결과 — 잠재와 실제 참여를 구분하고 혼잡·대기·주민 부담은 실제 발생 범위에 반영한다.
- 상태 — NOT_RUN

<a id="rif-04-t018"></a>

### RIF-04-T018 · 방문·관광 매력도

- 관련 승인 정책 — [E-Q06](RIF-04_ATTRACTIVENESS.md#rif-04-e-q06) · [E-Q07](RIF-04_ATTRACTIVENESS.md#rif-04-e-q07) · [E-Q10](RIF-04_ATTRACTIVENESS.md#rif-04-e-q10)
- 조건 — 한 사람이 두 관광지를 방문하고 돌아오는 날이 다르며 한 차례 철도를 환승한다.
- 기대 결과 — 당일·체류, 고유 방문객·방문 횟수·편도 목적 이동·승차·회사 귀속은 서로 다르다. 대체 목적지를 중복 선택한 것으로 세지 않는다.
- 상태 — NOT_RUN

<a id="rif-04-t019"></a>

### RIF-04-T019 · 방문·관광 매력도

- 관련 승인 정책 — [E-Q11](RIF-04_ATTRACTIVENESS.md#rif-04-e-q11) · [E-Q12](RIF-04_ATTRACTIVENESS.md#rif-04-e-q12)
- 조건 — 행사 후 철도 이용 희망은 늘지만 해당 방향·시간의 운행 여유가 부족하다.
- 기대 결과 — 대체 수단·수송 여유를 거쳐 실제 확보한 실적만 반영하며 소비와 시설 확충은 자동 반복하지 않는다.
- 상태 — NOT_RUN

<a id="rif-04-t020"></a>

### RIF-04-T020 · 교통 접근성 및 철도 사업의 영향

- 관련 승인 정책 — [F-Q01](RIF-04_ATTRACTIVENESS.md#rif-04-f-q01) · [F-Q02](RIF-04_ATTRACTIVENESS.md#rif-04-f-q02) · [F-Q08](RIF-04_ATTRACTIVENESS.md#rif-04-f-q08)
- 조건 — 완공 후 미운행, 사업 취소, 그리고 기존 노선의 실제 배차 개선을 비교한다.
- 기대 결과 — 미제공 서비스는 실제 접근성을 높이지 않고 운영 조건 개선은 실제 도달 부담이 줄어든 범위에서 반영될 수 있다.
- 상태 — NOT_RUN

<a id="rif-04-t021"></a>

### RIF-04-T021 · 교통 접근성 및 철도 사업의 영향

- 관련 승인 정책 — [F-Q03](RIF-04_ATTRACTIVENESS.md#rif-04-f-q03) · [F-Q04](RIF-04_ATTRACTIVENESS.md#rif-04-f-q04) · [F-Q07](RIF-04_ATTRACTIVENESS.md#rif-04-f-q07)
- 조건 — 기존 대체수단이 충분한 업무지구와 새 관광지 접근이 생긴 지역을 비교한다.
- 기대 결과 — 목적별 활동 기회 및 교통망 기준선에 따라 추가 편익과 한계효과가 다를 수 있다.
- 상태 — NOT_RUN

<a id="rif-04-t022"></a>

### RIF-04-T022 · 교통 접근성 및 철도 사업의 영향

- 관련 승인 정책 — [F-Q05](RIF-04_ATTRACTIVENESS.md#rif-04-f-q05) · [F-Q06](RIF-04_ATTRACTIVENESS.md#rif-04-f-q06)
- 조건 — 평행 노선은 같은 일자리에 도달하며 환승 연결이 별도의 활동 기회를 연다.
- 기대 결과 — 같은 기회는 중복되지 않고 실제 시간과 환승 조건을 충족한 새 기회는 평가된다.
- 상태 — NOT_RUN

<a id="rif-04-t023"></a>

### RIF-04-T023 · 교통 접근성 및 철도 사업의 영향

- 관련 승인 정책 — [F-Q09](RIF-04_ATTRACTIVENESS.md#rif-04-f-q09) · [F-Q10](RIF-04_ATTRACTIVENESS.md#rif-04-f-q10) · [F-Q13](RIF-04_ATTRACTIVENESS.md#rif-04-f-q13)
- 조건 — 일회성 지연과 장기 감편·폐지, 다른 구역의 소음 영향을 비교한다.
- 기대 결과 — 대체수단과 지속성을 고려해 접근성을 재평가하고 편익과 부담의 영향권을 각각 유지한다.
- 상태 — NOT_RUN

<a id="rif-04-t024"></a>

### RIF-04-T024 · 교통 접근성 및 철도 사업의 영향

- 관련 승인 정책 — [F-Q11](RIF-04_ATTRACTIVENESS.md#rif-04-f-q11) · [F-Q12](RIF-04_ATTRACTIVENESS.md#rif-04-f-q12)
- 조건 — 공공 투자와 여러 회사의 서비스 개선이 겹쳤으며 플레이어 노선은 적자다.
- 기대 결과 — 관측 변화와 추정 기여를 구분하고 분리할 수 없는 몫을 확정하지 않는다. 평가가 손익·보조금을 자동 변경하지 않는다.
- 상태 — NOT_RUN

<a id="rif-04-t025"></a>

### RIF-04-T025 · 교통 접근성 및 철도 사업의 영향

- 관련 승인 정책 — [F-Q14](RIF-04_ATTRACTIVENESS.md#rif-04-f-q14)
- 조건 — 개통 직후 기존 통근 수단이 바뀌고, 후속 실제 전입으로 이동이 추가된다.
- 기대 결과 — 서로 다른 이동 효과는 허용하지만 동일 통근과 동일 접근성 편익을 반복 반영하지 않는다.
- 상태 — NOT_RUN

<a id="rif-04-t026"></a>

### RIF-04-T026 · 초기 매력도 및 동적 변화

- 관련 승인 정책 — [G-Q01](RIF-04_ATTRACTIVENESS.md#rif-04-g-q01) · [G-Q02](RIF-04_ATTRACTIVENESS.md#rif-04-g-q02) · [G-Q03](RIF-04_ATTRACTIVENESS.md#rif-04-g-q03) · [G-Q04](RIF-04_ATTRACTIVENESS.md#rif-04-g-q04)
- 조건 — 같은 시나리오 버전·설정·시드로 게임을 두 번 시작한다.
- 기대 결과 — 동일한 초기 상태와 일관된 주요 5년 이력을 얻는다. 과거 추세는 현재 수준 및 조건부 미래와 구분된다.
- 상태 — NOT_RUN

<a id="rif-04-t027"></a>

### RIF-04-T027 · 초기 매력도 및 동적 변화

- 관련 승인 정책 — [G-Q05](RIF-04_ATTRACTIVENESS.md#rif-04-g-q05) · [G-Q06](RIF-04_ATTRACTIVENESS.md#rif-04-g-q06) · [G-Q07](RIF-04_ATTRACTIVENESS.md#rif-04-g-q07)
- 조건 — 미해금 도시에서 플레이어와 독립된 시설 폐쇄가 발생하고 정기 평가와 해금이 뒤따른다.
- 기대 결과 — 해금 시점의 상태가 유지되고 한 사건이 갱신 때 중복 적용되지 않는다.
- 상태 — NOT_RUN

<a id="rif-04-t028"></a>

### RIF-04-T028 · 초기 매력도 및 동적 변화

- 관련 승인 정책 — [G-Q08](RIF-04_ATTRACTIVENESS.md#rif-04-g-q08) · [G-Q09](RIF-04_ATTRACTIVENESS.md#rif-04-g-q09)
- 조건 — 같은 규모의 일시 장애와 구조 변동을 비교한 뒤 서비스를 복구한다.
- 기대 결과 — 활동별 시차·지속성·실제 회복이 차등 반영되며 기업·주민이 자동 복귀하지 않는다.
- 상태 — NOT_RUN

<a id="rif-04-t029"></a>

### RIF-04-T029 · 초기 매력도 및 동적 변화

- 관련 승인 정책 — [G-Q10](RIF-04_ATTRACTIVENESS.md#rif-04-g-q10) · [G-Q11](RIF-04_ATTRACTIVENESS.md#rif-04-g-q11) · [G-Q12](RIF-04_ATTRACTIVENESS.md#rif-04-g-q12) · [G-Q13](RIF-04_ATTRACTIVENESS.md#rif-04-g-q13) · [G-Q14](RIF-04_ATTRACTIVENESS.md#rif-04-g-q14)
- 조건 — 현재 점수가 같은 두 도시의 가용 시설과 잔존 계약이 다르며 서로 다른 승인 시나리오 설정이 적용된다.
- 기대 결과 — 성장·정체·쇠퇴·회복은 실제 조건과 제약을 따른다. 과거 점수만의 숨은 보정이나 승인 밖 변동은 없다.
- 상태 — NOT_RUN

<a id="rif-04-t030"></a>

### RIF-04-T030 · 초기 매력도 및 동적 변화

- 관련 승인 정책 — [G-Q15](RIF-04_ATTRACTIVENESS.md#rif-04-g-q15)
- 조건 — 진행 중인 변화와 적용된 사건을 포함한 시점에서 저장하고 다시 불러온다.
- 기대 결과 — 실제 지역 상태·이력·진행 상태가 일치하고 이미 적용한 사건을 재실행하지 않는다.
- 상태 — NOT_RUN

<a id="rif-04-t031"></a>

### RIF-04-T031 · 매력도 정보 제공·조사·예측·이력

- 관련 승인 정책 — [H-Q01](RIF-04_ATTRACTIVENESS.md#rif-04-h-q01) · [H-Q02](RIF-04_ATTRACTIVENESS.md#rif-04-h-q02) · [H-Q08](RIF-04_ATTRACTIVENESS.md#rif-04-h-q08) · [H-Q09](RIF-04_ATTRACTIVENESS.md#rif-04-h-q09)
- 조건 — 미해금 도시의 공개값, 미확보·비공개·산정 불가 상태와 실제 0을 비교한다.
- 기대 결과 — 유형·상태가 구분되고 공개 열람으로 실제값이나 사업 권한을 얻지 않는다.
- 상태 — NOT_RUN

<a id="rif-04-t032"></a>

### RIF-04-T032 · 매력도 정보 제공·조사·예측·이력

- 관련 승인 정책 — [H-Q03](RIF-04_ATTRACTIVENESS.md#rif-04-h-q03) · [H-Q04](RIF-04_ATTRACTIVENESS.md#rif-04-h-q04) · [H-Q07](RIF-04_ATTRACTIVENESS.md#rif-04-h-q07) · [H-Q10](RIF-04_ATTRACTIVENESS.md#rif-04-h-q10)
- 조건 — 최근 확보한 오래된 정밀 보고서와 최신 간이 자료를 대조한다.
- 기대 결과 — 기준일·작성일·공개일·확보일, 최신성·신뢰도가 구분되고 당시 확보 이력과 추정 불확실성이 남는다.
- 상태 — NOT_RUN

<a id="rif-04-t033"></a>

### RIF-04-T033 · 매력도 정보 제공·조사·예측·이력

- 관련 승인 정책 — [H-Q05](RIF-04_ATTRACTIVENESS.md#rif-04-h-q05) · [H-Q06](RIF-04_ATTRACTIVENESS.md#rif-04-h-q06) · [H-Q07](RIF-04_ATTRACTIVENESS.md#rif-04-h-q07)
- 조건 — 승인된 범위의 구역·목적별 조사가 진행 중이며 조사 여건을 달리한다.
- 기대 결과 — 실제 자격·범위·기간·비용에 따른 완료 결과만 제공하고 정밀 조사도 실제값을 보장하지 않는다.
- 상태 — NOT_RUN

<a id="rif-04-t034"></a>

### RIF-04-T034 · 매력도 정보 제공·조사·예측·이력

- 관련 승인 정책 — [H-Q11](RIF-04_ATTRACTIVENESS.md#rif-04-h-q11) · [H-Q12](RIF-04_ATTRACTIVENESS.md#rif-04-h-q12) · [H-Q13](RIF-04_ATTRACTIVENESS.md#rif-04-h-q13)
- 조건 — 같은 외부 가정에서 사업 시행과 미시행의 전망을 비교한다.
- 기대 결과 — 조건·대상 기간·불확실성을 기록하고 미확인 기여·비공개 미래를 확정하지 않는다.
- 상태 — NOT_RUN

<a id="rif-04-t035"></a>

### RIF-04-T035 · 매력도 정보 제공·조사·예측·이력

- 관련 승인 정책 — [H-Q14](RIF-04_ATTRACTIVENESS.md#rif-04-h-q14) · [H-Q15](RIF-04_ATTRACTIVENESS.md#rif-04-h-q15) · [H-Q16](RIF-04_ATTRACTIVENESS.md#rif-04-h-q16)
- 조건 — 동등하지 않은 자료를 비교하고 비공개 실제값만 갱신한다.
- 기대 결과 — 순위 제한 사유가 남고 파생 결과·알림·전망에서 비공개 값이나 변화를 추론할 수 없다.
- 상태 — NOT_RUN

<a id="rif-04-t036"></a>

### RIF-04-T036 · 매력도 정보 제공·조사·예측·이력

- 관련 승인 정책 — [H-Q10](RIF-04_ATTRACTIVENESS.md#rif-04-h-q10) · [H-Q16](RIF-04_ATTRACTIVENESS.md#rif-04-h-q16)
- 조건 — 공개 점수 정정 이후 이전 투자 결정을 다시 조회한다.
- 기대 결과 — 정정 전후와 시점이 남고 과거 근거 및 실제 상태는 소급 변경되지 않는다.
- 상태 — NOT_RUN

<a id="open-questions"></a>

## 후속 미결 18개

| ID | 주제 | 남은 결정 | 연계 소관 | 상태 |
|---|---|---|---|---|
| RIF-04-OQ-01 | 지표의 원천과 평가 기준 | 생활·경제·교통·자연·사회·문화의 원천 자료와 지표 사전 | 지역 기획·RIF-01~03 | OPEN |
| RIF-04-OQ-02 | 가중치와 등급 | 목적별 중요도·최저 조건·잠정 범위·종합점·수치·보조 등급 기준 | 지역 기획·밸런스 | OPEN |
| RIF-04-OQ-03 | 공간과 집계 | 정확한 하위 구역·집계 및 비교 가능 범위 | REG-01·02·지역 기획 | OPEN |
| RIF-04-OQ-04 | 거주 상세 | 가구·인구 집단, 주택 공급·비용 부담·이동 선택 조건 | RIF-01·거주 기획 | OPEN |
| RIF-04-OQ-05 | 기업 입지 상세 | 산업과 자원 제약·사업 공간·시장·비용·이전·실제 고용의 세칙 | RIF-02·기업 기획 | OPEN |
| RIF-04-OQ-06 | 방문 상세 | 목적 유형·시설·행사·체류·수용 및 혼잡 세칙 | RIF-03·방문 기획 | OPEN |
| RIF-04-OQ-07 | 목적별 접근성 | 실질 접근성의 목적별 반영과 활동 기회 경계 | RIF-03·지역 기획 | OPEN |
| RIF-04-OQ-08 | 복수 노선 평가 | 중첩·보완·한계효과와 관련 매핑·계수 | RIF-03·교통 기획 | OPEN |
| RIF-04-OQ-09 | 외부효과와 기여 | 영향권·미시행 기준선·상호작용·추정 기여·산정 불가 조건 | 지역·교통·사업 기획 | OPEN |
| RIF-04-OQ-10 | 초기 상태와 5년 이력 | 초기 원천 값·시나리오 및 과거 이력 생성 규칙 | 지역 기획·시나리오 | OPEN |
| RIF-04-OQ-11 | 정기·사건 갱신 | 실행 순서·갱신 주기·중복 방지·충격 분류 | 지역 기획·개발 | OPEN |
| RIF-04-OQ-12 | 적응과 시나리오 | 적응·회복·수용 변화·외부 사건 조건·인피니트 승인 설정 | 지역 기획·HQ·개발 | OPEN |
| RIF-04-OQ-13 | 공개 범위와 이력 | 공개 항목·범위·주기·보존 기간·집계상 보호 | 지역 정보 기획 | OPEN |
| RIF-04-OQ-14 | 조사 수행과 품질 | 일반/상세 조사 가능 조건·자격·배정·비용·기간·오차 | 지역 기획·EMP·DPT·재무 | OPEN |
| RIF-04-OQ-15 | 전망·비교·알림·정정 | 전망 모델·재예측·비교 기준·알림 임계·정정 버전과 접근 보호 | 지역 정보 기획 | OPEN |
| RIF-04-OQ-16 | 시나리오 적용·세이브 전환 | 적용 시나리오·기능 채택·기존 세이브 전환 승인 | HQ·지역 기획·개발 | OPEN |
| RIF-04-OQ-17 | 제품 설계 | 실제 UI·저장 구조·성능 및 기술 인터페이스 | 디자인·개발 | OPEN |
| RIF-04-OQ-18 | 실제 검증 | 기대 사례의 자동·플레이 검증과 장기 밸런스 | 개발·디자인·HQ | OPEN |

[RIF-02 미결 20개](RIF-02-G_INTEGRATION_REVIEW.md#open-questions)와 [RIF-03 미결 24개](RIF-03-H_INTEGRATION_REVIEW.md#open-questions)는 후속 세칙을 유지한다. RIF-04 명세 게시로 그 항목을 일괄 종료하지 않는다. RIF-05 및 그 밖의 후속 착수, 제품 적용과 검증은 이 문서의 승인 범위가 아니다.

Agent-ID: AGT-PLN-0018
Task-ID: PLN-065
