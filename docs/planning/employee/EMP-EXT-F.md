# EMP-EXT-F · 인피니트 설정과 생애주기

v1.0 · OWNER_POLICY_APPROVED · POST-MVP · 2026-12-06 KST

[통합 명세](EMP-EXT.md) · [결정 색인](EMP-EXT_DECISION_INDEX.md) · [통합 의존성·기대 검증](EMP-EXT-G.md)

### EMP-EXT-F-Q01

**프리셋 · OWNER B안**

간편은 01·02, 표준은 01·02·03·05, 고급은 01~06을 선택한다. 프리셋 선택은 승인·선행 확인·실제 활성화를 대체하지 않는다.

선행·보존 원본 — [EMP-00](EMP-00_FOUNDATION.md) · [EMP-09-A](EMP-09-A_SCENARIO_TRANSITION.md).

### EMP-EXT-F-Q02

**최소 고정 범위 · OWNER B안**

실제 고용·기본 급여·직원 배치·운영 책임에 필요한 01·02 최소 기능은 끌 수 없다. 01·02 전체 강제를 뜻하지 않으며 03~06은 선택 대상이다.

선행·보존 원본 — [EMP-02](EMP-02_ORGANIZATION.md) · [EMP-03](EMP-03_PRODUCTIVITY.md) · [EMP-05](EMP-05_EMPLOYMENT.md) · [EMP-06](EMP-06_HR_AND_COMPENSATION.md).

### EMP-EXT-F-Q03

**누락 선행 조건 · OWNER B안**

미충족 개별 기능과 자료를 설명한다. 필요한 설정의 명시적 동의를 얻고 실제 조건을 충족하거나 선택 철회·보류로 처리한다. 가상 기본값으로 통과시키지 않는다.

선행·보존 원본 — [EMP-09-A](EMP-09-A_SCENARIO_TRANSITION.md).

### EMP-EXT-F-Q04

**인피니트 시작 프로필 · OWNER B안**

회사 유형·조직·인원·계약·복지·노사 상태의 선택은 승인된 프로필 범위 안에서만 허용한다. 국철 직접 시작 허용과 조건은 EXT-OPEN-07이다.

선행·보존 원본 — [EMP-02](EMP-02_ORGANIZATION.md) · [EMP-05](EMP-05_EMPLOYMENT.md) · [EMP-07](EMP-07_EMPLOYEE_WELFARE.md) · [EMP-08](EMP-08_LABOR_RELATIONS.md) · [EMP-09-A](EMP-09-A_SCENARIO_TRANSITION.md).

### EMP-EXT-F-Q05

**신규 회사 노조 선택 · OWNER B안**

노사 기능을 적용한 인피니트 신규 회사는 최초 1회 설치 또는 미설치를 선택할 수 있다. 미설치는 묶음 비활성화가 아니고, 선택 자체에 비용·만족도·평판 효과를 부여하지 않는다. 실제 승인 시작 자료가 필요하며 직원 0명 설치는 EXT-OPEN-08이다.

선행·보존 원본 — [EMP-04](EMP-04_SATISFACTION.md) · [EMP-08-A](EMP-08-A_UNION_PETITION.md) · [EMP-08-B](EMP-08-B_VOTING_AND_DISSOLUTION.md).

### EMP-EXT-F-Q06

**플레이 중 전환 · OWNER B안**

안전한 활성화·해제는 플레이어 명시 확인 뒤 다음 게임일 00:00에 효력이 발생한다(00:00 확인도 다음 날). 경계에서 조건을 재검증하고 기존 사건·의무·권리를 보존한다. 단순 로드·재확인으로 중복 예약하지 않으며 미충족 시 자동 적용하지 않는다. 재시도 세칙 미확정.

선행·보존 원본 — [EMP-09-A](EMP-09-A_SCENARIO_TRANSITION.md) · [EMP-09-B](EMP-09-B_EVENT_RECOVERY.md).

### EMP-EXT-F-Q07

**해제 전 종결과 승계 · OWNER B안**

선행 의존성을 확인하고 진행 건을 올바르게 종결하거나 승인된 방식으로 승계한다. 유효 권리·채무·청구·예약·기록을 보존한다. 존속 노조는 해제를 막으며 설정 해제는 해산이 아니다. 세부 종료 기준은 EXT-OPEN-10이다.

선행·보존 원본 — [EMP-08-B](EMP-08-B_VOTING_AND_DISSOLUTION.md) · [EMP-09-A](EMP-09-A_SCENARIO_TRANSITION.md) · [EMP-09-B](EMP-09-B_EVENT_RECOVERY.md).

### EMP-EXT-F-Q08

**재활성화 · OWNER B안**

이력·효과와 이미 경과한 게임 시간을 보존하고 계약·자격 등 유효성을 재검증한다. 그 사이 만료된 자격은 부활시키지 않으며 비적용 기간의 사건을 만들어 소급하지 않는다.

선행·보존 원본 — [EMP-02](EMP-02_ORGANIZATION.md) · [EMP-05](EMP-05_EMPLOYMENT.md) · [EMP-06](EMP-06_HR_AND_COMPENSATION.md) · [EMP-09-A](EMP-09-A_SCENARIO_TRANSITION.md) · [EMP-09-B](EMP-09-B_EVENT_RECOVERY.md).

### EMP-EXT-F-Q09

**설정 변경 한계 · OWNER B안**

승인된 설정만 조정할 수 있다. 공통 산식·분포·투표 정족수·채무나 기발생 의무를 프리셋 또는 설정으로 변경하지 않는다.

선행·보존 원본 — [EMP-01](EMP-01_ATTRIBUTES.md) · [EMP-03](EMP-03_PRODUCTIVITY.md) · [EMP-04-E](EMP-04-E_AGGREGATION_AND_DISCLOSURE.md) · [EMP-06](EMP-06_HR_AND_COMPENSATION.md) · [EMP-08-B](EMP-08-B_VOTING_AND_DISSOLUTION.md) · [EMP-09](EMP-09_INTEGRATION_AND_BALANCE.md).

### EMP-EXT-F-Q10

**게임 종료 OFF · OWNER B안**

게임 오버 설정은 종료 동작에만 영향을 준다. 파산 등에서 이미 발생한 임금·채무, 실제 인력·업무 필요, 적용 노동 규칙 및 고용 종료 절차는 유지한다.

선행·보존 원본 — [EMP-03](EMP-03_PRODUCTIVITY.md) · [EMP-05](EMP-05_EMPLOYMENT.md) · [EMP-06](EMP-06_HR_AND_COMPENSATION.md) · [EMP-08](EMP-08_LABOR_RELATIONS.md) · [EMP-09-B](EMP-09-B_EVENT_RECOVERY.md).

Agent-ID: AGT-PLN-0013
Task-ID: PLN-060
