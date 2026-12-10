# DPT-05-G — 통합 정합성 검토

v1.0 · AGT-PLN-0025 · PLN-071 · 2026-12-10 KST

OWNER_POLICY_APPROVED / PLANNING_INTEGRATION_REVIEW_APPROVED / IMPLEMENTATION_NOT_AUTHORIZED

[통합 명세](DPT-05_CUSTOM_DEPARTMENTS_AND_TEAMS.md) · [결정 색인](DPT-05_DECISION_INDEX.md) · [통합 검토](DPT-05-G_INTEGRATION_REVIEW.md) · [기대 검증](DPT-05_EXPECTED_VALIDATION.md) · [공식 티켓](../tasks/PLN-071_DPT05_CUSTOM_DEPARTMENTS_AND_TEAMS.md)

기준 main `85baf490962fbf8458c3b5fa7d79a5f1a8e120ca`에서 DPT-00~04와 EMP, 회사 상태값, REG/RIF, Gate 2의 적용 경계를 대조했다. A~F 승인안 75건과 기존 정책 사이에 본 기획 범위의 직접 충돌은 확인되지 않았다. 실제 카탈로그·구현 계약·밸런스까지 검증한 결과는 아니다.

## 1. OWNER 통합 결정

| 권고 | 채택 내용 | 결과 |
| --- | --- | --- |
| DPT-05-G-R01 | A~F 75건 통합 확정 및 누적 379건 추적 | 승인 |
| DPT-05-G-R02 | G 통합 검토 채택, 신규 정책은 0건 | 승인 |
| DPT-05-G-R03 | [기대 검증 48건](DPT-05_EXPECTED_VALIDATION.md) 채택, 실제 제품 검증은 NOT_RUN | 승인 |
| DPT-05-G-R04 | 관련 미결 4개 PARTIAL_OPEN 유지 | 승인 |
| DPT-05-G-R05 | 표준 하위 팀 23종 후보의 미승인 상태 유지 | 승인 |
| DPT-05-G-R06 | 개별 업무·효과·조합 카탈로그는 별도 승인 | 승인 |
| DPT-05-G-R07 | DPT-06~10의 연계 기획 사항을 후속으로 이관 | 승인 |
| DPT-05-G-R08 | 기존 MVP·C01·제품 구현 범위 유지 | 승인 |

## 2. 통합 판정과 경계

| 경계 | 운영 판단 | 선행 원본 |
| --- | --- | --- |
| 승인된 항목과 내부값 | 플레이어는 승인 항목·설정 범위·자신의 비중과 이력을 본다. 기존 회사 상태값·직원 비공개 정보·내부 산식은 공개하지 않는다. 규모형을 호감과 동일시하지 않고 소유 시스템이 승인된 말단을 평가한다. | [DPT-00-E](DPT-00-E_INFORMATION_AND_EXTENSION.md) · [DPT-04-B](DPT-04-B_TARGET_MAPPING.md) · [회사 상태값](../company-state/PLN-004_POST_MVP_COMPANY_STATE_V0_7.md) |
| 필수 유형·기능·존속 | 필수 유형 설치, 실제 책임 할당, 조직 존속, 수행 가능성을 구분한다. 기술 지원은 관제나 정비의 독립 검토를 대신하지 않는다. | [DPT-01-F](DPT-01-F_RESPONSIBILITY_AND_GAPS.md) · [DPT-02-B](DPT-02-B_SUBTEAM_LIFECYCLE.md) |
| 변경과 책임 | 부서·팀의 연계 변경은 전체가 유효할 때 적용하고 독립 퇴사·자격 만료는 보존한다. 다른 부서로 이관해도 업무 ID와 이력은 이어진다. | [DPT-02-F](DPT-02-F_TRANSFERS_AND_CONFLICTS.md) · [EMP-02-C](../employee/EMP-02-C_JOBS_AND_QUALIFICATIONS.md) · [EMP-02-D](../employee/EMP-02-D_ORGANIZATIONAL_TRANSITIONS.md) · [EMP-09-B](../employee/EMP-09-B_EVENT_RECOVERY.md) |
| 설정과 실제 수행 | 목표 비중은 자원 배분 목표다. 수요·적격성·가용시간·긴급 및 필수 업무 우선이 유지된다. 실제 유효 업무시간과 승인 결과로 생산성을 평가한다. 7·30게임일 평가 창은 설정 변경 대기나 효과 만료 기간이 아니다. | [DPT-03](DPT-03_PRODUCTIVITY_AND_WORKLOAD.md) · [EMP-03-C](../employee/EMP-03-C_TASK_EXECUTION.md) |
| 효과와 반복 | 팀·부서의 공통 결과는 한 번 반영하고 실제 독립 결과는 승인 조건에 따라 인정한다. 기존 상한·감쇠·다음 유효 평가와 동일 원천의 재귀 금지를 적용한다. | [DPT-04-D](DPT-04-D_STACKING_AND_LIMITS.md) · [DPT-04-E](DPT-04-E_DURATION_AND_DECAY.md) · [DPT-04-F](DPT-04-F_INTERDEPARTMENT_EFFECTS.md) |
| 지역·시나리오 | 담당 지역 지정으로 관할·보도 배포·공개 권한이 확장되지 않는다. 별도 승인 없는 POST-MVP 자동 활성화나 기존 MVP/C01·세이브 변경은 없다. | [REG/RIF](../region/README.md) · [Gate 2](../PLN-001_GATE2_FINAL_APPROVAL.md) |

