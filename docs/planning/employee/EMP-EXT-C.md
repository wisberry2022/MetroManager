# EMP-EXT-C · 난이도와 성장

v1.0 · OWNER_POLICY_APPROVED · POST-MVP · 2026-12-06 KST

[통합 명세](EMP-EXT.md) · [결정 색인](EMP-EXT_DECISION_INDEX.md) · [통합 의존성·기대 검증](EMP-EXT-G.md)

### EMP-EXT-C-Q01

**난이도의 역할 · OWNER B안**

난이도는 적용 복잡도와 경영 책임의 차이로 표현한다. 직원·임금·생산성·퇴사 등에 별도의 일률 수치 페널티를 가하지 않는다.

선행·보존 원본 — [EMP-01](EMP-01_ATTRIBUTES.md) · [EMP-03](EMP-03_PRODUCTIVITY.md) · [EMP-04-E](EMP-04-E_AGGREGATION_AND_DISCLOSURE.md) · [EMP-05](EMP-05_EMPLOYMENT.md) · [EMP-06](EMP-06_HR_AND_COMPENSATION.md).

### EMP-EXT-C-Q02

**난이도별 후보 · OWNER B안**

아래 후보 행렬을 적용한다. 기본 대상은 채택 검토 우선순위이지 활성화가 아니며 C01 구내식당의 별도 승인 조건을 그대로 둔다.

선행·보존 원본 — [EMP-07](EMP-07_EMPLOYEE_WELFARE.md) · [C01-CAF](C01_EMP_CAFETERIA.md) · [EMP-09-A](EMP-09-A_SCENARIO_TRANSITION.md).

### EMP-EXT-C-Q03

**성장 요건 · OWNER B안**

실제 조직·인원·권한, 사업과 담당 업무, 복지 수요·시설 등 해당 묶음의 복합 조건을 본다. 단일 인원 기준으로 일괄 개방하지 않으며 상세 임계값은 EXT-OPEN-02다.

선행·보존 원본 — [EMP-02](EMP-02_ORGANIZATION.md) · [EMP-03](EMP-03_PRODUCTIVITY.md) · [EMP-07](EMP-07_EMPLOYEE_WELFARE.md) · [EMP-09-A](EMP-09-A_SCENARIO_TRANSITION.md).

### EMP-EXT-C-Q04

**직원과 생산성 · OWNER B안**

능력치·성격·학력·자격과 업무 수행은 EMP-01/03 공통 규칙을 따른다. 같은 유효 직원·직무·상태·환경이면 난이도만으로 생산성이 달라지지 않는다.

선행·보존 원본 — [EMP-01](EMP-01_ATTRIBUTES.md) · [EMP-02](EMP-02_ORGANIZATION.md) · [EMP-03](EMP-03_PRODUCTIVITY.md).

### EMP-EXT-C-Q05

**급여와 퇴사 · OWNER B안**

임금 및 자진퇴사 산식과 적용 시점을 공통으로 사용한다. 실제 계약·경험·업무·만족도에서 생긴 차이는 반영하되 난이도 배수는 추가하지 않는다.

선행·보존 원본 — [EMP-04-E](EMP-04-E_AGGREGATION_AND_DISCLOSURE.md) · [EMP-05](EMP-05_EMPLOYMENT.md) · [EMP-06](EMP-06_HR_AND_COMPENSATION.md).

### EMP-EXT-C-Q06

**노사 묶음과 설치 · OWNER B안**

묶음 06 적용 여부와 노조 설치 여부는 별개다. 노사가 적용된 신규 회사는 EMP-08-A에 따라 쉬움·보통 미설치, 어려움·극한 설치를 최초 1회 초기화한다. 기존 회사에 첫 적용할 때에는 이를 소급하지 않는다. 인피니트 신규 회사는 F-Q05 적용.

선행·보존 원본 — [EMP-08-A](EMP-08-A_UNION_PETITION.md) · [EMP-08-B](EMP-08-B_VOTING_AND_DISSOLUTION.md) · [EMP-09-A](EMP-09-A_SCENARIO_TRANSITION.md).

### EMP-EXT-C-Q07

**경영 지원 · OWNER B안**

추천·보고·알림은 실제 유효 자료와 승인된 공개·권한 범위에서 제공한다. 숨은 값 노출·자동 관측·권한 없는 자동 집행을 금지한다.

선행·보존 원본 — [EMP-04-E](EMP-04-E_AGGREGATION_AND_DISCLOSURE.md) · [EMP-06-E](EMP-06-E_DELEGATION_AND_COUNSELING.md) · [EMP-09](EMP-09_INTEGRATION_AND_BALANCE.md).

## 난이도 후보 행렬

| 묶음 | 쉬움 | 보통 | 어려움 | 극한 |
|---|---|---|---|---|
| 01 기본 인사 | 기본 대상 | 기본 대상 | 기본 대상 | 기본 대상 |
| 02 업무·운영 | 기본 대상 | 기본 대상 | 기본 대상 | 기본 대상 |
| 03 만족도·관계 | 조건부 대상 | 기본 대상 | 기본 대상 | 기본 대상 |
| 04 고급 인사 | 조건부 대상 | 조건부 대상 | 기본 대상 | 기본 대상 |
| 05 복지 | 조건부 대상 | 조건부 대상 | 기본 대상 | 기본 대상 |
| 06 노사 | 기본 제외 | 조건부 대상 | 기본 대상 | 기본 대상 |

Agent-ID: AGT-PLN-0013
Task-ID: PLN-060
