# REG-00 · 결정 및 기대 검증 색인

PLN-052 · [통합 명세](REG-00_FOUNDATION.md) · [통합 검토](REG-00-F_INTEGRATION_REVIEW.md)

## 승인 정책 26건

| 정책 ID | 승인안 | 채택한 내용 |
|---|---|---|
| REG-00-A-Q01 | B | [도시 단위 관리와 하위 행정구역 연계](REG-00-A_REGION_DEFINITION.md) |
| REG-00-A-Q02 | B | [행정구역과 사업 지역 구분](REG-00-A_REGION_DEFINITION.md) |
| REG-00-A-Q03 | B | [모든 지역의 상시 존재 및 단계별 활성화](REG-00-A_REGION_DEFINITION.md) |
| REG-00-A-Q04 | B | [고정 국가 구조 및 가변 지역 상태](REG-00-A_REGION_DEFINITION.md) |
| REG-00-B-Q01 | B | [두 기본 지역 유형과 후속 확장](REG-00-B_CLASSIFICATION_AND_ACCESS.md) |
| REG-00-B-Q02 | B | [지역 분류와 회사별 접근 상태 독립](REG-00-B_CLASSIFICATION_AND_ACCESS.md) |
| REG-00-B-Q03 | B | [접근 권한과 개별 사업 현황 분리](REG-00-B_CLASSIFICATION_AND_ACCESS.md) |
| REG-00-B-Q04 | B | [최초 사업 개시 지역과 현재 본거지 분리](REG-00-B_CLASSIFICATION_AND_ACCESS.md) |
| REG-00-B-Q05 | B | [공개 지역 정보와 사업 권한 분리](REG-00-B_CLASSIFICATION_AND_ACCESS.md) |
| REG-00-C-Q01 | B | [관계 유형 분리](REG-00-C_RELATIONS_AND_AUTHORITY.md) |
| REG-00-C-Q02 | B | [기본 인접과 특수 연결 후보](REG-00-C_RELATIONS_AND_AUTHORITY.md) |
| REG-00-C-Q03 | B | [지역 접근과 개별 사업 승인 분리](REG-00-C_RELATIONS_AND_AUTHORITY.md) |
| REG-00-C-Q04 | C | [서비스 제공과 단순 통과 구분](REG-00-C_RELATIONS_AND_AUTHORITY.md) |
| REG-00-C-Q05 | B | [접근 권한 기본 유지](REG-00-C_RELATIONS_AND_AUTHORITY.md) |
| REG-00-C-Q06 | B | [신규 사업 제한과 기존 사업의 개별 처리](REG-00-C_RELATIONS_AND_AUTHORITY.md) |
| REG-00-D-Q01 | B | [시스템별 정보 책임 분리](REG-00-D_INFORMATION_BOUNDARIES.md) |
| REG-00-D-Q02 | B | [세계 기준·초기·현재 상태 구분](REG-00-D_INFORMATION_BOUNDARIES.md) |
| REG-00-D-Q03 | B | [실제·공개·조사·예측 정보 분리](REG-00-D_INFORMATION_BOUNDARIES.md) |
| REG-00-D-Q04 | B | [지표 성격에 따른 차등 집계](REG-00-D_INFORMATION_BOUNDARIES.md) |
| REG-00-D-Q05 | B | [통제된 양방향 연계](REG-00-D_INFORMATION_BOUNDARIES.md) |
| REG-00-D-Q06 | B | [시나리오 과거 이력과 실제 게임 이력 연결](REG-00-D_INFORMATION_BOUNDARIES.md) |
| REG-00-E-Q01 | B | [시나리오별 독립 적용 승인](REG-00-E_APPLICATION_BOUNDARIES.md) |
| REG-00-E-Q02 | B | [범위 구분과 명시적 변경 승인](REG-00-E_APPLICATION_BOUNDARIES.md) |
| REG-00-E-Q03 | B | [지원·검증·동의에 따른 세이브 전환](REG-00-E_APPLICATION_BOUNDARIES.md) |
| REG-00-E-Q04 | B | [회사 전체 관리와 지역별 분석 연계](REG-00-E_APPLICATION_BOUNDARIES.md) |
| REG-00-E-Q05 | B | [의존성 기반 기능 묶음 도입](REG-00-E_APPLICATION_BOUNDARIES.md) |

