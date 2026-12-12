# REG-01-H 통합 검토

OWNER 승인 권고 10건, 신규 정책 0건. 내부 및 관련 통합 정본의 정책 수준 정적 대조. 타 분야 전체 세부 문서와 제품 검증은 별도.

- REG-01-H-R01 승인: 102개 B안 유지, 신규 정책 없음
- REG-01-H-R02 승인: 37 광역·193 도시 기준선 보존
- REG-01-H-R03 승인: 위계·ID·명칭·이력 통합
- REG-01-H-R04 승인: 제한적 변경, 직접 변경·자동 승격·자동 확대 금지
- REG-01-H-R05 승인: 기존 책임 경계 보존, 충돌 별도 보고
- REG-01-H-R06 승인: 48 기대 사례 채택 및 양방향 참조
- REG-01-H-R07 승인: 24 미결 OPEN, 선행 미결 보존
- REG-01-H-R08 승인: POST-MVP, 기존 제품·코드·CI·등록부 보호
- REG-01-H-R09 승인: 최신 정본·원문·등록·번호·참조 검사
- REG-01-H-R10 승인: REG-02 차기 후보, 착수 별도

## Expected cases

### TC01

상황: 국가의 광역 행정구역 조회

기대 결과: 4개 유형, 총 37개 광역 행정구역 구분

상태: NOT_RUN.

