# RIF-06-H · 통합 정합성 검토

PLN-070 · AGT-PLN-0023 · 2026-12-08 KST · 신규 승인 정책 0건 · 기획 정적 검토

[승인 정본](RIF-06_UPDATE_AND_HISTORY.md) · [결정 색인](RIF-06_DECISION_INDEX.md) · [작업 티켓](../tasks/PLN-070_RIF06_UPDATE_AND_HISTORY.md)

A~G의 OWNER 승인 98건은 모두 B안이며 결정 보류는 없다. 통합 검토에서 아래 기준선의 변경을 요구하는 충돌은 확인하지 않았다. 기대 검증의 NOT_RUN과 후속 미결 OPEN은 정책 승인 상태와 별개다.

| 선행 기준 | 정합성과 책임 경계 |
|---|---|
| [REG-00](REG-00_FOUNDATION.md) 및 REG-01·02 | 전국 유지와 차등 갱신은 행정 소속, 지도·경계, 열람, 해금, 개별 사업 승인을 새로 정하지 않는다. 실제 공간·망 원본은 REG와 소관 시스템이 제공한다. |
| [RIF-00](RIF-00_FOUNDATION.md) | 실제·공개·조사·전망과 기준·생산·공개·확보·사용을 분리한다. 부분·미확보·비공개를 0으로 바꾸거나 집계·비교·알림으로 노출하지 않는다. |
| [RIF-01](RIF-01_POPULATION.md) · [RIF-02](RIF-02_ECONOMY.md) | 상주·유동 및 실제 이동, 생산지·일자리·회사 회계를 구분한다. 소재지 이전과 전체 순증, 월간 흐름과 분기·연간 결과를 중복 계상하지 않는다. |
| [RIF-03](RIF-03_TRANSPORT.md) · [RIF-04](RIF-04_ATTRACTIVENESS.md) | 실제 서비스·실질 접근, 잠재·실제 수송, 목적별 선호·실제 성과를 분리한다. 효과의 귀속·재귀·동일 효과의 재가산을 방지한다. |
| [RIF-05](RIF-05_SUBREGION.md) | 하위 구역 상세가 차등이어도 당시 경계·정의·원본을 보존한다. 호환되지 않는 단위를 임의로 배분하거나 실제 성장으로 보고하지 않는다. |
| [DPT-04](../department/DPT-04_DEPARTMENT_EFFECTS.md) · EMP·사업·정산 | 승인된 실제 결과만 각각의 경로와 범위에서 참조한다. 사업·조사 자격, 인력, 장부 및 별도 효과 경로의 소유권·매핑·수치는 바뀌지 않는다. |
| 기존 MVP·C01 및 세이브 | 범용 POST-MVP 정책이다. 시나리오 채택·마이그레이션·제품 적용·시험은 별도다. |

### 교차 경계 사례

월 경계에 실제 노선이 중단되고 대체 서비스가 동시에 시작하는 경우, 직전 월은 기존 귀속으로 마감하고 각 사건의 실제 효력은 한 번만 반영한다. 현재 제약과 대체 서비스를 함께 반영한 환경에서 접근성을 평가한다. 내부 효과가 곧바로 공표되거나 회사가 확보한 자료가 되지 않는다. 이후 실제 이동·경제 변화는 승인된 경로에 따르며 통계 정정이 이미 확정된 계약이나 정산을 자동 변경하지 않는다.

<a id="expected-cases"></a>

## 기대 검증 56건

기대 사례의 조건은 검증용이다. 적용 데이터·도시 지정 또는 구현을 승인하지 않는다.