### 선택 수와 비중

| 유효 업무 수 | 복수 업무에서 단일 항목의 실질 최대 | 균등 초안 예시 |
| ---: | ---: | --- |
| 2 | 80% | 50·50% |
| 3 | 80% | 35·35·30% |
| 4 | 70% | 25·25·25·25% |
| 5 | 60% | 20·20·20·20·20% |

단일 항목의 실질 최대는 `min(80%, 100% − 10% × (선택 수 − 1))`다. 이 표는 승인 수치의 산술 대조이며 새 정책이 아니다. 단일 업무 사용자 지정 팀만 100% 예외다. 최소 10%를 유지하는 경우 수학적으로 11개 이상은 불가능하지만, 10개까지 개방을 승인한 것은 아니다.

## 3. 미승인 표준 하위 팀 후보

아래 23종은 DPT-01 표준 업무 분류에서 출발한 검토 목록이다. 카탈로그의 개별 채택·기본 업무 매핑·호환성·독립성 조건은 별도 승인 대상이다. 필수 표준 부서의 하위 팀도 설치 필수가 아니며 공통 조직관리 직무로 팀을 자동 생성하지 않는다.

| 표준 유형 | 후보 |
| --- | --- |
| DEP-01 경영기획부 | 경영기획팀, 사업성·수요분석팀 |
| DEP-02 사업관리부 | 입찰·행정관리팀, 계약관리팀 |
| DEP-03 건설관리부 | 공정관리팀, 시공품질관리팀 |
| DEP-04 철도운영부 | 열차운행팀, 운행관제팀, 운행계획팀, 역무관리팀 |
| DEP-05 시설관리부 | 차량정비팀, 시설정비팀 |
| DEP-06 인사관리부 | 채용관리팀, 인사관리팀, 교육관리팀, 노사관계관리팀 |
| DEP-07 회계총무부 | 재무관리팀, 회계관리팀, 총무관리팀 |
| DEP-08 안전관리부 | 안전관리팀 |
| DEP-09 전산부 | 정보시스템운영팀, 철도시스템기술팀 |
| DEP-10 홍보부 | 홍보·대외소통팀 |

## 4. 후속 처리

[미결 4개](OPEN_QUESTIONS.md#dpt-05-followups)의 PARTIAL_OPEN과 기존 타 모듈의 미결을 유지한다. 개별 업무·효과·허용 조합·중복 분류 및 표준 팀 카탈로그는 별도 승인이다. 조직 설치·비용·확장 및 생명주기는 DPT-06, 배정 경계·근무시간은 DPT-07, 업무 우선순위·자원 배분은 DPT-08, 보고·정보 공개는 DPT-09, 저장·복구·활성화·장기 검증은 DPT-10에 연결한다. 후속 과제를 미리 승인하거나 착수하지 않는다.

Agent-ID: AGT-PLN-0025
Task-ID: PLN-071
