# DPT-06-G — 통합 검토 및 정합성

v1.0 · AGT-PLN-0027 · PLN-073 · 2026-12-12 KST · OWNER_APPROVED · 신규 정책 0건

[통합 승인 명세](DPT-06_INSTALLATION_LIMITS_COSTS_AND_LIFECYCLE.md) · [결정 색인](DPT-06_DECISION_INDEX.md) · [통합 검토](DPT-06-G_INTEGRATION_REVIEW.md) · [기대 검증](DPT-06_EXPECTED_VALIDATION.md) · [공식 티켓](../tasks/PLN-073_DPT06_INSTALLATION_LIMITS_COSTS_AND_LIFECYCLE.md)

| 승인 ID | 통합 항목 | 대조 범위 | 통합 명세 |
| --- | --- | --- | --- |
| DPT-06-G-R01 | 설치 한도 공식 단일화 | A·B·D·E·F | B 정본 공식의 구간별 누적·버림과 회사/부서 팀 공식을 공통 적용한다. 수치 변경은 별도 밸런스 결정이다. |
| DPT-06-G-R02 | 초과량 독립 검증 | A-Q04~05·B-Q08~11·E-Q13 | 회사 부서, 회사 팀과 개별 부서 팀마다 초과량 증가 여부를 각각 판단한다. 독립 확정 변동은 취소하지 않는다. |
| DPT-06-G-R03 | 실제 설치와 업무 수행 구분 | DPT-00~05·D·F | 실제 존속·관리자 및 권한·업무 수행 적격성·효과·필수 유형/공백은 독립적이다. 폐쇄 조직은 새 업무 수행 주체가 아니다. |
| DPT-06-G-R04 | 동일 효력의 의존 변경 | B-Q07·D-Q01~13·E-Q13~15·F-Q04~07 | 독립 확정 변동과 의존 묶음을 구분하여 유효 최종 상태에서 검증한다. 실패한 예정 입사는 최종 인원에 미포함, 그 결과 0명이면 폐쇄한다. 복수 묶음의 경합 순서는 미결이다. |
| DPT-06-G-R05 | 비용 중복과 회피 방지 | C·E-Q14·F-Q12~15 | 원인·귀속·효력과 발생 항목을 구분한다. 폐쇄해도 이미 발생한 비용과 계약상 의무가 남고 재설치에는 신규 비용을 적용한다. 동일 원인 비용 중복 금지, 실제 계수·정산 단위 미확정. |
| DPT-06-G-R06 | 조직 ID와 생애주기 | DPT-05·D·E·F | 명칭·내부 구성·유효한 동일 계층 유형/상위 전환·존속형 통합/분리는 동일 ID다. 실제 신설·계층 전환의 신규 조직·폐쇄 뒤 재설치는 신규 ID다. 잔여 정리는 존속이 아니다. |
| DPT-06-G-R07 | 필수 부서 및 업무 책임 | DPT-01·03·05·E·F | 필수 유형 미설치, 적격 대체 수행, 실제 공백을 구분한다. 업무 ID·기한·유효 상태·기록·발생 비용을 보존하고 적격 승계 또는 기존 공백을 적용한다. |
| DPT-06-G-R08 | 효과·권한 초기화 방지 | DPT-02·04·05·E·F | 동일 조직 개편으로 이력·DP를 초기화하지 않는다. 새 권한·효과는 기존 적격 조건과 상한·감쇠·중복·순환 방지에 따르며 과거 조직의 것을 자동 승계하지 않는다. |
| DPT-06-G-R09 | 열람 정보 통합 | B-Q12·C-Q14·D-Q16·E-Q16·F-Q16 | 예상과 확정, 설치와 업무 수행, 폐쇄와 잔무, 공개 경영정보와 비공개 직원 정보를 구분한다. UI 설계와 구현은 각각 별도 소관이다. |
| DPT-06-G-R10 | 완료 범위와 후속 작업 | DPT-06 전체 | 정책·통합 검토·문서 게시 승인만 기록한다. 제품 테스트·밸런스·데이터·세이브·구현·시나리오 적용·DPT-07~10을 이 승인으로 확정하거나 착수하지 않는다. |

## 선행 원본 대조

기준 main `170f1e1442c7a2bf60cfc1f92d667bf3b6de9f63`. [설치·존속](DPT-00-B_LIFECYCLE.md), [필수 기능](DPT-01-F_RESPONSIBILITY_AND_GAPS.md), [팀·정원·이동](DPT-02_ORGANIZATION_AND_STAFFING.md), [업무 수행](DPT-03_PRODUCTIVITY_AND_WORKLOAD.md), [효과](DPT-04_DEPARTMENT_EFFECTS.md), [사용자 지정과 전환](DPT-05_CUSTOM_DEPARTMENTS_AND_TEAMS.md), [최초 고용](../employee/EMP-05-A_EMPLOYMENT_RELATIONSHIPS.md)·[입사 보류](../employee/EMP-05-C_SELECTION_AND_ENTRY.md), [MVP Gate 2](../PLN-001_GATE2_FINAL_APPROVAL.md)와 대조했다.

- DPT-05의 동일 조직 연속성과 DPT-06의 실제 종료·신설을 구분했다. 팀의 동일 계층 상위 이동은 연속성이 검증되면 ID 보존, 부서↔팀 계층 전환은 기존 조직 종료와 신규 계층 설치다.
- DPT-06-D가 예정 모집을 허용해도 기존 EMP의 실제 주 소속·자리·유효 계약·지출·입사 보류 또는 DPT-02의 기존 한정 정원 예외를 완화하지 않는다.
- 실제 제품 실행 사례 [72건](DPT-06_EXPECTED_VALIDATION.md)은 모두 NOT_RUN. [미결 18개 묶음](OPEN_QUESTIONS.md#dpt-06-followups)은 기존 추적 항목과 연결하며 정책 원칙 해소와 제품 검증을 구분한다.

Agent-ID: AGT-PLN-0027
Task-ID: PLN-073