| 사례 ID | 주제 | 연결 정책 | 조건과 기대 결과 | 제품 실행 |
|---|---|---|---|---|
| <a id="rif-06-tc01"></a>RIF-06-TC01 | 잠긴 지역의 기본 상태 | [RIF-06-A-Q01](RIF-06-A_UPDATE_FOUNDATION.md#rif-06-a-q01) · [RIF-06-B-Q03](RIF-06-B_ACTIVATION_LEVELS.md#rif-06-b-q03) | 사업 미해금 두 지역에서 여러 갱신 주기를 넘긴다. 각각의 기존 L0 상태가 계속 변하고 회사 권한은 그대로다. | NOT_RUN |
| <a id="rif-06-tc02"></a>RIF-06-TC02 | 게임 시간만 진행 기준 | [RIF-06-A-Q02](RIF-06-A_UPDATE_FOUNDATION.md#rif-06-a-q02) · [RIF-06-A-Q07](RIF-06-A_UPDATE_FOUNDATION.md#rif-06-a-q07) | 서로 다른 현실 경과로 같은 게임 일수를 진행한다. 동일한 승인 입력이면 같은 기간이 처리된다. | NOT_RUN |
| <a id="rif-06-tc03"></a>RIF-06-TC03 | 일시정지 | [RIF-06-A-Q02](RIF-06-A_UPDATE_FOUNDATION.md#rif-06-a-q02) · [RIF-06-A-Q07](RIF-06-A_UPDATE_FOUNDATION.md#rif-06-a-q07) | 정지한 상태로 현실 시간이 경과한다. 게임 시간의 월간 갱신이나 공개가 진행되지 않는다. | NOT_RUN |
| <a id="rif-06-tc04"></a>RIF-06-TC04 | 실제와 공개의 분리 | [RIF-06-A-Q03](RIF-06-A_UPDATE_FOUNDATION.md#rif-06-a-q03) · [RIF-06-E-Q01](RIF-06-E_INFORMATION_TIMING.md#rif-06-e-q01) | 월말에 실제 인구가 바뀐다. 아직 발표할 때가 아니면 실제값만 바뀌고 공개·회사 정보는 이전 상태다. | NOT_RUN |
| <a id="rif-06-tc05"></a>RIF-06-TC05 | 철도 없는 지역 자체 변화 | [RIF-06-A-Q04](RIF-06-A_UPDATE_FOUNDATION.md#rif-06-a-q04) · [RIF-06-A-Q05](RIF-06-A_UPDATE_FOUNDATION.md#rif-06-a-q05) · [RIF-06-G-Q18](RIF-06-G_UPDATE_SEQUENCE.md#rif-06-g-q18) | 서비스 변화가 없는 지역의 승인된 자연·경제 변화가 진행된다. 철도 기여로 표시되지 않는다. | NOT_RUN |
| <a id="rif-06-tc06"></a>RIF-06-TC06 | MVP·C01 보존 | [RIF-06-A-Q08](RIF-06-A_UPDATE_FOUNDATION.md#rif-06-a-q08) | 별도 적용 승인 없이 기존 MVP·C01 세이브를 사용한다. RIF-06 규칙·초기값·이력으로 자동 이행하지 않는다. | NOT_RUN |
| <a id="rif-06-tc07"></a>RIF-06-TC07 | L0 공통 기준 | [RIF-06-A-Q01](RIF-06-A_UPDATE_FOUNDATION.md#rif-06-a-q01) · [RIF-06-B-Q01](RIF-06-B_ACTIVATION_LEVELS.md#rif-06-b-q01) · [RIF-06-B-Q03](RIF-06-B_ACTIVATION_LEVELS.md#rif-06-b-q03) | 세계의 모든 지역에 핵심 인구·경제·교통·매력도와 필요한 상호작용 참조가 유지된다. | NOT_RUN |
| <a id="rif-06-tc08"></a>RIF-06-TC08 | 필요한 범위의 L1 | [RIF-06-B-Q01](RIF-06-B_ACTIVATION_LEVELS.md#rif-06-b-q01) · [RIF-06-B-Q04](RIF-06-B_ACTIVATION_LEVELS.md#rif-06-b-q04) · [RIF-06-B-Q06](RIF-06-B_ACTIVATION_LEVELS.md#rif-06-b-q06) | 특정 OD 또는 하위 구역의 확장이 필요하다. 승인 대상만 확장되고 나머지는 기존 수준이다. | NOT_RUN |
| <a id="rif-06-tc09"></a>RIF-06-TC09 | 실제 사업과 L2 | [RIF-06-B-Q01](RIF-06-B_ACTIVATION_LEVELS.md#rif-06-b-q01) · [RIF-06-B-Q05](RIF-06-B_ACTIVATION_LEVELS.md#rif-06-b-q05) | 승인된 사업 준비·공사·운영에 필요한 상세만 생기며 시설·운영·정산은 정본을 참조한다. | NOT_RUN |
| <a id="rif-06-tc10"></a>RIF-06-TC10 | 해금과 단계·권한 | [RIF-06-B-Q02](RIF-06-B_ACTIVATION_LEVELS.md#rif-06-b-q02) · [RIF-06-B-Q06](RIF-06-B_ACTIVATION_LEVELS.md#rif-06-b-q06) · [RIF-06-B-Q12](RIF-06-B_ACTIVATION_LEVELS.md#rif-06-b-q12) | 도시 열람권이나 해금만 부여한다. L2, 개별 사업 승인 및 비공개 열람권이 자동 발생하지 않는다. | NOT_RUN |
| <a id="rif-06-tc11"></a>RIF-06-TC11 | 실제 상호작용 발자국 | [RIF-06-A-Q04](RIF-06-A_UPDATE_FOUNDATION.md#rif-06-a-q04) · [RIF-06-B-Q07](RIF-06-B_ACTIVATION_LEVELS.md#rif-06-b-q07) · [RIF-06-D-Q06](RIF-06-D_EVENT_UPDATES.md#rif-06-d-q06) | 직접 연결 지역과 관계없는 인접 지역을 비교한다. 승인된 실제 영향 범위만 재평가된다. | NOT_RUN |
| <a id="rif-06-tc12"></a>RIF-06-TC12 | 하향과 의무·보호 | [RIF-06-A-Q06](RIF-06-A_UPDATE_FOUNDATION.md#rif-06-a-q06) · [RIF-06-B-Q08](RIF-06-B_ACTIVATION_LEVELS.md#rif-06-b-q08) · [RIF-06-B-Q09](RIF-06-B_ACTIVATION_LEVELS.md#rif-06-b-q09) · [RIF-06-F-Q14](RIF-06-F_HISTORY_RETENTION.md#rif-06-f-q14) · [RIF-06-F-Q16](RIF-06-F_HISTORY_RETENTION.md#rif-06-f-q16) | 활동 수요가 사라질 때 의무·상호작용·보존을 확인하며 권한과 H2를 지우지 않는다. | NOT_RUN |
| <a id="rif-06-tc13"></a>RIF-06-TC13 | 하위 구역 혼합 수준 | [RIF-06-B-Q10](RIF-06-B_ACTIVATION_LEVELS.md#rif-06-b-q10) · [RIF-06-C-Q09](RIF-06-C_UPDATE_FREQUENCY.md#rif-06-c-q09) · [RIF-06-G-Q15](RIF-06-G_UPDATE_SEQUENCE.md#rif-06-g-q15) | 동일 정의의 도시 집계와 서로 다른 상세도의 하위 구역을 비교한다. 호환 범위를 맞추고 누락을 임의 배분하지 않는다. | NOT_RUN |
| <a id="rif-06-tc14"></a>RIF-06-TC14 | 운영 주체별 복제 금지 | [RIF-06-B-Q11](RIF-06-B_ACTIVATION_LEVELS.md#rif-06-b-q11) | 두 주체의 상세 요청이 겹친다. 필요 범위는 합쳐지고 도시 상태는 하나다. | NOT_RUN |
| <a id="rif-06-tc15"></a>RIF-06-TC15 | 모든 수준의 월간 인구 | [RIF-06-C-Q01](RIF-06-C_UPDATE_FREQUENCY.md#rif-06-c-q01) · [RIF-06-C-Q02](RIF-06-C_UPDATE_FREQUENCY.md#rif-06-c-q02) · [RIF-06-C-Q03](RIF-06-C_UPDATE_FREQUENCY.md#rif-06-c-q03) | L0·L1·L2에서 월 경계를 지나면 각각 인구를 월간 갱신한다. | NOT_RUN |
| <a id="rif-06-tc16"></a>RIF-06-TC16 | 구성과 이중 계상 | [RIF-06-C-Q04](RIF-06-C_UPDATE_FREQUENCY.md#rif-06-c-q04) · [RIF-06-C-Q05](RIF-06-C_UPDATE_FREQUENCY.md#rif-06-c-q05) | 월간 연령 이동·연간 요약·일간 유동을 함께 처리한다. 구성과 총계가 맞고 유동 인구는 상주인구에 더하지 않는다. | NOT_RUN |
| <a id="rif-06-tc17"></a>RIF-06-TC17 | 월간 지역 경제 | [RIF-06-C-Q06](RIF-06-C_UPDATE_FREQUENCY.md#rif-06-c-q06) · [RIF-06-G-Q08](RIF-06-G_UPDATE_SEQUENCE.md#rif-06-g-q08) | 회사 일일 회계가 변해도 지역 핵심 경제활동을 곧바로 같은 액수로 변경하지 않는다. | NOT_RUN |
| <a id="rif-06-tc18"></a>RIF-06-TC18 | 생산과 GRDP 집계 | [RIF-06-C-Q07](RIF-06-C_UPDATE_FREQUENCY.md#rif-06-c-q07) · [RIF-06-F-Q10](RIF-06-F_HISTORY_RETENTION.md#rif-06-f-q10) | 월간 생산 흐름을 같은 가격·범위로 분기 및 연에 집계한다. 연율·겹치는 기간은 중복 합산하지 않는다. | NOT_RUN |
| <a id="rif-06-tc19"></a>RIF-06-TC19 | 잠재 수요 주기 | [RIF-06-C-Q09](RIF-06-C_UPDATE_FREQUENCY.md#rif-06-c-q09) | L0 월간, L1 주간, L2 일간의 실행 차이에도 승인 OD 관계가 유지된다. | NOT_RUN |
| <a id="rif-06-tc20"></a>RIF-06-TC20 | 시간대 배분과 중복 | [RIF-06-C-Q05](RIF-06-C_UPDATE_FREQUENCY.md#rif-06-c-q05) · [RIF-06-C-Q10](RIF-06-C_UPDATE_FREQUENCY.md#rif-06-c-q10) | 동일한 일간 수요에 시간대·요일·계절 프로필을 적용한다. 같은 수요를 다시 더하지 않는다. | NOT_RUN |
| <a id="rif-06-tc21"></a>RIF-06-TC21 | 물리 제약과 선호 | [RIF-06-C-Q08](RIF-06-C_UPDATE_FREQUENCY.md#rif-06-c-q08) · [RIF-06-C-Q11](RIF-06-C_UPDATE_FREQUENCY.md#rif-06-c-q11) · [RIF-06-C-Q12](RIF-06-C_UPDATE_FREQUENCY.md#rif-06-c-q12) | 노선이 실제 중단된다. 불가 선택지는 즉시 제외하고 습관은 기존 점진 주기를 따른다. | NOT_RUN |
| <a id="rif-06-tc22"></a>RIF-06-TC22 | 접근성·매력도 재평가 | [RIF-06-C-Q12](RIF-06-C_UPDATE_FREQUENCY.md#rif-06-c-q12) · [RIF-06-C-Q13](RIF-06-C_UPDATE_FREQUENCY.md#rif-06-c-q13) · [RIF-06-D-Q02](RIF-06-D_EVENT_UPDATES.md#rif-06-d-q02) | 정기 경계와 중요 사건을 각각 발생시킨다. 지표별 주기와 영향 범위에 맞춰 갱신되며 종합 평가에서 추가 보너스를 만들지 않는다. | NOT_RUN |
| <a id="rif-06-tc23"></a>RIF-06-TC23 | 달력 경계와 속도 전환 | [RIF-06-A-Q07](RIF-06-A_UPDATE_FOUNDATION.md#rif-06-a-q07) · [RIF-06-C-Q14](RIF-06-C_UPDATE_FREQUENCY.md#rif-06-c-q14) | 월·분기·연 경계와 월요일을 다양한 속도로 넘긴다. 지표별 처리와 직전 기간 귀속이 누락·중복되지 않는다. | NOT_RUN |
| <a id="rif-06-tc24"></a>RIF-06-TC24 | 발표와 실제 개통 | [RIF-06-D-Q01](RIF-06-D_EVENT_UPDATES.md#rif-06-d-q01) · [RIF-06-D-Q02](RIF-06-D_EVENT_UPDATES.md#rif-06-d-q02) · [RIF-06-D-Q03](RIF-06-D_EVENT_UPDATES.md#rif-06-d-q03) · [RIF-06-D-Q04](RIF-06-D_EVENT_UPDATES.md#rif-06-d-q04) · [RIF-06-E-Q08](RIF-06-E_INFORMATION_TIMING.md#rif-06-e-q08) | 예정 발표, 승인, 실제 개통을 서로 다른 날에 둔다. 공신력 있는 원본의 실제 개통에서만 이용 가능해진다. | NOT_RUN |
| <a id="rif-06-tc25"></a>RIF-06-TC25 | L0 즉시 중단 | [RIF-06-C-Q08](RIF-06-C_UPDATE_FREQUENCY.md#rif-06-c-q08) · [RIF-06-D-Q02](RIF-06-D_EVENT_UPDATES.md#rif-06-d-q02) · [RIF-06-D-Q05](RIF-06-D_EVENT_UPDATES.md#rif-06-d-q05) · [RIF-06-D-Q07](RIF-06-D_EVENT_UPDATES.md#rif-06-d-q07) | L0 지역의 실제 중단도 즉시 불가 상태와 핵심 이력으로 반영된다. 단계·권한은 자동 변경되지 않는다. | NOT_RUN |
| <a id="rif-06-tc26"></a>RIF-06-TC26 | 임시 중단과 폐지 | [RIF-06-D-Q08](RIF-06-D_EVENT_UPDATES.md#rif-06-d-q08) | 대체 수단과 재개 가능성이 있는 중단과 폐지를 비교한다. 구조적·장기 처리를 동일하게 적용하지 않는다. | NOT_RUN |
| <a id="rif-06-tc27"></a>RIF-06-TC27 | 재개는 새 상태 | [RIF-06-D-Q09](RIF-06-D_EVENT_UPDATES.md#rif-06-d-q09) | 서비스가 다시 시작한다. 중단 기간을 보존하고 현재 여건을 평가하며 상태 전체를 되돌리지 않는다. | NOT_RUN |
| <a id="rif-06-tc28"></a>RIF-06-TC28 | 중복 전달된 사건 | [RIF-06-D-Q10](RIF-06-D_EVENT_UPDATES.md#rif-06-d-q10) · [RIF-06-G-Q12](RIF-06-G_UPDATE_SEQUENCE.md#rif-06-g-q12) | 같은 사건·대상·효과·기간을 반복 전달한다. 동일 효과는 한 번, 승인된 별개 효과는 별개다. | NOT_RUN |
| <a id="rif-06-tc29"></a>RIF-06-TC29 | 동시 사건의 결합 환경 | [RIF-06-D-Q06](RIF-06-D_EVENT_UPDATES.md#rif-06-d-q06) · [RIF-06-D-Q11](RIF-06-D_EVENT_UPDATES.md#rif-06-d-q11) | 같은 경로의 사건 두 개가 동시에 효력을 얻는다. ID는 각각 보존하고 실제 결합된 서비스 상태에서 평가한다. | NOT_RUN |
| <a id="rif-06-tc30"></a>RIF-06-TC30 | 취소·복구·정정 | [RIF-06-D-Q13](RIF-06-D_EVENT_UPDATES.md#rif-06-d-q13) · [RIF-06-E-Q14](RIF-06-E_INFORMATION_TIMING.md#rif-06-e-q14) | 효력 전 취소, 효력 후 복구, 통계 정정을 한 번씩 발생시킨다. 각각 분리하고 기존 실제 이력이나 정산을 자동 소급하지 않는다. | NOT_RUN |
| <a id="rif-06-tc31"></a>RIF-06-TC31 | 정보 시점 다중 비교 | [RIF-06-A-Q03](RIF-06-A_UPDATE_FOUNDATION.md#rif-06-a-q03) · [RIF-06-E-Q01](RIF-06-E_INFORMATION_TIMING.md#rif-06-e-q01) · [RIF-06-E-Q02](RIF-06-E_INFORMATION_TIMING.md#rif-06-e-q02) · [RIF-06-E-Q03](RIF-06-E_INFORMATION_TIMING.md#rif-06-e-q03) | 기준·생산·공개·확보·사용을 서로 다른 날짜로 준다. 해당 시점과 전망 대상 시점이 구분된다. | NOT_RUN |
| <a id="rif-06-tc32"></a>RIF-06-TC32 | 월간 통계 시차 | [RIF-06-E-Q04](RIF-06-E_INFORMATION_TIMING.md#rif-06-e-q04) · [RIF-06-E-Q09](RIF-06-E_INFORMATION_TIMING.md#rif-06-e-q09) | 상주인구 및 승인 핵심 이용의 월간분은 월말 뒤 게임 15일 기준이다. 사내 운영 기록을 공개하지 않는다. | NOT_RUN |
| <a id="rif-06-tc33"></a>RIF-06-TC33 | 분기 공개 시차 | [RIF-06-E-Q05](RIF-06-E_INFORMATION_TIMING.md#rif-06-e-q05) · [RIF-06-E-Q06](RIF-06-E_INFORMATION_TIMING.md#rif-06-e-q06) · [RIF-06-E-Q10](RIF-06-E_INFORMATION_TIMING.md#rif-06-e-q10) · [RIF-06-E-Q15](RIF-06-E_INFORMATION_TIMING.md#rif-06-e-q15) | 승인된 인구 구성·이동, 고용·경제활동, 접근성·매력도 분기 통계는 수준에 관계없이 분기말 뒤 게임 30일 기준이다. | NOT_RUN |
| <a id="rif-06-tc34"></a>RIF-06-TC34 | 분기·연간 GRDP 시차 | [RIF-06-C-Q07](RIF-06-C_UPDATE_FREQUENCY.md#rif-06-c-q07) · [RIF-06-E-Q07](RIF-06-E_INFORMATION_TIMING.md#rif-06-e-q07) | 같은 기준의 분기 및 연간 GRDP는 각각 종료 뒤 게임 60일·90일 기준이다. | NOT_RUN |
| <a id="rif-06-tc35"></a>RIF-06-TC35 | 미해금 지역의 무료 공개 | [RIF-06-B-Q12](RIF-06-B_ACTIVATION_LEVELS.md#rif-06-b-q12) · [RIF-06-E-Q11](RIF-06-E_INFORMATION_TIMING.md#rif-06-e-q11) · [RIF-06-E-Q15](RIF-06-E_INFORMATION_TIMING.md#rif-06-e-q15) | 공개 순간부터 미해금 지역 자료도 무료로 조회되며 회사 사용 버전·확보를 일괄 생성하지 않는다. | NOT_RUN |
| <a id="rif-06-tc36"></a>RIF-06-TC36 | 회사 조사 조건 | [RIF-06-E-Q12](RIF-06-E_INFORMATION_TIMING.md#rif-06-e-q12) · [RIF-06-F-Q13](RIF-06-F_HISTORY_RETENTION.md#rif-06-f-q13) | 조사 승인·자격·비용·배정·기간을 대조한다. 충족한 조사 결과도 기준 시점과 불확실성을 표시하고 실제값과 구분한다. | NOT_RUN |
| <a id="rif-06-tc37"></a>RIF-06-TC37 | 지연과 정정 버전 | [RIF-06-E-Q13](RIF-06-E_INFORMATION_TIMING.md#rif-06-e-q13) · [RIF-06-E-Q14](RIF-06-E_INFORMATION_TIMING.md#rif-06-e-q14) · [RIF-06-F-Q13](RIF-06-F_HISTORY_RETENTION.md#rif-06-f-q13) | 부분·누락 또는 지연은 상태대로 표시하고 0으로 보정하지 않는다. 정정 후 현재 유효본과 과거 사용본을 구분한다. | NOT_RUN |
| <a id="rif-06-tc38"></a>RIF-06-TC38 | 비공개 노출 방지 | [RIF-06-D-Q14](RIF-06-D_EVENT_UPDATES.md#rif-06-d-q14) · [RIF-06-E-Q16](RIF-06-E_INFORMATION_TIMING.md#rif-06-e-q16) · [RIF-06-B-Q12](RIF-06-B_ACTIVATION_LEVELS.md#rif-06-b-q12) | 권한 없는 회사가 통지·비교·집계로 상세를 요청한다. 보호 값과 역산에 필요한 미승인 정보가 노출되지 않는다. | NOT_RUN |
| <a id="rif-06-tc39"></a>RIF-06-TC39 | 핵심 이력의 세계 존속 | [RIF-06-F-Q01](RIF-06-F_HISTORY_RETENTION.md#rif-06-f-q01) · [RIF-06-F-Q02](RIF-06-F_HISTORY_RETENTION.md#rif-06-f-q02) · [RIF-06-F-Q03](RIF-06-F_HISTORY_RETENTION.md#rif-06-f-q03) | 수십 년 진행해도 핵심 연간 시점값·흐름·주요 효력 사건을 세계 존속 내 유지한다. | NOT_RUN |
| <a id="rif-06-tc40"></a>RIF-06-TC40 | 시간대 상세 90일 | [RIF-06-F-Q04](RIF-06-F_HISTORY_RETENTION.md#rif-06-f-q04) | 게임 90일의 보존 범위 안에서는 시간대 원본을 남긴다. 범위를 지난 압축도 집계·보호 확인 뒤에만 한다. | NOT_RUN |
| <a id="rif-06-tc41"></a>RIF-06-TC41 | 일·주 상세 1년과 3년 | [RIF-06-F-Q05](RIF-06-F_HISTORY_RETENTION.md#rif-06-f-q05) · [RIF-06-F-Q06](RIF-06-F_HISTORY_RETENTION.md#rif-06-f-q06) | 일·주 자료의 각 보존 기간을 다르게 처리한다. 보존 중인 상세를 다른 해상도로 임의 대체하지 않는다. | NOT_RUN |
| <a id="rif-06-tc42"></a>RIF-06-TC42 | 월·분기 상세 10년과 20년 | [RIF-06-F-Q07](RIF-06-F_HISTORY_RETENTION.md#rif-06-f-q07) · [RIF-06-F-Q08](RIF-06-F_HISTORY_RETENTION.md#rif-06-f-q08) | 월·분기 보존 기간이 다르고 생성하지 않은 분기 상세를 만들지 않는다. | NOT_RUN |
| <a id="rif-06-tc43"></a>RIF-06-TC43 | 미완료 집계에서 압축 보류 | [RIF-06-F-Q09](RIF-06-F_HISTORY_RETENTION.md#rif-06-f-q09) · [RIF-06-F-Q10](RIF-06-F_HISTORY_RETENTION.md#rif-06-f-q10) | 상위 집계가 실패하거나 확정되지 않았다. 상세 원본을 유지하고 의미에 맞는 집계를 기다린다. | NOT_RUN |
| <a id="rif-06-tc44"></a>RIF-06-TC44 | 보호 의무 우선 | [RIF-06-F-Q01](RIF-06-F_HISTORY_RETENTION.md#rif-06-f-q01) · [RIF-06-F-Q14](RIF-06-F_HISTORY_RETENTION.md#rif-06-f-q14) | 계약·정산·정정의 보호 자료가 H1 기한을 넘긴다. 소관의 보호 의무가 먼저 적용된다. | NOT_RUN |
| <a id="rif-06-tc45"></a>RIF-06-TC45 | 당시 정의와 경계 | [RIF-06-F-Q12](RIF-06-F_HISTORY_RETENTION.md#rif-06-f-q12) · [RIF-06-F-Q15](RIF-06-F_HISTORY_RETENTION.md#rif-06-f-q15) | 경계·정의 변경 및 시작 전 이력이 있는 사례에서 당시 기준·출처를 보존한다. 승인 및 호환 자료가 있어야 별도 재집계한다. | NOT_RUN |
| <a id="rif-06-tc46"></a>RIF-06-TC46 | 상세 이력 임의 복원 금지 | [RIF-06-B-Q09](RIF-06-B_ACTIVATION_LEVELS.md#rif-06-b-q09) · [RIF-06-F-Q11](RIF-06-F_HISTORY_RETENTION.md#rif-06-f-q11) | 설정 또는 L이 달라져도 남지 않았거나 생성하지 않은 실제 상세를 원본처럼 제공하지 않는다. | NOT_RUN |
| <a id="rif-06-tc47"></a>RIF-06-TC47 | 고정 기준과 중간 결과 | [RIF-06-G-Q01](RIF-06-G_UPDATE_SEQUENCE.md#rif-06-g-q01) · [RIF-06-G-Q02](RIF-06-G_UPDATE_SEQUENCE.md#rif-06-g-q02) · [RIF-06-G-Q04](RIF-06-G_UPDATE_SEQUENCE.md#rif-06-g-q04) | 여러 주기가 겹친다. 필요한 논리 단계만 수행하고 기준 시점에 유효한 승인 입력을 쓰며 미래 입력을 읽지 않는다. | NOT_RUN |
| <a id="rif-06-tc48"></a>RIF-06-TC48 | 마감과 동시 실제 효력 | [RIF-06-D-Q12](RIF-06-D_EVENT_UPDATES.md#rif-06-d-q12) · [RIF-06-G-Q03](RIF-06-G_UPDATE_SEQUENCE.md#rif-06-g-q03) | 월 경계에 신규 제약을 준다. 직전 월에는 소급하지 않고 실제 효력은 정해진 시점에 한 번 적용한다. | NOT_RUN |
| <a id="rif-06-tc49"></a>RIF-06-TC49 | 공급·수요·수송의 분리 | [RIF-06-G-Q05](RIF-06-G_UPDATE_SEQUENCE.md#rif-06-g-q05) · [RIF-06-G-Q09](RIF-06-G_UPDATE_SEQUENCE.md#rif-06-g-q09) | 서비스를 늘리거나 멈춘다. 실제 제약은 즉시 반영하며 공급을 승차로 간주하지 않는다. 실제 인구·경제값은 승인된 이후 수요에 사용한다. | NOT_RUN |
| <a id="rif-06-tc50"></a>RIF-06-TC50 | 선호와 결과의 차이 | [RIF-06-A-Q05](RIF-06-A_UPDATE_FOUNDATION.md#rif-06-a-q05) · [RIF-06-G-Q06](RIF-06-G_UPDATE_SEQUENCE.md#rif-06-g-q06) · [RIF-06-G-Q07](RIF-06-G_UPDATE_SEQUENCE.md#rif-06-g-q07) · [RIF-06-G-Q08](RIF-06-G_UPDATE_SEQUENCE.md#rif-06-g-q08) · [RIF-06-G-Q14](RIF-06-G_UPDATE_SEQUENCE.md#rif-06-g-q14) | 거주·입지·방문 접근이 좋아져도 승인된 실제 변화·제약·지연을 거치며 고정 성장·일자리 보너스는 없다. | NOT_RUN |
| <a id="rif-06-tc51"></a>RIF-06-TC51 | 양쪽 인구 이동 | [RIF-06-G-Q10](RIF-06-G_UPDATE_SEQUENCE.md#rif-06-g-q10) · [RIF-06-G-Q16](RIF-06-G_UPDATE_SEQUENCE.md#rif-06-g-q16) | 한 사람이 지역 간 이전한다. 두 끝에 같은 거래로 반영하고 부분 실패 시 한쪽만 변경하지 않는다. 전국 순증은 없다. | NOT_RUN |
| <a id="rif-06-tc52"></a>RIF-06-TC52 | 지역 간 이전과 순창출 | [RIF-06-G-Q11](RIF-06-G_UPDATE_SEQUENCE.md#rif-06-g-q11) · [RIF-06-G-Q18](RIF-06-G_UPDATE_SEQUENCE.md#rif-06-g-q18) | 고용이 다른 지역으로 옮겨가고 별도 순증도 발생한다. 이전은 양쪽을 맞추고 순증 및 회사 성과는 따로 검토한다. | NOT_RUN |
| <a id="rif-06-tc53"></a>RIF-06-TC53 | 동일 시점 재귀 금지 | [RIF-06-G-Q12](RIF-06-G_UPDATE_SEQUENCE.md#rif-06-g-q12) · [RIF-06-G-Q13](RIF-06-G_UPDATE_SEQUENCE.md#rif-06-g-q13) · [RIF-06-G-Q14](RIF-06-G_UPDATE_SEQUENCE.md#rif-06-g-q14) | 접근 변화가 매력도·수요에 영향을 준다. 간접 반영 경로를 중복 적용하거나 같은 시점에서 반복 증폭하지 않는다. | NOT_RUN |
| <a id="rif-06-tc54"></a>RIF-06-TC54 | 혼합 수준의 비교 | [RIF-06-B-Q10](RIF-06-B_ACTIVATION_LEVELS.md#rif-06-b-q10) · [RIF-06-G-Q04](RIF-06-G_UPDATE_SEQUENCE.md#rif-06-g-q04) · [RIF-06-G-Q15](RIF-06-G_UPDATE_SEQUENCE.md#rif-06-g-q15) | L0·L2 데이터의 기준 시점·정의·범위를 맞춘다. 겹치지 않는 상세를 합산하거나 임의 할당하지 않는다. | NOT_RUN |
| <a id="rif-06-tc55"></a>RIF-06-TC55 | 마지막 유효값과 실패 상태 | [RIF-06-D-Q13](RIF-06-D_EVENT_UPDATES.md#rif-06-d-q13) · [RIF-06-G-Q16](RIF-06-G_UPDATE_SEQUENCE.md#rif-06-g-q16) | 파생 갱신 실패로 유효한 이전 결과·실패 사유·미처리가 남는다. 실제 폐쇄를 그 값으로 되돌리지 않는다. | NOT_RUN |
| <a id="rif-06-tc56"></a>RIF-06-TC56 | 저장·복구의 연속성 | [RIF-06-A-Q06](RIF-06-A_UPDATE_FOUNDATION.md#rif-06-a-q06) · [RIF-06-A-Q07](RIF-06-A_UPDATE_FOUNDATION.md#rif-06-a-q07) · [RIF-06-B-Q09](RIF-06-B_ACTIVATION_LEVELS.md#rif-06-b-q09) · [RIF-06-F-Q16](RIF-06-F_HISTORY_RETENTION.md#rif-06-f-q16) · [RIF-06-G-Q17](RIF-06-G_UPDATE_SEQUENCE.md#rif-06-g-q17) | L 전환과 미처리 효과를 둔 상태로 저장한 뒤 로드한다. 같은 입력·게임 시간으로 연속 실행과 대조하면 초기화·재추첨·중복 적용이 없다. | NOT_RUN |

<a id="open-questions"></a>

## 후속 미결 24개

후속 범위와 협의 소관이다. 작업 배정·일정·제품 적용 또는 미결의 해소를 승인하지 않는다.

| 미결 ID | 항목 | 남은 결정 | 연계 소관 | 상태 |
|---|---|---|---|---|
| <a id="rif-06-oq01"></a>RIF-06-OQ01 | 단계 상향의 구체 조건 | 실제 사업·상호작용에 따른 적용 대상, 해상도 및 상향 임계값 | 지역·사업 기획 | OPEN |
| <a id="rif-06-oq02"></a>RIF-06-OQ02 | 하향과 유지 의무 | 유효 의무·상호작용·보호 기록 확인 기준 | 지역·사업·정산 | OPEN |
| <a id="rif-06-oq03"></a>RIF-06-OQ03 | L별 지표 및 해상도 목록 | 단계마다 실제 유지하는 핵심·상세 지표와 범위 | 지역 지표 | OPEN |
| <a id="rif-06-oq04"></a>RIF-06-OQ04 | 도시·하위 구역·OD 계산 범위 | 공간의 원본 및 경계·망 단위 | REG-01·02 및 지역 | OPEN |
| <a id="rif-06-oq05"></a>RIF-06-OQ05 | 인구 변화 산식 | 자연 증감·구성·이동의 상세 계수와 제약 | RIF-01 및 후속 | OPEN |
| <a id="rif-06-oq06"></a>RIF-06-OQ06 | 경제활동 변화 산식 | 고용·활동·생산의 상세 산식 | RIF-02 및 후속 | OPEN |
| <a id="rif-06-oq07"></a>RIF-06-OQ07 | 교통 수요·수단·접근 산식 | 잠재 수요·수단 선택·실질 접근성 계산 | RIF-03 및 후속 | OPEN |
| <a id="rif-06-oq08"></a>RIF-06-OQ08 | 매력도 가중치 | 목적·공간별 지표와 비교 가중치 | RIF-04 및 후속 | OPEN |
| <a id="rif-06-oq09"></a>RIF-06-OQ09 | 성장 한계 | 수용 능력·감소 효과·상한의 수치 기준 | RIF-07 후속 후보 | OPEN |
| <a id="rif-06-oq10"></a>RIF-06-OQ10 | 지연·지속·회복 | 효과별 시간·회복 기간과 처리 기준 | 지역·사업 기획 | OPEN |
| <a id="rif-06-oq11"></a>RIF-06-OQ11 | 철도 기여 및 비교 기준 | 비교 기준·반사실 및 인정 범위 | 지역·사업·정산 | OPEN |
| <a id="rif-06-oq12"></a>RIF-06-OQ12 | 중요 사건 임계값 | 범위·지속·영향 크기의 재평가 및 기록 기준 | 지역·원천 소관 | OPEN |
| <a id="rif-06-oq13"></a>RIF-06-OQ13 | 외부 사건 도입 조건 | 사건별 실제 발생 조건·빈도·확률 | 시나리오·원천 소관 | OPEN |
| <a id="rif-06-oq14"></a>RIF-06-OQ14 | 통계 생산과 지연 | 실제 생산 소요 및 지연 조건·처리 | 지역 정보 | OPEN |
| <a id="rif-06-oq15"></a>RIF-06-OQ15 | 조사의 세부 설정 | 직원 자격·비용·배정·기간·정확도 | 지역·EMP·DPT | OPEN |
| <a id="rif-06-oq16"></a>RIF-06-OQ16 | 보고·알림 조건 | 중요도·관심 범위·화면·통지 수단 | 지역·DPT·디자인 | OPEN |
| <a id="rif-06-oq17"></a>RIF-06-OQ17 | 압축·동일 범위 재집계 | 지표별 집계 산식·조건·검증 | 지역·REG·개발 | OPEN |
| <a id="rif-06-oq18"></a>RIF-06-OQ18 | 초기 부분 기간과 경계 | 개시 시점의 부분 기간·경계 처리 세부 | 시나리오·지역·개발 | OPEN |
| <a id="rif-06-oq19"></a>RIF-06-OQ19 | 스케줄링과 의존성의 구현 | 갱신 단계의 기술 구조·실행 및 동기화 단위 | 개발 | OPEN |
| <a id="rif-06-oq20"></a>RIF-06-OQ20 | 실패·재시도·복구 | 실패 조건, 재시도, 시간 진행 차단 및 복구 | 지역·개발 | OPEN |
| <a id="rif-06-oq21"></a>RIF-06-OQ21 | 세이브 설계 및 재현 | 저장 형태·재현 방법·역호환·검증 | 개발·적용 시나리오 | OPEN |
| <a id="rif-06-oq22"></a>RIF-06-OQ22 | 성능 및 크기 | 193개 명칭 예시 규모 등에서의 예산과 실측. 대상 도시 지정은 승인하지 않음 | 개발·HQ | OPEN |
| <a id="rif-06-oq23"></a>RIF-06-OQ23 | 사용자 화면 | 정보 시점·해상도·누락·이력의 시각화와 조작 | 디자인 | OPEN |
| <a id="rif-06-oq24"></a>RIF-06-OQ24 | 적용 및 장기 제품 검증 | 실제 시나리오 채택·제품 시험·장기 밸런싱 | HQ·기획·개발 | OPEN |
