# REG-01-H 통합 검토

OWNER 승인 권고 10건, 신규 정책 0건. 내부 예비 정합성 검토; 최신 타 분야 정본 전수 대조 미완료.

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

- TC01 — 4개 유형·37 광역 — NOT_RUN; 관련 모듈 후보: A, B
- TC02 — 193 도시 — NOT_RUN; 관련 모듈 후보: A, B
- TC03 — 특별시 복수 역할 중복 금지 — NOT_RUN; 관련 모듈 후보: A, B
- TC04 — 지리 권역과 행정 소속 분리 — NOT_RUN; 관련 모듈 후보: A, B
- TC05 — 都·島 유형 구분 — NOT_RUN; 관련 모듈 후보: A, B
- TC06 — 일반시 허용 상위 소속 — NOT_RUN; 관련 모듈 후보: A, B
- TC07 — 복수 직속 소속 거부 — NOT_RUN; 관련 모듈 후보: A, B
- TC08 — 순환 관계 거부 — NOT_RUN; 관련 모듈 후보: A, B
- TC09 — 자치구 도시 중복 집계 금지 — NOT_RUN; 관련 모듈 후보: C, D
- TC10 — 자치구·행정구 구분 — NOT_RUN; 관련 모듈 후보: C, D
- TC11 — 행정구 없는 일반시 허용 — NOT_RUN; 관련 모듈 후보: C, D
- TC12 — 읍면동 혼합 허용 — NOT_RUN; 관련 모듈 후보: C, D
- TC13 — 군 읍면리 위계 — NOT_RUN; 관련 모듈 후보: C, D
- TC14 — 리 미확정 정보 임의 생성 금지 — NOT_RUN; 관련 모듈 후보: C, D
- TC15 — 지역별 하위 수량 차이 — NOT_RUN; 관련 모듈 후보: C, D
- TC16 — 잘못된 위계 거부 — NOT_RUN; 관련 모듈 후보: C, D
- TC17 — 동명 별도 ID — NOT_RUN; 관련 모듈 후보: E
- TC18 — 동일 상위 공식명 중복 거부 — NOT_RUN; 관련 모듈 후보: E
- TC19 — 개명 ID 유지 — NOT_RUN; 관련 모듈 후보: E
- TC20 — 폐지 ID 재사용 금지 — NOT_RUN; 관련 모듈 후보: E
- TC21 — 소속 변경 ID 유지 — NOT_RUN; 관련 모듈 후보: E
- TC22 — 이전 명칭 검색 — NOT_RUN; 관련 모듈 후보: E
- TC23 — 개명 후 역명 유지 — NOT_RUN; 관련 모듈 후보: E
- TC24 — 시나리오 ID 일관·상태 독립 — NOT_RUN; 관련 모듈 후보: E
- TC25 — 시행 전 기존 상태 — NOT_RUN; 관련 모듈 후보: F
- TC26 — 승격 연속성 판단 — NOT_RUN; 관련 모듈 후보: F
- TC27 — 흡수 통합 존속 ID — NOT_RUN; 관련 모듈 후보: F
- TC28 — 신설 통합 신규 ID — NOT_RUN; 관련 모듈 후보: F
- TC29 — 부분 분할 존속·신규 구분 — NOT_RUN; 관련 모듈 후보: F
- TC30 — 완전 분할 이력·신규 ID — NOT_RUN; 관련 모듈 후보: F
- TC31 — 경계·유효 기간 이력 — NOT_RUN; 관련 모듈 후보: F
- TC32 — 자동 승격 금지 — NOT_RUN; 관련 모듈 후보: F
- TC33 — 특별시 인구 중복 금지 — NOT_RUN; 관련 모듈 후보: F, G
- TC34 — 통합 집계와 성장 구분 — NOT_RUN; 관련 모듈 후보: F, G
- TC35 — 원천 기반 재집계 — NOT_RUN; 관련 모듈 후보: F, G
- TC36 — 역세권과 소재지 구분 — NOT_RUN; 관련 모듈 후보: F, G
- TC37 — 무정차 통과 서비스 불인정 — NOT_RUN; 관련 모듈 후보: F, G
- TC38 — 차량기지 점유·정체성 구분 — NOT_RUN; 관련 모듈 후보: F, G
- TC39 — 통합 자동 해금 금지 — NOT_RUN; 관련 모듈 후보: F, G
- TC40 — 접근과 사업 승인 분리 — NOT_RUN; 관련 모듈 후보: F, G
- TC41 — 고용 중복 금지 — NOT_RUN; 관련 모듈 후보: G
- TC42 — 부서 자동 생성 금지 — NOT_RUN; 관련 모듈 후보: G
- TC43 — 공통 비용 중복 금지 — NOT_RUN; 관련 모듈 후보: G
- TC44 — 기관 평가 자동 상승 금지 — NOT_RUN; 관련 모듈 후보: G
- TC45 — 국철 전환 공통 정본 — NOT_RUN; 관련 모듈 후보: G
- TC46 — 계약 기록·개별 승계 — NOT_RUN; 관련 모듈 후보: G
- TC47 — MVP·C01 보호 — NOT_RUN; 관련 모듈 후보: G
- TC48 — 비활성 시나리오 변경 금지 — NOT_RUN; 관련 모듈 후보: G

## Open questions

- OQ01 — 군 수량·명칭·소속 — OPEN
- OQ02 — 자치구·행정구 구성 — OPEN
- OQ03 — 읍면동리 수량·명칭 — OPEN
- OQ04 — 행정구 설치 조건 — OPEN
- OQ05 — ID 기술 형식 — OPEN
- OQ06 — 실제 ID 할당 — OPEN
- OQ07 — 지도·경계 — OPEN
- OQ08 — 면적·좌표 — OPEN
- OQ09 — 인접·특수 연결 — OPEN
- OQ10 — 시설 공간 판정 — OPEN
- OQ11 — 초기 선택 도시 — OPEN
- OQ12 — 시철 군 접근 — OPEN
- OQ13 — 사철 진출 — OPEN
- OQ14 — 국철 군 실적 — OPEN
- OQ15 — 접근 승계 — OPEN
- OQ16 — 복수 지역 허가·관할 — OPEN
- OQ17 — 계약·기관 권한 승계 — OPEN
- OQ18 — C01 대응 — OPEN
- OQ19 — 세이브 전환 — OPEN
- OQ20 — 승격·강등·통합·분할 조건 — OPEN
- OQ21 — 변경 주기·효력 — OPEN
- OQ22 — 재집계 산식 — OPEN
- OQ23 — 인력·조직·재무·기관 세칙 — OPEN
- OQ24 — 제품 적용·UI·저장·검증 — OPEN

[결정 색인](REG-01_DECISION_INDEX.md). 제품 로드·플레이·빌드·저장·성능 모두 NOT_RUN.
