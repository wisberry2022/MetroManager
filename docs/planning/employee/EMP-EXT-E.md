# EMP-EXT-E · 시나리오 초기 프로필

v1.0 · OWNER_POLICY_APPROVED · POST-MVP · 2026-12-06 KST

[통합 명세](EMP-EXT.md) · [결정 색인](EMP-EXT_DECISION_INDEX.md) · [통합 의존성·기대 검증](EMP-EXT-G.md)

### EMP-EXT-E-Q01

**시나리오 시작 형식 · OWNER B안**

신설·최소 운영 준비·기존 성장·회복은 설정 후보 유형이다. 실제 채택 목록이나 시나리오 구현을 승인한 것이 아니다(EXT-OPEN-01).

선행·보존 원본 — [EMP-00](EMP-00_FOUNDATION.md) · [EMP-09-A](EMP-09-A_SCENARIO_TRANSITION.md).

### EMP-EXT-E-Q02

**초기 인력 배치 · OWNER B안**

사업 단계와 실제 부서·직무·교대·필수 자격·예정 결원·급여 부담을 대조한다. 예시 인원·급여를 공통 기본값으로 쓰지 않는다(EXT-OPEN-03).

선행·보존 원본 — [EMP-02](EMP-02_ORGANIZATION.md) · [EMP-03](EMP-03_PRODUCTIVITY.md) · [EMP-05](EMP-05_EMPLOYMENT.md) · [EMP-06](EMP-06_HR_AND_COMPENSATION.md).

### EMP-EXT-E-Q03

**고정·생성 직원 · OWNER B안**

스토리 고정 직원과 승인된 EMP-01 생성 직원을 함께 둘 수 있다. 최초 확정한 개인·속성은 저장하며 로드 때 다시 추첨하지 않는다.

선행·보존 원본 — [EMP-01](EMP-01_ATTRIBUTES.md) · [EMP-09-B](EMP-09-B_EVENT_RECOVERY.md).

### EMP-EXT-E-Q04

**계약·지급 개시 · OWNER B안**

각 직원의 실제 계약·고용 형태·지급 의무·일정·기발생 잔액을 근거로 둔다. 기존 재직자는 신규 채용으로 처리하지 않는다.

선행·보존 원본 — [EMP-05](EMP-05_EMPLOYMENT.md) · [EMP-06](EMP-06_HR_AND_COMPENSATION.md) · [EMP-09-A](EMP-09-A_SCENARIO_TRANSITION.md) · [EMP-09-B](EMP-09-B_EVENT_RECOVERY.md).

### EMP-EXT-E-Q05

**관계와 만족도 초기화 · OWNER B안**

신규 고용은 EMP-04/05의 승인 초기화, 기존 고용은 승인된 실제 상태·이력을 사용한다. 누락된 경험·관계·관측값을 만들거나 임의로 0으로 채우지 않는다.

선행·보존 원본 — [EMP-04](EMP-04_SATISFACTION.md) · [EMP-04-E](EMP-04-E_AGGREGATION_AND_DISCLOSURE.md) · [EMP-05](EMP-05_EMPLOYMENT.md).

### EMP-EXT-E-Q06

**초기 채용 적격성 · OWNER B안**

실제 채용 방식·한도·자리·자격·인력·시간을 확인한다. 직원 0명의 사철은 내부 소개 경로를 사용할 수 없다. 기존 승인 CEO 행동을 보존한다.

선행·보존 원본 — [EMP-02](EMP-02_ORGANIZATION.md) · [EMP-05-A](EMP-05-A_EMPLOYMENT_RELATIONSHIPS.md) · [EMP-05-B](EMP-05-B_RECRUITMENT.md) · [EMP-05-C](EMP-05-C_SELECTION_AND_ENTRY.md).

### EMP-EXT-E-Q07

**신규·기존 노사 · OWNER B안**

신규 회사는 EMP-08 초기 정책(C-Q06과 인피니트 F-Q05), 기존 회사는 승인된 실제 노조 상태·합의·미결 약정 및 이행 여건을 보존한다. 과거 상태를 신규 회사 기본값으로 덮지 않는다.

선행·보존 원본 — [EMP-08-A](EMP-08-A_UNION_PETITION.md) · [EMP-08-B](EMP-08-B_VOTING_AND_DISSOLUTION.md) · [EMP-09-A](EMP-09-A_SCENARIO_TRANSITION.md).

### EMP-EXT-E-Q08

**시작 프로필 · OWNER B안**

SCENARIO-EMPLOYEE-PROFILE에 ID·버전·승인 근거, 난이도·유형·시작 형식, 묶음별 상태와 선행 증거, 조직·권한, 직원·자격, 고용·급여, 실제 상태·이력 증거, 복지·노사, 성장·전환 및 기대 검증을 기록한다. 승인된 해당 없음(N/A)과 미결·미확인(TBD)을 구분한다.

선행·보존 원본 — [EMP-00](EMP-00_FOUNDATION.md) · [EMP-02](EMP-02_ORGANIZATION.md) · [EMP-04-E](EMP-04-E_AGGREGATION_AND_DISCLOSURE.md) · [EMP-05](EMP-05_EMPLOYMENT.md) · [EMP-06](EMP-06_HR_AND_COMPENSATION.md) · [EMP-07](EMP-07_EMPLOYEE_WELFARE.md) · [EMP-08](EMP-08_LABOR_RELATIONS.md) · [EMP-09-A](EMP-09-A_SCENARIO_TRANSITION.md).

Agent-ID: AGT-PLN-0013
Task-ID: PLN-060
