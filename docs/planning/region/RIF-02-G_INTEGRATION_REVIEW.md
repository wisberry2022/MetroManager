# RIF-02-G · 통합 정합성 검토

v1.0 · PLN-061 · AGT-PLN-0014 · 2026-12-06 KST · 범용 POST-MVP · 승인 정책 72건 · 신규 정책 0건

[통합 명세](RIF-02_ECONOMY.md) · [결정 색인](RIF-02_DECISION_INDEX.md)

## 선행 및 내부 정합성

| 기준 | 문서 대조 결과 |
|---|---|
| [REG-00](REG-00_FOUNDATION.md) | 도시 사업 권한과 하위 통계 단위, 행정 소속과 지리 권역, 미해금 및 시나리오 경계 보존 |
| [RIF-00](RIF-00_FOUNDATION.md) | 실제·공개·조사·전망, 시점·신뢰도·누락, 권한·정정·집계와 철도 과대 귀속 방지 유지 |
| [RIF-01](RIF-01_POPULATION.md) | 거주지·활동지 분리, 공통 고용 상태, 초기화·이력, 독립 변화와 수송 분리 유지 |
| A·B·D·E 생산 | 동일 범위·시점·가격의 완전한 산업 합계와 완전한 하위 구역 합계를 각각 도시 GRDP와 대조. 부분 합계는 전체 또는 0이 아님 |
| C·D·E 고용 | 상주인구 = 대상 + 대상 외, 대상 = 경제활동 + 비경제활동, 경제활동 = 취업 + 실업, 전체 일자리 = 충원 + 미충원 |
| C·D·E 지역 관계 | 방향별 근무 관계 하나를 출발·도착 양쪽에서 대조. 닫힌 동일 범위와 1인 1주된 일자리 등의 가정이 맞을 때만 거주 취업자와 주된 일자리 충원을 대조해 일치시킬 수 있음. OD는 출근·철도 수송 아님 |
| E 변화 | 실질 접근성과 독립 요인, 이전과 신규 생산, 직접·간접 효과를 구분. 시차·제약·중복 및 동일 시점 순환을 확인 |
| F 열람 | 승인 정보만 조회·비교·알림. 전망 수정, 통계 정정, 실제 변화는 별개이며 당시 판단 근거 보존 |

승인 정책 사이 직접 충돌은 발견되지 않았다. 정책 문서 대조이며 제품 시험은 아니다.

## 경계 해석

| ID | 기존 정책의 적용 |
|---|---|
| BC-01 | 1인당 GRDP는 주민 평균 소득이 아니다. |
| BC-02 | 경제활동 대상 연령·자격의 실제 기준은 미확정이다. |
| BC-03 | 취업자는 사람, 일자리는 직위로 강제 일치시키지 않는다. |
| BC-04 | 건설 생산 기여와 운행 접근성은 별개다. |
| BC-05 | 동일 생산의 지역 간 이전은 전국 신규 생산이 아니다. |
| BC-06 | 가격·시점·집계 조건이 다른 수치는 동등 순위에 포함하지 않는다. |
| BC-07 | 근거가 없으면 철도 경제 기여율을 확정하지 않는다. |
| BC-08 | 인피니트의 실제 설정 항목과 범위는 미확정이다. |

<a id="expected-cases"></a>

## 기대 검증 사례 48건

이 사례는 향후 제품 검증에 사용한다. 하나의 사례가 여러 정책을 대조할 수 있다.

