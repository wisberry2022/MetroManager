# EMP-EXT-B · 기능 묶음과 도입 상태

v1.0 · OWNER_POLICY_APPROVED · POST-MVP · 2026-12-06 KST

[통합 명세](EMP-EXT.md) · [결정 색인](EMP-EXT_DECISION_INDEX.md) · [통합 의존성·기대 검증](EMP-EXT-G.md)

### EMP-EXT-B-Q01

**기능 묶음 · OWNER B안**

01 기본 직원 정보·조직·고용·채용·급여, 02 업무·운행 배치·근무시간·생산성·교대·결원·인계, 03 만족도·관계·자진퇴사 영향, 04 고급 인사(평가·승진·교육·자격·성과급·위임), 05 복지, 06 노동조합·노사관계를 구분한다.

선행·보존 원본 — [EMP-00](EMP-00_FOUNDATION.md) · [EMP-01](EMP-01_ATTRIBUTES.md) · [EMP-02](EMP-02_ORGANIZATION.md) · [EMP-03](EMP-03_PRODUCTIVITY.md) · [EMP-04](EMP-04_SATISFACTION.md) · [EMP-05](EMP-05_EMPLOYMENT.md) · [EMP-06](EMP-06_HR_AND_COMPENSATION.md) · [EMP-07](EMP-07_EMPLOYEE_WELFARE.md) · [EMP-08](EMP-08_LABOR_RELATIONS.md).

### EMP-EXT-B-Q02

**필수 선행 조건 · OWNER B안**

도입 대상의 실제 작동에 필수인 선행 기능과 자료만 요구한다. 권장 기능을 필수로 묶지 않는다. 시나리오 승인·필수 선행·실제 자료가 확보된 묶음만 진행한다.

선행·보존 원본 — [EMP-09-A](EMP-09-A_SCENARIO_TRANSITION.md).

### EMP-EXT-B-Q03

**선행 확인 단위 · OWNER B안**

묶음 전체가 아닌 개별 기능과 자료를 확인한다. 같은 역할을 충족하는 승인된 시나리오 기능을 재사용할 수 있다. 가상의 기본값·대체 기능을 만들지 않는다. 비용·상태 귀속이 불명확하게 겹치면 관련 묶음을 보류한다.

선행·보존 원본 — [EMP-09-A](EMP-09-A_SCENARIO_TRANSITION.md) · [EMP-09-B](EMP-09-B_EVENT_RECOVERY.md).

### EMP-EXT-B-Q04

**상태 분리 · OWNER B안**

NOT_AVAILABLE은 허용되지 않음, LOCKED는 조건·자료 미충족, AVAILABLE은 적격이나 미적용, PENDING_ACTIVATION은 명시 확인 후 효력 대기, ACTIVE는 효력 발생 상태다. 프리셋·후보·성장 충족은 ACTIVE가 아니다.

선행·보존 원본 — [EMP-09-A](EMP-09-A_SCENARIO_TRANSITION.md).

### EMP-EXT-B-Q05

**활성화 후 성장 역행 · OWNER B안**

조건을 다시 밑돌아도 ACTIVE를 자동 해제하지 않는다. 시설·인력·자격 등 실제 일별 운영 조건이 부족하면 해당 업무만 기존 제한을 따른다.

선행·보존 원본 — [EMP-02](EMP-02_ORGANIZATION.md) · [EMP-03](EMP-03_PRODUCTIVITY.md) · [EMP-07](EMP-07_EMPLOYEE_WELFARE.md) · [EMP-09-A](EMP-09-A_SCENARIO_TRANSITION.md).

### EMP-EXT-B-Q06

**인피니트 해제 · OWNER B안**

선택 묶음만 F의 조건 및 안전한 전환을 충족할 때 해제할 수 있다. 진행 건·권리·의무·예약·이력을 자동 삭제하지 않는다.

선행·보존 원본 — [EMP-08-B](EMP-08-B_VOTING_AND_DISSOLUTION.md) · [EMP-09-A](EMP-09-A_SCENARIO_TRANSITION.md) · [EMP-09-B](EMP-09-B_EVENT_RECOVERY.md).

Agent-ID: AGT-PLN-0013
Task-ID: PLN-060
