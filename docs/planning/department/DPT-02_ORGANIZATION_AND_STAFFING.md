# DPT-02 — 부서 조직·정원 및 인력 배치 통합 명세

v1.0 · AGT-PLN-0019 · PLN-066 · 2026-12-07 KST

OWNER_POLICY_APPROVED / OWNER_PUBLICATION_AND_MERGE_AUTHORIZED / IMPLEMENTATION_NOT_AUTHORIZED

- 게시 기준 main `74e7379456bd68408094e5339fe443c7cef844fd`. OWNER가 A~F에서 3/8/8/10/10/12개 문항을 각각 B안으로 채택했다. G는 신규 결정이 아니다. 합계는 DPT-02 51건, DPT 누적 153건이다.
- 별도 활성화가 승인되는 POST-MVP 범위다. 기존 MVP/C01·기존 세이브 자동 적용, 제품 구현·릴리스는 이 게시로 승인되지 않는다.
- [DPT-00 기반](DPT-00_FOUNDATION.md)·[DPT-01 유형 및 직무](DPT-01_STANDARD_DEPARTMENTS.md)의 102개 정책을 보존한다. 연결된 EMP 기준선과 한정 예외는 [의존성](DEPENDENCIES.md) 및 [통합 검토](DPT-02-G_INTEGRATION_REVIEW.md)에서 추적한다.

| 세부 정본 | 승인 정책 | 기대 검증 |
| --- | --- | --- |
| [DPT-02-A · 부서장·팀장 임명, 공석과 대행](DPT-02-A_MANAGEMENT_APPOINTMENTS.md) | 3 | 8 |
| [DPT-02-B · 하위 팀 구성 및 생명주기](DPT-02-B_SUBTEAM_LIFECYCLE.md) | 8 | 10 |
| [DPT-02-C · 조직 계층 및 보고 체계](DPT-02-C_REPORTING_AND_AUTHORITY.md) | 8 | 9 |
| [DPT-02-D · 부서별 정원 및 직위 관리](DPT-02-D_STAFFING_CAPACITY.md) | 10 | 11 |
| [DPT-02-E · 직원 배치 및 겸임](DPT-02-E_ASSIGNMENT_AND_CONCURRENCY.md) | 10 | 10 |
| [DPT-02-F · 인력 이동 및 책임 충돌](DPT-02-F_TRANSFERS_AND_CONFLICTS.md) | 12 | 12 |
| [DPT-02-G · 통합 정합성](DPT-02-G_INTEGRATION_REVIEW.md) | 0 | 위 사례 통합 |
| 합계 | 51 | 60 |

## 통합 기준선

1. **조직과 직책.** 회사 → 부서 → 선택 하위 팀으로 구성한다. 부서·팀의 유효 소속과 관리직책·대행·실제 권한을 별도로 판단한다. 해당 생명주기 기준의 동일 효력 최종 인원이 0명이면 폐쇄한다. 겸임·외부 인력·채용 예약은 조직 존속 인원이 아니다.
2. **보고와 업무 권한.** 조직 보고선과 실제 업무 보고선을 분리한다. 직접 지시, 위임, 결재 및 대체 경로에는 독립성·자격·권한·실제 가용시간을 적용한다. 권한이나 성과는 직책 이름·조직 설치만으로 발생하지 않는다.
3. **정원과 자리.** 승인 정원·유효 직위·현원·유효 예약·가용·겸임을 구분한다. 자리와 현원을 중복 집계하지 않는다. 이미 유효한 채용 예약의 총점유량 비증가 전환은 D-Q06의 단일 범위 예외이며, 내부 발령에는 적용하지 않는다.
4. **배치와 인력 이동.** 주 소속은 하나다. 팀·겸임·업무 지원과 별개로 유효한 배정·권한·자격·시간을 본다. 연계 변경은 최종 유효 상태로 검증하며 독립 변동과 진행 업무의 ID·기한·기존 이력을 보존한다.

[결정 색인](DPT-02_DECISION_INDEX.md) · [기대 검증 60건 NOT_RUN](DPT-02_EXPECTED_VALIDATION.md) · [후속 20개 묶음 OPEN](OPEN_QUESTIONS.md#dpt-02-후속-검토-20개-묶음) · [작업 티켓](../tasks/PLN-066_DEPARTMENT_ORGANIZATION_AND_STAFFING.md) · [결과](../tasks/PLN-066_RESULT.md)

Agent-ID: AGT-PLN-0019
Task-ID: PLN-066