관련 정책: [REG-01-A-Q01](REG-01-A_FOUNDATION.md#reg-01-a-q01), [REG-01-A-Q05](REG-01-A_FOUNDATION.md#reg-01-a-q05), [REG-01-B-Q01](REG-01-B_UPPER_ADMINISTRATIVE_DIVISIONS.md#reg-01-b-q01), [REG-01-B-Q02](REG-01-B_UPPER_ADMINISTRATIVE_DIVISIONS.md#reg-01-b-q02), [REG-01-B-Q07](REG-01-B_UPPER_ADMINISTRATIVE_DIVISIONS.md#reg-01-b-q07), [REG-01-B-Q12](REG-01-B_UPPER_ADMINISTRATIVE_DIVISIONS.md#reg-01-b-q12), [REG-01-E-Q07](REG-01-E_IDENTITY_AND_NAMING.md#reg-01-e-q07), [REG-01-G-Q01](REG-01-G_SYSTEM_INTEGRATION.md#reg-01-g-q01).

### TC02

상황: 전국 도시 집계

기대 결과: 특별시·광역시·일반시 총 193개

상태: NOT_RUN.

관련 정책: [REG-01-A-Q01](REG-01-A_FOUNDATION.md#reg-01-a-q01), [REG-01-A-Q05](REG-01-A_FOUNDATION.md#reg-01-a-q05), [REG-01-C-Q13](REG-01-C_BASIC_ADMINISTRATIVE_DIVISIONS.md#reg-01-c-q13), [REG-01-E-Q07](REG-01-E_IDENTITY_AND_NAMING.md#reg-01-e-q07).

### TC03

상황: 특별시의 광역 및 도시 역할

기대 결과: 동일 행정구역을 중복 생성하지 않음

상태: NOT_RUN.

관련 정책: [REG-01-B-Q02](REG-01-B_UPPER_ADMINISTRATIVE_DIVISIONS.md#reg-01-b-q02), [REG-01-B-Q06](REG-01-B_UPPER_ADMINISTRATIVE_DIVISIONS.md#reg-01-b-q06), [REG-01-C-Q13](REG-01-C_BASIC_ADMINISTRATIVE_DIVISIONS.md#reg-01-c-q13), [REG-01-G-Q01](REG-01-G_SYSTEM_INTEGRATION.md#reg-01-g-q01).

### TC04

상황: 광역시의 지리적 권역 조회

기대 결과: 지리적 권역과 행정 소속 구분

상태: NOT_RUN.

관련 정책: [REG-01-A-Q03](REG-01-A_FOUNDATION.md#reg-01-a-q03), [REG-01-B-Q03](REG-01-B_UPPER_ADMINISTRATIVE_DIVISIONS.md#reg-01-b-q03).

### TC05

상황: 도(都)와 도(島) 조회

기대 결과: 동일한 한글 접미사에도 행정 유형 구분

상태: NOT_RUN.

관련 정책: [REG-01-A-Q02](REG-01-A_FOUNDATION.md#reg-01-a-q02), [REG-01-B-Q01](REG-01-B_UPPER_ADMINISTRATIVE_DIVISIONS.md#reg-01-b-q01), [REG-01-B-Q05](REG-01-B_UPPER_ADMINISTRATIVE_DIVISIONS.md#reg-01-b-q05), [REG-01-E-Q10](REG-01-E_IDENTITY_AND_NAMING.md#reg-01-e-q10).

### TC06

상황: 일반시의 상위 소속 확인

기대 결과: 승인된 광역 행정구역에 소속

상태: NOT_RUN.

관련 정책: [REG-01-A-Q01](REG-01-A_FOUNDATION.md#reg-01-a-q01), [REG-01-A-Q02](REG-01-A_FOUNDATION.md#reg-01-a-q02), [REG-01-B-Q04](REG-01-B_UPPER_ADMINISTRATIVE_DIVISIONS.md#reg-01-b-q04), [REG-01-B-Q05](REG-01-B_UPPER_ADMINISTRATIVE_DIVISIONS.md#reg-01-b-q05), [REG-01-B-Q08](REG-01-B_UPPER_ADMINISTRATIVE_DIVISIONS.md#reg-01-b-q08), [REG-01-C-Q02](REG-01-C_BASIC_ADMINISTRATIVE_DIVISIONS.md#reg-01-c-q02).

### TC07

상황: 하나의 지역에 복수 행정 소속 지정

기대 결과: 유효하지 않은 구성으로 처리

상태: NOT_RUN.

관련 정책: [REG-01-A-Q04](REG-01-A_FOUNDATION.md#reg-01-a-q04), [REG-01-B-Q03](REG-01-B_UPPER_ADMINISTRATIVE_DIVISIONS.md#reg-01-b-q03), [REG-01-B-Q07](REG-01-B_UPPER_ADMINISTRATIVE_DIVISIONS.md#reg-01-b-q07), [REG-01-D-Q09](REG-01-D_SUBDIVISIONS.md#reg-01-d-q09).

### TC08

상황: 행정 위계에 순환 관계 발생

기대 결과: 유효하지 않은 구성으로 처리

상태: NOT_RUN.

관련 정책: [REG-01-A-Q04](REG-01-A_FOUNDATION.md#reg-01-a-q04), [REG-01-D-Q09](REG-01-D_SUBDIVISIONS.md#reg-01-d-q09).

### TC09

상황: 광역시 내부 자치구 조회

기대 결과: 독립 도시로 중복 집계하지 않음

상태: NOT_RUN.

관련 정책: [REG-01-C-Q01](REG-01-C_BASIC_ADMINISTRATIVE_DIVISIONS.md#reg-01-c-q01), [REG-01-C-Q05](REG-01-C_BASIC_ADMINISTRATIVE_DIVISIONS.md#reg-01-c-q05), [REG-01-C-Q13](REG-01-C_BASIC_ADMINISTRATIVE_DIVISIONS.md#reg-01-c-q13), [REG-01-D-Q14](REG-01-D_SUBDIVISIONS.md#reg-01-d-q14).

### TC10

상황: 일반시 내부 행정구 조회

기대 결과: 자치구와 행정구 구분

상태: NOT_RUN.

관련 정책: [REG-01-C-Q01](REG-01-C_BASIC_ADMINISTRATIVE_DIVISIONS.md#reg-01-c-q01), [REG-01-C-Q06](REG-01-C_BASIC_ADMINISTRATIVE_DIVISIONS.md#reg-01-c-q06), [REG-01-D-Q01](REG-01-D_SUBDIVISIONS.md#reg-01-d-q01), [REG-01-D-Q02](REG-01-D_SUBDIVISIONS.md#reg-01-d-q02).

### TC11

상황: 행정구가 없는 일반시 구성

기대 결과: 허용된 위계 내에서 정상 구성

상태: NOT_RUN.

관련 정책: [REG-01-D-Q03](REG-01-D_SUBDIVISIONS.md#reg-01-d-q03).

### TC12

상황: 일반시 내부 읍·면·동 혼합 구성

기대 결과: 유효한 도농복합 구조로 처리

상태: NOT_RUN.

관련 정책: [REG-01-D-Q01](REG-01-D_SUBDIVISIONS.md#reg-01-d-q01), [REG-01-D-Q04](REG-01-D_SUBDIVISIONS.md#reg-01-d-q04), [REG-01-D-Q06](REG-01-D_SUBDIVISIONS.md#reg-01-d-q06).

### TC13

상황: 군 내부 읍·면·리 구성

기대 결과: 승인된 행정 위계 적용

상태: NOT_RUN.

관련 정책: [REG-01-C-Q01](REG-01-C_BASIC_ADMINISTRATIVE_DIVISIONS.md#reg-01-c-q01), [REG-01-C-Q03](REG-01-C_BASIC_ADMINISTRATIVE_DIVISIONS.md#reg-01-c-q03), [REG-01-C-Q04](REG-01-C_BASIC_ADMINISTRATIVE_DIVISIONS.md#reg-01-c-q04), [REG-01-D-Q01](REG-01-D_SUBDIVISIONS.md#reg-01-d-q01), [REG-01-D-Q05](REG-01-D_SUBDIVISIONS.md#reg-01-d-q05), [REG-01-D-Q06](REG-01-D_SUBDIVISIONS.md#reg-01-d-q06).

### TC14

상황: 리 단위 상세 데이터 미제공

기대 결과: 미확정 정보를 임의 생성하지 않음

상태: NOT_RUN.

관련 정책: [REG-01-C-Q11](REG-01-C_BASIC_ADMINISTRATIVE_DIVISIONS.md#reg-01-c-q11), [REG-01-D-Q08](REG-01-D_SUBDIVISIONS.md#reg-01-d-q08), [REG-01-D-Q12](REG-01-D_SUBDIVISIONS.md#reg-01-d-q12).

### TC15

상황: 도시마다 다른 하위 행정구역 수

기대 결과: 지역별 구성 차이 허용

상태: NOT_RUN.

관련 정책: [REG-01-C-Q14](REG-01-C_BASIC_ADMINISTRATIVE_DIVISIONS.md#reg-01-c-q14), [REG-01-D-Q10](REG-01-D_SUBDIVISIONS.md#reg-01-d-q10).

### TC16

상황: 허용되지 않은 상하위 유형 연결

기대 결과: 유효하지 않은 구성으로 처리

상태: NOT_RUN.

관련 정책: [REG-01-A-Q02](REG-01-A_FOUNDATION.md#reg-01-a-q02), [REG-01-B-Q04](REG-01-B_UPPER_ADMINISTRATIVE_DIVISIONS.md#reg-01-b-q04), [REG-01-B-Q08](REG-01-B_UPPER_ADMINISTRATIVE_DIVISIONS.md#reg-01-b-q08), [REG-01-C-Q01](REG-01-C_BASIC_ADMINISTRATIVE_DIVISIONS.md#reg-01-c-q01), [REG-01-C-Q03](REG-01-C_BASIC_ADMINISTRATIVE_DIVISIONS.md#reg-01-c-q03), [REG-01-C-Q04](REG-01-C_BASIC_ADMINISTRATIVE_DIVISIONS.md#reg-01-c-q04), [REG-01-C-Q14](REG-01-C_BASIC_ADMINISTRATIVE_DIVISIONS.md#reg-01-c-q14), [REG-01-D-Q01](REG-01-D_SUBDIVISIONS.md#reg-01-d-q01), [REG-01-D-Q09](REG-01-D_SUBDIVISIONS.md#reg-01-d-q09).

### TC17

상황: 서로 다른 도시의 동일한 동 명칭

기대 결과: 서로 다른 식별자로 구분

상태: NOT_RUN.

관련 정책: [REG-01-E-Q01](REG-01-E_IDENTITY_AND_NAMING.md#reg-01-e-q01), [REG-01-E-Q02](REG-01-E_IDENTITY_AND_NAMING.md#reg-01-e-q02), [REG-01-E-Q08](REG-01-E_IDENTITY_AND_NAMING.md#reg-01-e-q08), [REG-01-E-Q09](REG-01-E_IDENTITY_AND_NAMING.md#reg-01-e-q09), [REG-01-E-Q14](REG-01-E_IDENTITY_AND_NAMING.md#reg-01-e-q14), [REG-01-G-Q02](REG-01-G_SYSTEM_INTEGRATION.md#reg-01-g-q02).

### TC18

상황: 동일 상위 지역 내 공식 전체 명칭 중복

기대 결과: 유효하지 않은 명칭 구성으로 처리

상태: NOT_RUN.

관련 정책: [REG-01-E-Q08](REG-01-E_IDENTITY_AND_NAMING.md#reg-01-e-q08).

### TC19

상황: 행정구역 개명

기대 결과: 연속성 인정 시 식별자 유지

상태: NOT_RUN.

관련 정책: [REG-01-A-Q08](REG-01-A_FOUNDATION.md#reg-01-a-q08), [REG-01-E-Q01](REG-01-E_IDENTITY_AND_NAMING.md#reg-01-e-q01), [REG-01-E-Q04](REG-01-E_IDENTITY_AND_NAMING.md#reg-01-e-q04), [REG-01-E-Q13](REG-01-E_IDENTITY_AND_NAMING.md#reg-01-e-q13), [REG-01-F-Q05](REG-01-F_ADMINISTRATIVE_CHANGES.md#reg-01-f-q05), [REG-01-F-Q11](REG-01-F_ADMINISTRATIVE_CHANGES.md#reg-01-f-q11).

### TC20

상황: 폐지된 행정구역 식별자 재사용

기대 결과: 재사용 불허

상태: NOT_RUN.

관련 정책: [REG-01-E-Q05](REG-01-E_IDENTITY_AND_NAMING.md#reg-01-e-q05).

### TC21

상황: 행정구역의 상위 소속 변경

기대 결과: 연속성 인정 시 식별자 유지

상태: NOT_RUN.

관련 정책: [REG-01-A-Q08](REG-01-A_FOUNDATION.md#reg-01-a-q08), [REG-01-E-Q01](REG-01-E_IDENTITY_AND_NAMING.md#reg-01-e-q01), [REG-01-E-Q03](REG-01-E_IDENTITY_AND_NAMING.md#reg-01-e-q03), [REG-01-E-Q04](REG-01-E_IDENTITY_AND_NAMING.md#reg-01-e-q04), [REG-01-F-Q09](REG-01-F_ADMINISTRATIVE_CHANGES.md#reg-01-f-q09), [REG-01-F-Q11](REG-01-F_ADMINISTRATIVE_CHANGES.md#reg-01-f-q11).

### TC22

상황: 이전 공식 명칭으로 검색

기대 결과: 승인된 이력에 따라 기존 지역 참조

상태: NOT_RUN.

관련 정책: [REG-01-E-Q09](REG-01-E_IDENTITY_AND_NAMING.md#reg-01-e-q09), [REG-01-E-Q13](REG-01-E_IDENTITY_AND_NAMING.md#reg-01-e-q13), [REG-01-E-Q14](REG-01-E_IDENTITY_AND_NAMING.md#reg-01-e-q14).

### TC23

상황: 행정구역 개명 후 철도역 명칭

기대 결과: 별도 변경 없이는 기존 역명 유지

상태: NOT_RUN.

관련 정책: [REG-01-E-Q15](REG-01-E_IDENTITY_AND_NAMING.md#reg-01-e-q15).

### TC24

상황: 동일 도시를 사용하는 복수 시나리오

기대 결과: 정본 식별자는 일관되고 플레이 상태는 독립

상태: NOT_RUN.

관련 정책: [REG-01-A-Q07](REG-01-A_FOUNDATION.md#reg-01-a-q07), [REG-01-D-Q16](REG-01-D_SUBDIVISIONS.md#reg-01-d-q16), [REG-01-E-Q06](REG-01-E_IDENTITY_AND_NAMING.md#reg-01-e-q06), [REG-01-E-Q16](REG-01-E_IDENTITY_AND_NAMING.md#reg-01-e-q16), [REG-01-G-Q01](REG-01-G_SYSTEM_INTEGRATION.md#reg-01-g-q01), [REG-01-G-Q02](REG-01-G_SYSTEM_INTEGRATION.md#reg-01-g-q02), [REG-01-G-Q17](REG-01-G_SYSTEM_INTEGRATION.md#reg-01-g-q17).

### TC25

상황: 행정구역 변경 결정 후 시행 전

기대 결과: 기존 행정구역 상태 유지

상태: NOT_RUN.

관련 정책: [REG-01-A-Q08](REG-01-A_FOUNDATION.md#reg-01-a-q08), [REG-01-F-Q01](REG-01-F_ADMINISTRATIVE_CHANGES.md#reg-01-f-q01), [REG-01-F-Q04](REG-01-F_ADMINISTRATIVE_CHANGES.md#reg-01-f-q04), [REG-01-F-Q10](REG-01-F_ADMINISTRATIVE_CHANGES.md#reg-01-f-q10), [REG-01-G-Q18](REG-01-G_SYSTEM_INTEGRATION.md#reg-01-g-q18).

### TC26

상황: 군의 일반시 승격

기대 결과: 행정적 연속성에 따라 식별자 처리

상태: NOT_RUN.

관련 정책: [REG-01-E-Q04](REG-01-E_IDENTITY_AND_NAMING.md#reg-01-e-q04), [REG-01-F-Q04](REG-01-F_ADMINISTRATIVE_CHANGES.md#reg-01-f-q04), [REG-01-F-Q06](REG-01-F_ADMINISTRATIVE_CHANGES.md#reg-01-f-q06).

### TC27

상황: 기존 도시의 흡수 통합

기대 결과: 존속 지역 식별자 유지

상태: NOT_RUN.

관련 정책: [REG-01-F-Q04](REG-01-F_ADMINISTRATIVE_CHANGES.md#reg-01-f-q04), [REG-01-F-Q07](REG-01-F_ADMINISTRATIVE_CHANGES.md#reg-01-f-q07).

### TC28

상황: 복수 도시의 신설 통합

기대 결과: 신규 식별자 부여 및 기존 이력 보존

상태: NOT_RUN.

관련 정책: [REG-01-F-Q04](REG-01-F_ADMINISTRATIVE_CHANGES.md#reg-01-f-q04), [REG-01-F-Q07](REG-01-F_ADMINISTRATIVE_CHANGES.md#reg-01-f-q07), [REG-01-F-Q11](REG-01-F_ADMINISTRATIVE_CHANGES.md#reg-01-f-q11).

### TC29

상황: 기존 행정구역의 부분 분할

기대 결과: 존속 지역과 신규 지역 구분

상태: NOT_RUN.

관련 정책: [REG-01-F-Q04](REG-01-F_ADMINISTRATIVE_CHANGES.md#reg-01-f-q04), [REG-01-F-Q08](REG-01-F_ADMINISTRATIVE_CHANGES.md#reg-01-f-q08).

### TC30

상황: 기존 행정구역의 완전 분할

기대 결과: 폐지 이력과 신규 식별자 관리

상태: NOT_RUN.

관련 정책: [REG-01-F-Q04](REG-01-F_ADMINISTRATIVE_CHANGES.md#reg-01-f-q04), [REG-01-F-Q08](REG-01-F_ADMINISTRATIVE_CHANGES.md#reg-01-f-q08), [REG-01-F-Q11](REG-01-F_ADMINISTRATIVE_CHANGES.md#reg-01-f-q11).

### TC31

상황: 행정구역 경계 조정

기대 결과: 변경 전후 경계와 유효 기간 보존

상태: NOT_RUN.

관련 정책: [REG-01-A-Q08](REG-01-A_FOUNDATION.md#reg-01-a-q08), [REG-01-F-Q04](REG-01-F_ADMINISTRATIVE_CHANGES.md#reg-01-f-q04), [REG-01-F-Q09](REG-01-F_ADMINISTRATIVE_CHANGES.md#reg-01-f-q09), [REG-01-F-Q11](REG-01-F_ADMINISTRATIVE_CHANGES.md#reg-01-f-q11).

### TC32

상황: 인구 증가에 따른 승격 조건 충족

기대 결과: 별도 행정 결정 없이 자동 승격하지 않음

상태: NOT_RUN.

관련 정책: [REG-01-F-Q03](REG-01-F_ADMINISTRATIVE_CHANGES.md#reg-01-f-q03).

### TC33

상황: 특별시 인구의 전국 집계

기대 결과: 동일 인구 중복 집계 방지

상태: NOT_RUN.

관련 정책: [REG-01-B-Q06](REG-01-B_UPPER_ADMINISTRATIVE_DIVISIONS.md#reg-01-b-q06), [REG-01-B-Q09](REG-01-B_UPPER_ADMINISTRATIVE_DIVISIONS.md#reg-01-b-q09), [REG-01-C-Q13](REG-01-C_BASIC_ADMINISTRATIVE_DIVISIONS.md#reg-01-c-q13), [REG-01-D-Q13](REG-01-D_SUBDIVISIONS.md#reg-01-d-q13).

### TC34

상황: 도시 통합에 따른 인구 증가

기대 결과: 실제 인구 증가와 행정적 집계 변화 구분

상태: NOT_RUN.

관련 정책: [REG-01-F-Q13](REG-01-F_ADMINISTRATIVE_CHANGES.md#reg-01-f-q13), [REG-01-F-Q17](REG-01-F_ADMINISTRATIVE_CHANGES.md#reg-01-f-q17), [REG-01-G-Q04](REG-01-G_SYSTEM_INTEGRATION.md#reg-01-g-q04), [REG-01-G-Q18](REG-01-G_SYSTEM_INTEGRATION.md#reg-01-g-q18).

### TC35

상황: 경계 조정 후 인구 재집계

기대 결과: 실제 원천 데이터 사용

상태: NOT_RUN.

관련 정책: [REG-01-B-Q09](REG-01-B_UPPER_ADMINISTRATIVE_DIVISIONS.md#reg-01-b-q09), [REG-01-C-Q11](REG-01-C_BASIC_ADMINISTRATIVE_DIVISIONS.md#reg-01-c-q11), [REG-01-D-Q12](REG-01-D_SUBDIVISIONS.md#reg-01-d-q12), [REG-01-D-Q13](REG-01-D_SUBDIVISIONS.md#reg-01-d-q13), [REG-01-F-Q12](REG-01-F_ADMINISTRATIVE_CHANGES.md#reg-01-f-q12), [REG-01-F-Q13](REG-01-F_ADMINISTRATIVE_CHANGES.md#reg-01-f-q13), [REG-01-G-Q02](REG-01-G_SYSTEM_INTEGRATION.md#reg-01-g-q02), [REG-01-G-Q18](REG-01-G_SYSTEM_INTEGRATION.md#reg-01-g-q18).

### TC36

상황: 행정구역을 넘는 역세권

기대 결과: 행정 소재지와 실제 접근 범위 구분

상태: NOT_RUN.

관련 정책: [REG-01-A-Q03](REG-01-A_FOUNDATION.md#reg-01-a-q03), [REG-01-A-Q04](REG-01-A_FOUNDATION.md#reg-01-a-q04), [REG-01-D-Q11](REG-01-D_SUBDIVISIONS.md#reg-01-d-q11), [REG-01-D-Q15](REG-01-D_SUBDIVISIONS.md#reg-01-d-q15), [REG-01-G-Q03](REG-01-G_SYSTEM_INTEGRATION.md#reg-01-g-q03), [REG-01-G-Q06](REG-01-G_SYSTEM_INTEGRATION.md#reg-01-g-q06).

### TC37

상황: 무정차 통과 지역

기대 결과: 통과만으로 여객 서비스 인정하지 않음

상태: NOT_RUN.

관련 정책: [REG-01-A-Q03](REG-01-A_FOUNDATION.md#reg-01-a-q03), [REG-01-C-Q08](REG-01-C_BASIC_ADMINISTRATIVE_DIVISIONS.md#reg-01-c-q08), [REG-01-G-Q06](REG-01-G_SYSTEM_INTEGRATION.md#reg-01-g-q06).

### TC38

상황: 복수 행정구역에 걸친 차량기지

기대 결과: 시설 정체성과 실제 점유 범위 구분

상태: NOT_RUN.

관련 정책: [REG-01-D-Q15](REG-01-D_SUBDIVISIONS.md#reg-01-d-q15), [REG-01-F-Q14](REG-01-F_ADMINISTRATIVE_CHANGES.md#reg-01-f-q14), [REG-01-G-Q05](REG-01-G_SYSTEM_INTEGRATION.md#reg-01-g-q05), [REG-01-G-Q09](REG-01-G_SYSTEM_INTEGRATION.md#reg-01-g-q09).

### TC39

상황: 해금 지역과 미해금 지역의 통합

기대 결과: 통합 지역 전체 자동 해금 금지

상태: NOT_RUN.

관련 정책: [REG-01-A-Q06](REG-01-A_FOUNDATION.md#reg-01-a-q06), [REG-01-A-Q07](REG-01-A_FOUNDATION.md#reg-01-a-q07), [REG-01-B-Q10](REG-01-B_UPPER_ADMINISTRATIVE_DIVISIONS.md#reg-01-b-q10), [REG-01-C-Q09](REG-01-C_BASIC_ADMINISTRATIVE_DIVISIONS.md#reg-01-c-q09), [REG-01-F-Q16](REG-01-F_ADMINISTRATIVE_CHANGES.md#reg-01-f-q16), [REG-01-G-Q07](REG-01-G_SYSTEM_INTEGRATION.md#reg-01-g-q07), [REG-01-G-Q18](REG-01-G_SYSTEM_INTEGRATION.md#reg-01-g-q18).

### TC40

상황: 지역 접근 권한 획득

기대 결과: 개별 사업 승인 자동 부여 금지

상태: NOT_RUN.

관련 정책: [REG-01-A-Q06](REG-01-A_FOUNDATION.md#reg-01-a-q06), [REG-01-A-Q07](REG-01-A_FOUNDATION.md#reg-01-a-q07), [REG-01-B-Q10](REG-01-B_UPPER_ADMINISTRATIVE_DIVISIONS.md#reg-01-b-q10), [REG-01-C-Q02](REG-01-C_BASIC_ADMINISTRATIVE_DIVISIONS.md#reg-01-c-q02), [REG-01-C-Q08](REG-01-C_BASIC_ADMINISTRATIVE_DIVISIONS.md#reg-01-c-q08), [REG-01-C-Q09](REG-01-C_BASIC_ADMINISTRATIVE_DIVISIONS.md#reg-01-c-q09), [REG-01-D-Q14](REG-01-D_SUBDIVISIONS.md#reg-01-d-q14), [REG-01-G-Q08](REG-01-G_SYSTEM_INTEGRATION.md#reg-01-g-q08), [REG-01-G-Q09](REG-01-G_SYSTEM_INTEGRATION.md#reg-01-g-q09).

### TC41

상황: 복수 도시에서 근무하는 직원

기대 결과: 고용 관계 중복 생성 방지

상태: NOT_RUN.

관련 정책: [REG-01-G-Q10](REG-01-G_SYSTEM_INTEGRATION.md#reg-01-g-q10), [REG-01-G-Q18](REG-01-G_SYSTEM_INTEGRATION.md#reg-01-g-q18).

### TC42

상황: 신규 지역 진출

기대 결과: 부서 조직 자동 생성 방지

상태: NOT_RUN.

관련 정책: [REG-01-G-Q11](REG-01-G_SYSTEM_INTEGRATION.md#reg-01-g-q11), [REG-01-G-Q18](REG-01-G_SYSTEM_INTEGRATION.md#reg-01-g-q18).

### TC43

상황: 복수 지역의 회사 공통 비용

기대 결과: 중복 귀속 방지

상태: NOT_RUN.

관련 정책: [REG-01-F-Q17](REG-01-F_ADMINISTRATIVE_CHANGES.md#reg-01-f-q17), [REG-01-G-Q13](REG-01-G_SYSTEM_INTEGRATION.md#reg-01-g-q13), [REG-01-G-Q18](REG-01-G_SYSTEM_INTEGRATION.md#reg-01-g-q18).

### TC44

상황: 지역 해금 후 행정기관 평가

기대 결과: 실제 인정 활동 없이 자동 상승하지 않음

상태: NOT_RUN.

관련 정책: [REG-01-F-Q17](REG-01-F_ADMINISTRATIVE_CHANGES.md#reg-01-f-q17), [REG-01-G-Q15](REG-01-G_SYSTEM_INTEGRATION.md#reg-01-g-q15), [REG-01-G-Q18](REG-01-G_SYSTEM_INTEGRATION.md#reg-01-g-q18).

### TC45

상황: 시철에서 국철로 전환

기대 결과: 공통 국가 행정구역 정본 유지

상태: NOT_RUN.

관련 정책: [REG-01-G-Q16](REG-01-G_SYSTEM_INTEGRATION.md#reg-01-g-q16).

### TC46

상황: 행정구역 변경 후 기존 사업·계약

기대 결과: 기록 보존 및 승인된 승계 정책 적용

상태: NOT_RUN.

관련 정책: [REG-01-F-Q14](REG-01-F_ADMINISTRATIVE_CHANGES.md#reg-01-f-q14), [REG-01-F-Q15](REG-01-F_ADMINISTRATIVE_CHANGES.md#reg-01-f-q15), [REG-01-G-Q14](REG-01-G_SYSTEM_INTEGRATION.md#reg-01-g-q14), [REG-01-G-Q18](REG-01-G_SYSTEM_INTEGRATION.md#reg-01-g-q18).

### TC47

상황: 기존 MVP·C01 실행

기대 결과: 별도 적용 승인 없이 기존 범위 유지

상태: NOT_RUN.

관련 정책: [REG-01-A-Q05](REG-01-A_FOUNDATION.md#reg-01-a-q05), [REG-01-A-Q07](REG-01-A_FOUNDATION.md#reg-01-a-q07), [REG-01-B-Q12](REG-01-B_UPPER_ADMINISTRATIVE_DIVISIONS.md#reg-01-b-q12), [REG-01-D-Q16](REG-01-D_SUBDIVISIONS.md#reg-01-d-q16), [REG-01-E-Q06](REG-01-E_IDENTITY_AND_NAMING.md#reg-01-e-q06), [REG-01-E-Q16](REG-01-E_IDENTITY_AND_NAMING.md#reg-01-e-q16), [REG-01-F-Q18](REG-01-F_ADMINISTRATIVE_CHANGES.md#reg-01-f-q18), [REG-01-G-Q17](REG-01-G_SYSTEM_INTEGRATION.md#reg-01-g-q17).

### TC48

상황: 변경 기능이 비활성화된 시나리오

기대 결과: 행정구역 변경 기능 미적용

상태: NOT_RUN.

관련 정책: [REG-01-A-Q07](REG-01-A_FOUNDATION.md#reg-01-a-q07), [REG-01-D-Q16](REG-01-D_SUBDIVISIONS.md#reg-01-d-q16), [REG-01-F-Q01](REG-01-F_ADMINISTRATIVE_CHANGES.md#reg-01-f-q01), [REG-01-F-Q18](REG-01-F_ADMINISTRATIVE_CHANGES.md#reg-01-f-q18), [REG-01-G-Q17](REG-01-G_SYSTEM_INTEGRATION.md#reg-01-g-q17).


## Open questions

- OQ01 — 전국 군의 수량·명칭·소속 | 지역 데이터 기획 — OPEN
- OQ02 — 도시별 자치구·행정구 구성 | 지역 데이터 기획 — OPEN
- OQ03 — 읍·면·동·리의 수량 및 공식 명칭 | 지역 데이터 기획 — OPEN
- OQ04 — 행정구 설치의 상세 조건 | 행정구역 상세 기획 — OPEN
- OQ05 — 행정구역 고유 식별자의 기술 형식 | 개발 — OPEN
- OQ06 — 실제 행정구역 식별자 할당 | 지역 데이터 기획 — OPEN
- OQ07 — 전국 지도 및 행정구역 경계 | REG-02 — OPEN
- OQ08 — 행정구역 면적 및 공간 좌표 | REG-02 — OPEN
- OQ09 — 실제 지리적 인접 및 특수 연결 | REG-02 — OPEN
- OQ10 — 시설 소재지·점유 범위 판정 방식 | REG-02 — OPEN
- OQ11 — 초기 선택 가능 도시 및 지역 분류 | REG-03 — OPEN
- OQ12 — 시철의 군 지역 접근 및 해금 | REG-04 — OPEN
- OQ13 — 사철의 지역 진출 조건 | REG-05 — OPEN
- OQ14 — 국철 전환 시 군 사업 실적 인정 | REG-06 — OPEN
- OQ15 — 행정구역 변경 시 지역 접근 권한 승계 | REG-04~08 — OPEN
- OQ16 — 복수 행정구역 사업의 허가 및 관할 | REG-07 — OPEN
- OQ17 — 기존 사업·계약·기관 권한의 실제 승계 | REG-07 및 사업 기획 — OPEN
- OQ18 — 기존 C01 행정구역의 공식 대응 | REG-08 및 적용 기획 — OPEN
- OQ19 — 기존 세이브의 전환 조건 및 효력 | REG-08·개발 — OPEN
- OQ20 — 행정구역 승격·강등·통합·분할의 상세 조건 | 후속 행정구역 변경 기획 — OPEN
- OQ21 — 행정구역 변경의 발생 주기 및 효력 시점 | 시나리오·밸런스 기획 — OPEN
- OQ22 — 변경 전후 지역 정보 재집계 상세 산식 | RIF — OPEN
- OQ23 — 지역별 인력·조직·재무·기관 평가 세칙 | EMP·DPT·재무·기관 기획 — OPEN
- OQ24 — 실제 기능 적용·UI·저장·장기 제품 검증 | HQ·디자인·개발 — OPEN

[결정 색인](REG-01_DECISION_INDEX.md). 제품 로드·플레이·빌드·저장·성능 모두 NOT_RUN.

## 참조 검토의 한계

관련 정책 참조는 전 조항 검증을 뜻하지 않는다. 직접 대응 없는 정책은 결정 색인에 별도 표시하였다. 48개 승인 사례의 수와 의미는 유지한다.

## 정적 정합성 검토 기준

IC01~10: A의 단일 소속과 B~D의 위계, B~C 유형, 특별·광역시 복수 역할, C~D 구 구분, D~E 위계/ID, E~F ID·명칭 이력, F~G 상태 및 권한, A~G 시나리오 보호를 검토한다. 정책 문구의 직접 충돌은 확인되지 않았다. 제품 통과를 의미하지 않는다.

REG-00과 RIF-00~07의 기존 권한·정보 원본·집계·성장·효력 기준을 변경하지 않는다. 타 분야에서는 [EMP-EXT](../employee/EMP-EXT.md), [DPT-05](../department/DPT-05_CUSTOM_DEPARTMENTS_AND_TEAMS.md), [회사 상태값 v0.35](../company-state/README.md)의 적용 경계를 유지한다. C01 P01의 원안 대응은 미확정이다. 타 분야 상세 승인 정본의 전수 검증은 별도 범위로 남긴다.