| 사례 | 연결 정책 | 기대 결과 | 제품 검증 |
|---|---|---|---|
| RIF-02-T01 | [A-Q02](RIF-02-A_ECONOMY_DEFINITION.md#rif-02-a-q02) · [E-Q08](RIF-02-E_ECONOMY_DYNAMICS.md#rif-02-e-q08) | 철도 회사 매출 전체를 GRDP에 넣지 않는다. | NOT_RUN |
| RIF-02-T02 | [A-Q02](RIF-02-A_ECONOMY_DEFINITION.md#rif-02-a-q02) · [B-Q02](RIF-02-B_INDUSTRY_STRUCTURE.md#rif-02-b-q02) · [E-Q03](RIF-02-E_ECONOMY_DYNAMICS.md#rif-02-e-q03) | 동일 범위 완전 산업 합계가 도시 규모와 일치한다. | NOT_RUN |
| RIF-02-T03 | [A-Q03](RIF-02-A_ECONOMY_DEFINITION.md#rif-02-a-q03) · [B-Q05](RIF-02-B_INDUSTRY_STRUCTURE.md#rif-02-b-q05) · [D-Q04](RIF-02-D_INITIAL_ECONOMY.md#rif-02-d-q04) | 완전 하위 구역 합계가 도시 전체와 일치한다. | NOT_RUN |
| RIF-02-T04 | [A-Q04](RIF-02-A_ECONOMY_DEFINITION.md#rif-02-a-q04) · [A-Q05](RIF-02-A_ECONOMY_DEFINITION.md#rif-02-a-q05) | 1인당 GRDP는 주민 평균 소득이 아니다. | NOT_RUN |
| RIF-02-T05 | [A-Q06](RIF-02-A_ECONOMY_DEFINITION.md#rif-02-a-q06) · [F-Q11](RIF-02-F_ECONOMY_INFORMATION.md#rif-02-f-q11) | 성장률은 공통 가격 기준을 적용한다. | NOT_RUN |
| RIF-02-T06 | [A-Q08](RIF-02-A_ECONOMY_DEFINITION.md#rif-02-a-q08) | 행정 소속 기준으로 상위 생산을 중복 없이 집계한다. | NOT_RUN |
| RIF-02-T07 | [A-Q08](RIF-02-A_ECONOMY_DEFINITION.md#rif-02-a-q08) · [B-Q10](RIF-02-B_INDUSTRY_STRUCTURE.md#rif-02-b-q10) | 누락 생산을 0 또는 전체 합계로 처리하지 않는다. | NOT_RUN |
| RIF-02-T08 | [B-Q01](RIF-02-B_INDUSTRY_STRUCTURE.md#rif-02-b-q01) · [B-Q02](RIF-02-B_INDUSTRY_STRUCTURE.md#rif-02-b-q02) | 대분류와 세부 분류를 함께 더해 중복 집계하지 않는다. | NOT_RUN |
| RIF-02-T09 | [B-Q02](RIF-02-B_INDUSTRY_STRUCTURE.md#rif-02-b-q02) | 총생산 0 또는 미확인 시 구성 비율을 임의 산출하지 않는다. | NOT_RUN |
| RIF-02-T10 | [B-Q03](RIF-02-B_INDUSTRY_STRUCTURE.md#rif-02-b-q03) · [E-Q04](RIF-02-E_ECONOMY_DYNAMICS.md#rif-02-e-q04) | 동일한 산업의 생산 비중과 고용 비중이 다를 수 있다. | NOT_RUN |
| RIF-02-T11 | [B-Q04](RIF-02-B_INDUSTRY_STRUCTURE.md#rif-02-b-q04) · [B-Q07](RIF-02-B_INDUSTRY_STRUCTURE.md#rif-02-b-q07) | 복수 경제 특성과 시간에 따른 특성 변화가 가능하며 사업 권한은 자동 변경되지 않는다. | NOT_RUN |
| RIF-02-T12 | [B-Q05](RIF-02-B_INDUSTRY_STRUCTURE.md#rif-02-b-q05) · [D-Q04](RIF-02-D_INITIAL_ECONOMY.md#rif-02-d-q04) | 같은 도시라도 구역별 산업 구성이 다를 수 있다. | NOT_RUN |
| RIF-02-T13 | [A-Q07](RIF-02-A_ECONOMY_DEFINITION.md#rif-02-a-q07) · [B-Q06](RIF-02-B_INDUSTRY_STRUCTURE.md#rif-02-b-q06) | 산업 활동은 잠재 수요 입력이며 실제 수송을 보장하지 않는다. | NOT_RUN |
| RIF-02-T14 | [B-Q10](RIF-02-B_INDUSTRY_STRUCTURE.md#rif-02-b-q10) · [F-Q02](RIF-02-F_ECONOMY_INFORMATION.md#rif-02-f-q02) · [F-Q12](RIF-02-F_ECONOMY_INFORMATION.md#rif-02-f-q12) | 총계·부분값·알림으로 비공개 산업값을 노출하지 않는다. | NOT_RUN |
| RIF-02-T15 | [C-Q01](RIF-02-C_EMPLOYMENT_COMMUTING.md#rif-02-c-q01) | 연령만으로 취업·실업을 판정하지 않는다. | NOT_RUN |
| RIF-02-T16 | [C-Q02](RIF-02-C_EMPLOYMENT_COMMUTING.md#rif-02-c-q02) · [D-Q05](RIF-02-D_INITIAL_ECONOMY.md#rif-02-d-q05) | 취업·실업·비경제활동·대상 외를 대조하여 전체 상주인구와 일치시킨다. | NOT_RUN |
| RIF-02-T17 | [C-Q03](RIF-02-C_EMPLOYMENT_COMMUTING.md#rif-02-c-q03) · [C-Q04](RIF-02-C_EMPLOYMENT_COMMUTING.md#rif-02-c-q04) | 거주 취업자와 사업장 일자리 수 차이를 허용한다. | NOT_RUN |
| RIF-02-T18 | [C-Q04](RIF-02-C_EMPLOYMENT_COMMUTING.md#rif-02-c-q04) · [D-Q06](RIF-02-D_INITIAL_ECONOMY.md#rif-02-d-q06) | 충원 일자리는 전체 일자리를 초과하지 않는다. | NOT_RUN |
| RIF-02-T19 | [C-Q05](RIF-02-C_EMPLOYMENT_COMMUTING.md#rif-02-c-q05) | 분모 0 또는 입력 누락은 0%가 아니라 산출 불가다. | NOT_RUN |
| RIF-02-T20 | [C-Q06](RIF-02-C_EMPLOYMENT_COMMUTING.md#rif-02-c-q06) · [C-Q07](RIF-02-C_EMPLOYMENT_COMMUTING.md#rif-02-c-q07) | 동일 OD의 유출·유입 기록이 일치한다. | NOT_RUN |
| RIF-02-T21 | [C-Q07](RIF-02-C_EMPLOYMENT_COMMUTING.md#rif-02-c-q07) · [C-Q08](RIF-02-C_EMPLOYMENT_COMMUTING.md#rif-02-c-q08) | 복수 일자리 등의 범위 차이를 임의 보정하지 않는다. | NOT_RUN |
| RIF-02-T22 | [C-Q08](RIF-02-C_EMPLOYMENT_COMMUTING.md#rif-02-c-q08) · [C-Q09](RIF-02-C_EMPLOYMENT_COMMUTING.md#rif-02-c-q09) | 취업 상태와 매일 사업장 출근을 동일시하지 않는다. | NOT_RUN |
| RIF-02-T23 | [C-Q11](RIF-02-C_EMPLOYMENT_COMMUTING.md#rif-02-c-q11) · [A-Q07](RIF-02-A_ECONOMY_DEFINITION.md#rif-02-a-q07) | 통근 관계 인원을 열차 수송량으로 직접 전환하지 않는다. | NOT_RUN |
| RIF-02-T24 | [D-Q01](RIF-02-D_INITIAL_ECONOMY.md#rif-02-d-q01) · [D-Q09](RIF-02-D_INITIAL_ECONOMY.md#rif-02-d-q09) · [D-Q10](RIF-02-D_INITIAL_ECONOMY.md#rif-02-d-q10) | 승인된 고정·가변 조건을 보존하며 경제 규모로 교통·매력도를 강제하지 않는다. | NOT_RUN |
| RIF-02-T25 | [D-Q02](RIF-02-D_INITIAL_ECONOMY.md#rif-02-d-q02) · [D-Q03](RIF-02-D_INITIAL_ECONOMY.md#rif-02-d-q03) | 동일 인구라도 도시·산업 특성에 따라 다른 경제 규모를 설정할 수 있다. | NOT_RUN |
| RIF-02-T26 | [D-Q05](RIF-02-D_INITIAL_ECONOMY.md#rif-02-d-q05) · [C-Q02](RIF-02-C_EMPLOYMENT_COMMUTING.md#rif-02-c-q02) | 인구·경제가 공통 초기 경제활동 상태를 참조한다. | NOT_RUN |
| RIF-02-T27 | [D-Q06](RIF-02-D_INITIAL_ECONOMY.md#rif-02-d-q06) · [D-Q07](RIF-02-D_INITIAL_ECONOMY.md#rif-02-d-q07) · [C-Q07](RIF-02-C_EMPLOYMENT_COMMUTING.md#rif-02-c-q07) | 초기 거주 취업자·충원과 방향별 근무 관계를 대조한다. | NOT_RUN |
| RIF-02-T28 | [A-Q04](RIF-02-A_ECONOMY_DEFINITION.md#rif-02-a-q04) · [D-Q08](RIF-02-D_INITIAL_ECONOMY.md#rif-02-d-q08) · [F-Q09](RIF-02-F_ECONOMY_INFORMATION.md#rif-02-f-q09) | 초기 5년 이력은 시나리오 역사로서 초기 상태와 정합하며 플레이어 실적이 아니다. | NOT_RUN |
| RIF-02-T29 | [D-Q11](RIF-02-D_INITIAL_ECONOMY.md#rif-02-d-q11) · [D-Q12](RIF-02-D_INITIAL_ECONOMY.md#rif-02-d-q12) · [B-Q08](RIF-02-B_INDUSTRY_STRUCTURE.md#rif-02-b-q08) | 불러오기·해금으로 기준선을 재생성하지 않으며 세계 내 미해금 도시의 기본값이 존재한다. | NOT_RUN |
| RIF-02-T30 | [D-Q13](RIF-02-D_INITIAL_ECONOMY.md#rif-02-d-q13) | 필수 오류는 정상 초기화 불가, 선택 정보 누락은 별도 상태다. | NOT_RUN |
| RIF-02-T31 | [A-Q01](RIF-02-A_ECONOMY_DEFINITION.md#rif-02-a-q01) · [E-Q01](RIF-02-E_ECONOMY_DYNAMICS.md#rif-02-e-q01) · [E-Q02](RIF-02-E_ECONOMY_DYNAMICS.md#rif-02-e-q02) · [E-Q13](RIF-02-E_ECONOMY_DYNAMICS.md#rif-02-e-q13) | 플레이어 미개입 도시도 독립 요인에 따라 변하고 승인된 공통 환경에도 차등 반응할 수 있다. | NOT_RUN |
| RIF-02-T32 | [E-Q03](RIF-02-E_ECONOMY_DYNAMICS.md#rif-02-e-q03) · [B-Q07](RIF-02-B_INDUSTRY_STRUCTURE.md#rif-02-b-q07) | 도시 성장 중 특정 산업이 침체할 수 있다. | NOT_RUN |
| RIF-02-T33 | [E-Q04](RIF-02-E_ECONOMY_DYNAMICS.md#rif-02-e-q04) · [E-Q06](RIF-02-E_ECONOMY_DYNAMICS.md#rif-02-e-q06) · [C-Q10](RIF-02-C_EMPLOYMENT_COMMUTING.md#rif-02-c-q10) | 생산이 늘거나 접근성이 개선돼도 신규 일자리의 즉시 완전 충원을 보장하지 않는다. | NOT_RUN |
| RIF-02-T34 | [E-Q07](RIF-02-E_ECONOMY_DYNAMICS.md#rif-02-e-q07) | 운행 없는 시설 완공만으로 접근성 보너스를 부여하지 않는다. | NOT_RUN |
| RIF-02-T35 | [E-Q08](RIF-02-E_ECONOMY_DYNAMICS.md#rif-02-e-q08) · [B-Q09](RIF-02-B_INDUSTRY_STRUCTURE.md#rif-02-b-q09) | 타 산업에 귀속한 증가분을 철도 기여로 다시 합산하지 않는다. | NOT_RUN |
| RIF-02-T36 | [E-Q09](RIF-02-E_ECONOMY_DYNAMICS.md#rif-02-e-q09) · [E-Q12](RIF-02-E_ECONOMY_DYNAMICS.md#rif-02-e-q12) | 개통 또는 중단 시 효과를 즉시 전량 변경하지 않고 서비스 회복 가능성을 유지한다. | NOT_RUN |
| RIF-02-T37 | [E-Q10](RIF-02-E_ECONOMY_DYNAMICS.md#rif-02-e-q10) | 중복 시설만으로 무제한 성장이 발생하지 않는다. | NOT_RUN |
| RIF-02-T38 | [E-Q11](RIF-02-E_ECONOMY_DYNAMICS.md#rif-02-e-q11) | 동일 생산의 지역 이전은 전국 신규 생산이 아니다. | NOT_RUN |
| RIF-02-T39 | [E-Q05](RIF-02-E_ECONOMY_DYNAMICS.md#rif-02-e-q05) · [E-Q15](RIF-02-E_ECONOMY_DYNAMICS.md#rif-02-e-q15) | 경제·인구·교통·매력도 효과를 동일 시점에 반복 증폭하지 않는다. | NOT_RUN |
| RIF-02-T40 | [E-Q14](RIF-02-E_ECONOMY_DYNAMICS.md#rif-02-e-q14) · [B-Q08](RIF-02-B_INDUSTRY_STRUCTURE.md#rif-02-b-q08) | 해금 전의 경제 상태와 이력을 보존한다. | NOT_RUN |
| RIF-02-T41 | [F-Q01](RIF-02-F_ECONOMY_INFORMATION.md#rif-02-f-q01) · [F-Q02](RIF-02-F_ECONOMY_INFORMATION.md#rif-02-f-q02) · [C-Q12](RIF-02-C_EMPLOYMENT_COMMUTING.md#rif-02-c-q12) | 미해금 지역에서도 열람 가능한 공개 자료를 볼 수 있다. | NOT_RUN |
| RIF-02-T42 | [F-Q04](RIF-02-F_ECONOMY_INFORMATION.md#rif-02-f-q04) · [F-Q05](RIF-02-F_ECONOMY_INFORMATION.md#rif-02-f-q05) | 일반 조사와 사업 상세 조사 조건을 구별하며 중첩 역세권을 중복 합산하지 않는다. | NOT_RUN |
| RIF-02-T43 | [F-Q03](RIF-02-F_ECONOMY_INFORMATION.md#rif-02-f-q03) | 실제 변화 시점과 통계 기준·산출·공개·확보 시점이 다를 수 있다. | NOT_RUN |
| RIF-02-T44 | [F-Q06](RIF-02-F_ECONOMY_INFORMATION.md#rif-02-f-q06) | 확정·추정·범위·누락·제한과 확인된 0을 구별한다. | NOT_RUN |
| RIF-02-T45 | [F-Q07](RIF-02-F_ECONOMY_INFORMATION.md#rif-02-f-q07) · [F-Q08](RIF-02-F_ECONOMY_INFORMATION.md#rif-02-f-q08) | 조건부 전망을 미래 실제값으로 보지 않고 주요 종전 전망을 보존한다. | NOT_RUN |
| RIF-02-T46 | [F-Q09](RIF-02-F_ECONOMY_INFORMATION.md#rif-02-f-q09) · [F-Q10](RIF-02-F_ECONOMY_INFORMATION.md#rif-02-f-q10) | 핵심 이력과 정정 전후 및 당시 판단 근거를 보존한다. | NOT_RUN |
| RIF-02-T47 | [F-Q11](RIF-02-F_ECONOMY_INFORMATION.md#rif-02-f-q11) · [F-Q12](RIF-02-F_ECONOMY_INFORMATION.md#rif-02-f-q12) | 동등 비교 조건 및 알림의 열람 권한을 지킨다. | NOT_RUN |
| RIF-02-T48 | [E-Q16](RIF-02-E_ECONOMY_DYNAMICS.md#rif-02-e-q16) · [F-Q13](RIF-02-F_ECONOMY_INFORMATION.md#rif-02-f-q13) | 근거 없는 철도 기여율 또는 자동 보상을 제공하지 않는다. | NOT_RUN |

<a id="open-questions"></a>

## 미결 사항 20개 묶음

제품 적용에 필요한 후속 세칙이며 기존 승인을 보류로 되돌리지 않는다.

| ID | 미결 | 후속 검토 |
|---|---|---|
| OQ-01 | 세부 산업 분류 목록 및 코드 | 경제 상세 데이터 |
| OQ-02 | 도시별 초기 경제 규모·산업 구성 | 시나리오·지역 데이터 |
| OQ-03 | 공통 가격 기준 및 화폐 표현 | 경제·재무 기획 |
| OQ-04 | 경제활동 대상 연령 및 자격 | 인구·경제 상세 기획 |
| OQ-05 | 산업별 생산성 및 노동 수요 계수 | 경제 밸런싱 |
| OQ-06 | 직종·근무 형태·복수 일자리 적용 | 고용 상세 기획 |
| OQ-07 | 초기 통근 관계·실제 이동 경로 | RIF-03·REG-02 |
| OQ-08 | 경제 성장·침체·회복 산식 | 경제 변화 상세 기획 |
| OQ-09 | 철도 접근성 평가 및 영향 계수 | RIF-03 |
| OQ-10 | 경제 반응 시차·지속성·수용 제약 | 지역 발전 상세 기획 |
| OQ-11 | 전국 경기 순환 및 경제 이벤트 | 시나리오·이벤트 기획 |
| OQ-12 | 경제·인구·지역 매력도의 영향 관계 | RIF-04 및 통합 기획 |
| OQ-13 | 철도 산업 생산 귀속 및 경제 기여 산출 | 경제·재무·사업 기획 |
| OQ-14 | 조사 비용·기간·직원 자격 | 조사 시스템·EMP |
| OQ-15 | 경제 전망 모델 및 신뢰도 | 정보 상세 기획 |
| OQ-16 | 정보별 공개·기록·갱신 주기 | RIF 정보 갱신 |
| OQ-17 | 상세 이력 보존 기간 및 정정 처리 세칙 | RIF 이력 관리 |
| OQ-18 | 경영 보고·알림 임계값 | 경영 보고 기획 |
| OQ-19 | 인피니트 경제 설정 항목 및 허용 범위 | 인피니트 기획 |
| OQ-20 | 시나리오 적용·기존 세이브 전환·제품 검증 | 적용 및 구현 승인 |

## 담당 경계

REG는 승인 공간·권한 단위, RIF-03은 이동·접근성·수송, RIF-04는 매력도를 담당한다. EMP는 조사 인력과 회사 채용, 재무·사업은 회사 정산 및 평가·승인을 맡는다. 디자인은 정보 표현, 개발은 데이터·실행·제품 검증, HQ는 부서 간 적용 범위를 조정한다.