## 통합 기대 검증 20건

아래 연결 정책의 접두어는 `REG-00-`이다. 각 행은 기대 결과이며 실제 제품 실행은 모두 NOT_RUN이다.

| 사례 ID | 연결 정책 | 상황 | 기대 결과 |
|---|---|---|---|
| F-V01 | A-Q01, A-Q02 | 일반시의 하위 구·동을 조회 | 하위 구역은 사업 위치·정보로 연계되고 권한은 도시 단위로 유지된다. |
| F-V02 | A-Q03 | 미해금 도시를 조회 | 도시의 존재는 유지된다. 상세 시뮬레이션이나 사업 접근을 뜻하지 않는다. |
| F-V03 | A-Q04, D-Q02 | 같은 도시에서 서로 다른 시나리오로 시작 | 기본 국가 구조는 같고 승인된 초기 상태는 달라질 수 있다. |
| F-V04 | B-Q01, E-Q05 | 개별 도시 분류가 미확정 | 임의로 초기 선택을 허용하거나 조건부로 분류하지 않는다. |
| F-V05 | B-Q02 | A회사가 B시를 해금 | 다른 회사의 권한과 지역 유형은 자동 변경되지 않는다. |
| F-V06 | B-Q03 | 지역을 해금했으나 사업을 추진하지 않음 | 접근 가능과 사업 없음을 함께 구분한다. |
| F-V07 | B-Q04 | 시철이 국철로 전환 | 최초 사업 개시 지역 이력을 보존하고 본거지 정책은 별도로 적용한다. |
| F-V08 | C-Q01 | 비인접 도시가 철도로 연결됨 | 교통 연결은 생겨도 지리적 인접은 자동 변경되지 않는다. |
| F-V09 | C-Q02 | 섬 지역을 특수 연결 후보로 지정 | 자동 해금과 시설 건설 권한이 생기지 않는다. |
| F-V10 | C-Q03 | 회사가 지역 접근 권한을 확보 | 기존 입찰 자격과 개별 사업 승인 절차는 유지한다. |
| F-V11 | C-Q04 | 미해금 지역을 역 없이 통과할 계획 | REG-07의 별도 통과 세칙으로 판단할 대상이다. 이 명세만으로 허용하지 않는다. |
| F-V12 | C-Q05 | 확보 후 일시적 적자 발생 | 접근 권한을 자동 상실하지 않는다. |
| F-V13 | C-Q06 | 신규 사업 접근 권한 제한 | 기존 운행·시공·계약은 그 제한만으로 자동 중단·소멸하지 않는다. |
| F-V14 | D-Q03 | 실제 인구와 공개 통계 값이 다름 | 정보 유형과 기준 시점을 구별한다. |
| F-V15 | D-Q04 | 광역시가 도의 지리적 권역에 위치 | 해당 도의 행정 통계에 광역시를 자동 포함하지 않는다. |
| F-V16 | D-Q04 | 한 노선이 여러 지역을 통과 | 전국 합계에서 동일 노선을 중복 집계하지 않는다. |
| F-V17 | D-Q05 | 동일 사업 성과가 반복 전달 | 하나의 성과를 지역 변화에 중복 반영하지 않는다. |
| F-V18 | D-Q06 | 과거 인구 이력을 반복 조회 | 조회할 때 임의 재생성하지 않고 승인된 정정의 근거를 보존한다. |
| F-V19 | E-Q01, E-Q03 | 기존 MVP 세이브 로드 | 지역 기능이 자동 적용·전환되지 않는다. |
| F-V20 | E-Q05 | 초기 지역 선택에 필요한 분류 자료가 없음 | 해당 선택 기능의 활성화는 보류하고 지도·정보 검토와 구분한다. |
