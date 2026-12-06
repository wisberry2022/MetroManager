# 직원 및 인사관리 시스템 — 기획 진입점

- 관리 작업: PLN-029, PLN-034 / 작성자 AGT-PLN-0004 / 2026-11-29
- 상태: OWNER_POLICY_APPROVED / OWNER_PUBLICATION_AUTHORIZED / REGISTRY_RECORD_PENDING / MAIN_MERGE_PENDING
- EMP-00 게시 기준(이력): `29d0a2e9cdef6e12f5d80081f18c5dbb09d009e9`; PLN-029 PR #207 병합 확인.
- EMP-01 게시 기준: `4102152e4a3b4052acd8c3a7bd73cc1efdf0bba2`; 현재 병합 상태는 실제 PR을 확인한다.

Owner가 승인한 6개 운영 원칙에 따라 모듈별로 설계·승인·보존한다. 범용 POST-MVP 기획이며 기존 MVP/C01을 자동 변경하지 않는다.

| 문서 | 의미 |
|---|---|
| [OWNER_CONCEPT.md](OWNER_CONCEPT.md) | Owner 원안의 요약·추적용 기록. 상세 미결을 확정하지 않음 |
| [EMP-00_FOUNDATION.md](EMP-00_FOUNDATION.md) | EMP-00 v1.0 승인 정책 16개와 정적 검토·예상 검증의 정본 |
| [EMP-01_ATTRIBUTES.md](EMP-01_ATTRIBUTES.md) | EMP-01 v1.0 통합 명세, A~E 승인본, 39개 승인 및 89개 기대 검증 사례 |
| [EMP-01_DECISION_INDEX.md](EMP-01_DECISION_INDEX.md) | EMP-01 원래 질문과 전역 결정 ID 연결 |
| [DECISIONS.md](DECISIONS.md) | 결정 식별자 색인; 정본의 승인 행 참조 |
| [GLOSSARY.md](GLOSSARY.md) | 공통 용어 색인 |
| [DEPENDENCIES.md](DEPENDENCIES.md) | 모듈 순서와 연계 범위 |
| [OPEN_QUESTIONS.md](OPEN_QUESTIONS.md) | 상세 미결과 소관 |
| [작업 티켓](../tasks/PLN-029_EMPLOYEE_FOUNDATION.md) / [결과](../tasks/PLN-029_RESULT.md) | 게시 범위와 검증 상태 |
| [PLN-034 티켓](../tasks/PLN-034_EMPLOYEE_ATTRIBUTES.md) / [결과](../tasks/PLN-034_RESULT.md) | EMP-01 공식 게시 및 검증 이력 |

## 진행/인계 기준
EMP-00: 정책 16/16, 정적 검토 및 PR #207 main 병합 완료. EMP-01: A~E 정책 39/39, 통합 정적 검토 완료, 게시 승인 및 main 병합 별도. 누적 게임 정책 55개, 운영 원칙 6개 별도. EMP-02~09 상세 설계 미착수. 다음은 EMP-02 조직·부서·직급·직책·직무이며 착수 시 이 색인과 EMP-00/01 승인 원본, 최신 main, 결정/미결을 읽는다. EMP-01 main 체크포인트 확보와 세션 지속 여부 검토를 선행한다. 기존 번호와 승인 이력은 보존하고 모듈 경계에서 예방적 인계를 검토한다. 신규 세션에 기존 Agent-ID를 재사용하지 않는다. 공개 저장소에는 게임 명세 및 최소 승인 근거만 기록한다. 다른 기획 담당의 업무나 문서를 승계하지 않는다.

기획 근거 우선순위는 Owner 승인 원문 → 승인 명세 → 승인 티켓이다. 세부 정책 변경·Git 병합·제품 구현은 각각 별도 승인이다. 이 색인은 새 게임 정책을 만들지 않는다.

## EMP-02 게시 갱신 (PLN-038)

[EMP-02 조직 및 직무 체계](EMP-02_ORGANIZATION.md) v1.0: A~E 37개 정책 및 66개 기대 검증 사례. [결정 색인](EMP-02_DECISION_INDEX.md). 누적 92개 정책, 176개 기대 검증 사례(운영 원칙 6개 별도). Owner 정책·게시·PR 병합 승인 완료. EMP-01 PR #213 병합 확인. 상단의 이전 진행/게시 상태는 작성 당시 이력이며 최신 EMP-02 게시 상태는 [작업 티켓](../tasks/PLN-038_EMPLOYEE_ORGANIZATION.md)·[결과](../tasks/PLN-038_RESULT.md) 및 실제 PR을 확인한다. EMP-03은 EMP-01/02를 선행 기준으로 하며 다음 착수 대상이다. 기존 승인 이력과 MVP/C01 적용 경계를 유지한다.

## EMP-03 게시 갱신 (PLN-040)

[EMP-03 업무 수행 및 생산성](EMP-03_PRODUCTIVITY.md) v1.0: A~E 47개 정책, 131개 기대 사례. [결정 색인](EMP-03_DECISION_INDEX.md). 누적 139개 게임 정책, 307개 기대 사례(운영 원칙 6개 별도). Owner 정책 승인 및 공식 게시·조건부 PR squash 병합 승인 완료. EMP-00~02 PR #207/#213/#219 병합 확인. 실제 신규 PR·병합 여부는 [티켓](../tasks/PLN-040_EMPLOYEE_PRODUCTIVITY.md)·[결과](../tasks/PLN-040_RESULT.md)와 원격 이력을 확인한다. 위 과거 진행 상태는 작성 당시 이력이며 최신 상태는 본 갱신을 우선한다. EMP-04 개인 만족도 및 직원 관계는 차기 대상이며 EMP-03 게시 및 세션 지속가능성 점검 후 진행한다. 신규 제품 적용은 별도 승인.

## EMP-04 게시 갱신 (PLN-042)

[EMP-04 개인 만족도 및 직원 관계](EMP-04_SATISFACTION.md) v1.0: A~F 58개 정책, 199개 기대 검증 사례, [결정 색인](EMP-04_DECISION_INDEX.md). EMP-00~03의 승인 정책 139개와 기대 사례 307개, 운영 원칙 6개를 보존한다. 누적 승인 정책 197개, 기대 사례 506개(운영 원칙 별도). Owner는 EMP-04 정책 58개를 모두 B안으로 승인하고 공식 티켓/명세/색인 작성, Commit·Push, PR 생성 및 필수 CI와 정합성 확인 후 squash 병합을 승인했다.

| 세부 정본 | 범위 | 정책 | 기대 사례 |
|---|---|---:|---:|
| [EMP-04-A](EMP-04-A_SATISFACTION_FOUNDATION.md) | 만족도 기본 구조 및 생명주기 | 9 | 24 |
| [EMP-04-B](EMP-04-B_TREATMENT_SATISFACTION.md) | 처우 만족도 | 9 | 27 |
| [EMP-04-C](EMP-04-C_WELFARE_AND_JOB_SATISFACTION.md) | 복지 및 직무 만족도 | 10 | 35 |
| [EMP-04-D](EMP-04-D_TEAM_RELATIONSHIPS.md) | 팀원 만족도 및 직원 상성 | 11 | 43 |
| [EMP-04-E](EMP-04-E_AGGREGATION_AND_DISCLOSURE.md) | 최종 집계·퇴사·정보 공개 | 10 | 36 |
| [EMP-04-F](EMP-04-F_INTEGRATION_REVIEW.md) | 통합 정합성 | 9 | 34 |

담당 AGT-PLN-0008, Generation 4, 등록부 기록은 INF-020. 기존 기준선 EMP-00~03의 PR #207/#213/#219/#231 병합 확인. 이번 실제 제출/병합 상태는 [PLN-042 티켓](../tasks/PLN-042_EMPLOYEE_SATISFACTION.md), [결과](../tasks/PLN-042_RESULT.md)와 원격 이력에서 확인한다. 다음 기획 대상은 EMP-05 고용·채용·해고·퇴직. EMP-04 게시와 세션 지속가능성 점검 이후 진행하며 실제 제품 적용은 별도 승인. 이전 진행 상태는 작성 당시 이력이다.

## EMP-05 · PLN-043 (2026-12-03)

현행 EMP-05 v1.0은 [고용·채용·해고·퇴직](EMP-05_EMPLOYMENT.md) 및 [결정 색인](EMP-05_DECISION_INDEX.md)을 따른다. 위 모듈별 진행 설명은 각 게시 당시의 이력이다.

| 묶음 | 세부 정본 | 정책 | 사례 | 결정 범위 |
|---|---|---:|---:|---|
| EMP-05-A | [고용 관계와 최초 채용](EMP-05-A_EMPLOYMENT_RELATIONSHIPS.md) | 6 | 4 | EMP-DEC-0198~EMP-DEC-0203 |
| EMP-05-B | [모집 방식과 채용 한도](EMP-05-B_RECRUITMENT.md) | 7 | 4 | EMP-DEC-0204~EMP-DEC-0210 |
| EMP-05-C | [전형·선발과 입사 확정](EMP-05-C_SELECTION_AND_ENTRY.md) | 8 | 4 | EMP-DEC-0211~EMP-DEC-0218 |
| EMP-05-D | [계약 갱신·만료, 정년과 자진퇴사](EMP-05-D_RENEWAL_AND_RETIREMENT.md) | 8 | 4 | EMP-DEC-0219~EMP-DEC-0226 |
| EMP-05-E | [징계해고, 권고사직과 종료 정산](EMP-05-E_DISMISSAL_AND_SETTLEMENT.md) | 8 | 4 | EMP-DEC-0227~EMP-DEC-0234 |
| EMP-05-F | [통합 정합성과 후속 적용](EMP-05-F_INTEGRATION_REVIEW.md) | 6 | 4 | EMP-DEC-0235~EMP-DEC-0240 |
| 합계 | EMP-05 | 43 | 24 | EMP-DEC-0198~0240 |

담당 AGT-PLN-0009 · [PLN-043 티켓](../tasks/PLN-043_EMPLOYEE_EMPLOYMENT.md) · [결과](../tasks/PLN-043_RESULT.md). 공식 병합 기록은 해당 PR에서 확인한다. 다음 모듈은 EMP-06 인사·승진·임금이다.

## EMP-06 · PLN-044 인사·승진·임금

[통합 명세](EMP-06_HR_AND_COMPENSATION.md) · [정책·검증 색인](EMP-06_DECISION_INDEX.md) · [티켓](../tasks/PLN-044_EMPLOYEE_COMPENSATION.md) · [결과](../tasks/PLN-044_RESULT.md). 정책 23건, 기대 사례 35건. EMP-00~06 누적 정책 263건, 기대 사례 565건. 다음 모듈은 EMP-07 복지다.

| 세부 명세 | 정책 | 기대 사례 | OWNER 선택 순서 |
|---|---|---|---|
| [EMP-06-A · 초봉과 비교 기준급](EMP-06-A_STARTING_PAY.md) | 3 | 5 | B · A · B |
| [EMP-06-B · 직급과 승진](EMP-06-B_PROMOTION.md) | 4 | 5 | A · B · B · B |
| [EMP-06-C · 평가·경력·교육·자격](EMP-06-C_ASSESSMENT_AND_TRAINING.md) | 6 | 6 | B · A · A · B · A · B |
| [EMP-06-D · 인센티브·수당과 기본급 평가](EMP-06-D_COMPENSATION.md) | 5 | 6 | B · A · B · A · B |
| [EMP-06-E · 보상 위임·계약 이행과 인사상담](EMP-06-E_DELEGATION_AND_COUNSELING.md) | 5 | 6 | B · B · A · A · A |
| [EMP-06-F · 통합 정합성 검토](EMP-06-F_INTEGRATION_REVIEW.md) | 0 | 7 | 통합 검토 |

## EMP-07 · PLN-045 직원 복지

[통합 명세](EMP-07_EMPLOYEE_WELFARE.md) · [정책·검증 색인](EMP-07_DECISION_INDEX.md) · [작업 티켓](../tasks/PLN-045_EMPLOYEE_WELFARE.md) · [정적 검토 결과](../tasks/PLN-045_RESULT.md). 정책 17건, 기대 사례 39건. EMP-00~07 누적 정책 280건, 기대 사례 604건. 다음 기획 모듈은 EMP-08 노사관계다.

| 세부 명세 | 정책 | 기대 사례 | OWNER 선택 순서 |
| --- | --- | --- | --- |
| [EMP-07-A · 복지 기대 수준과 구내식당](EMP-07-A_CAFETERIA.md) | 3 | 6 | A · B · B |
| [EMP-07-B · 현장 시설·교대 편성과 제휴 매점](EMP-07-B_ONSITE_FACILITIES.md) | 3 | 6 | B · A · B |
| [EMP-07-C · 통근버스·관사·주거비](EMP-07-C_COMMUTE_AND_HOUSING.md) | 3 | 6 | B · A · B |
| [EMP-07-D · 가족 지원·휴양·안식월·해외 교류](EMP-07-D_FAMILY_REST_AND_EXCHANGE.md) | 5 | 7 | A · B · B · B · A |
| [EMP-07-E · 공동 부담·외주 배치·복지 예산](EMP-07-E_ELIGIBILITY_AND_BUDGET.md) | 3 | 6 | B · A · B |
| [EMP-07-F · 통합 정합성 검토](EMP-07-F_INTEGRATION_REVIEW.md) | 0 | 8 | 통합 검토 |

## EMP-08 · PLN-046 노사관계

[통합 명세](EMP-08_LABOR_RELATIONS.md) · [정책·검증 색인](EMP-08_DECISION_INDEX.md) · [작업 티켓](../tasks/PLN-046_EMPLOYEE_LABOR_RELATIONS.md) · [정적 검토 결과](../tasks/PLN-046_RESULT.md). 정책 19건, 기대 사례 46건. EMP-00~08 누적 승인 정책 299건, 기대 사례 650건. 미결 2건은 통합 명세와 미결 목록에 기록했다.

| 세부 명세 | 정책 | 기대 사례 | OWNER 선택 순서 |
| --- | --- | --- | --- |
| [EMP-08-A · 설치 초기값과 설치 요청](EMP-08-A_UNION_PETITION.md) | 3 | 7 | A · A · B |
| [EMP-08-B · 투표·해산과 유지비](EMP-08-B_VOTING_AND_DISSOLUTION.md) | 4 | 7 | B · B · A · A |
| [EMP-08-C · 정기 교섭과 약정 이행](EMP-08-C_COLLECTIVE_BARGAINING.md) | 4 | 8 | B · A · B · B |
| [EMP-08-D · 시위·파업 참여와 운행 영향](EMP-08-D_COLLECTIVE_ACTION.md) | 4 | 8 | B · B · A · B |
| [EMP-08-E · 분쟁 해결·중재와 장기 영향](EMP-08-E_RESOLUTION_AND_IMPACT.md) | 4 | 8 | B · B · A · B |
| [EMP-08-F · 통합 정합성 검토](EMP-08-F_INTEGRATION_REVIEW.md) | 0 | 8 | 통합 검토 |

## EMP-09 · PLN-047 통합과 장기 밸런스

[통합 명세](EMP-09_INTEGRATION_AND_BALANCE.md) · [정책·검증 색인](EMP-09_DECISION_INDEX.md) · [PLN 티켓](../tasks/PLN-047_EMPLOYEE_INTEGRATION_AND_BALANCE.md) · [검토 결과](../tasks/PLN-047_RESULT.md). 정책 16건, 기대 사례 49건. EMP-00~09 누적 승인 정책 315건, 기대 사례 699건. EMP-08의 미결 두 건은 C·D에서 결정했다. 시나리오별 적용 및 제품 검증은 별도다.

| 세부 명세 | 정책 | 기대 사례 | OWNER 선택 순서 |
| --- | --- | --- | --- |
| [EMP-09-A · 시나리오 적용과 세이브 전환](EMP-09-A_SCENARIO_TRANSITION.md) | 3 | 6 | B · A · A |
| [EMP-09-B · 동시 사건·복구와 보고 정정](EMP-09-B_EVENT_RECOVERY.md) | 3 | 8 | B · A · B |
| [EMP-09-C · NPC의 집단행동 제안·참여](EMP-09-C_NPC_COLLECTIVE_ACTION.md) | 3 | 7 | A · B · B |
| [EMP-09-D · 노사 사건의 만족도·회사 평가 연계](EMP-09-D_LABOR_IMPACT.md) | 3 | 8 | B · B · A |
| [EMP-09-E · 장기 밸런스 검증과 관리 알림](EMP-09-E_LONG_TERM_BALANCE.md) | 4 | 8 | B · B · A · B |
| [EMP-09-F · 통합 정합성 검토](EMP-09-F_INTEGRATION_REVIEW.md) | 0 | 12 | 통합 검토 |

## C01 · PLN-048 임금 지급·미지급 대조와 직원 이의 처리

[첫 시나리오 명세 v1.0](C01_EMP_PAY_AND_OBJECTIONS.md) · [결정·기대 검증 색인](C01_EMP_DECISION_INDEX.md) · [티켓](../tasks/PLN-048_C01_EMPLOYEE_PAY_REVIEW.md) · [검토 결과](../tasks/PLN-048_RESULT.md). OWNER가 A~C 7건을 승인했다. EMP-00~09 범용 정책과 별도로 집계한다.

## C01 · PLN-049 운행·관제 배치 대조 및 업무 인계

[명세 v1.0](C01_EMP_SHIFT_AND_HANDOVER.md) · [결정·검증 색인](C01_EMP_SHIFT_DECISION_INDEX.md) · [티켓](../tasks/PLN-049_C01_EMPLOYEE_SHIFT_HANDOVER.md) · [검토 결과](../tasks/PLN-049_RESULT.md). OWNER가 D~F 6건을 승인했다. 기대 사례 16건에는 통합 3건과 구내식당 후보 비교 1건이 포함된다.

## C01 · PLN-050 구내식당 조건부 도입·교대별 운영 및 최초 설치

[명세 v1.0](C01_EMP_CAFETERIA.md) · [결정·검증 색인](C01_EMP_CAFETERIA_DECISION_INDEX.md) · [티켓](../tasks/PLN-050_C01_EMPLOYEE_CAFETERIA.md) · [검토 결과](../tasks/PLN-050_RESULT.md). OWNER가 G~I 결정 6건을 승인했다. 기대 사례 19건에는 통합 3건이 포함된다. PLN-048·049의 구내식당 후보 비교 이후 C01에서 조건부 운영을 채택한 결정이다.

## C01 · PLN-051 관제 결원 보충과 채용 결과 조회

[명세 v1.0](C01_EMP_DISPATCHER_REPLACEMENT.md) · [결정·기대 검증 색인](C01_EMP_DISPATCHER_REPLACEMENT_DECISION_INDEX.md) · [티켓](../tasks/PLN-051_C01_DISPATCHER_REPLACEMENT.md) · [검토 결과](../tasks/PLN-051_RESULT.md). OWNER가 J~L 정책 6건을 승인했다. 기대 사례 20건에는 통합 4건이 포함된다. 관제 자리별 채용·배치 결과와 같은 결원에 대한 후속 대응을 연결한다.

## C01 · PLN-053 직원 점심 교대의 배치·임금·식사 기록 통합 검증

[명세 v1.0](C01_EMP_LUNCH_SHIFT_VERIFICATION.md) · [결정·기대 검증 색인](C01_EMP_LUNCH_SHIFT_DECISION_INDEX.md) · [티켓](../tasks/PLN-053_C01_EMPLOYEE_LUNCH_SHIFT_VERIFICATION.md) · [검토 결과](../tasks/PLN-053_RESULT.md). OWNER가 M~O 정책 6건을 승인했다. 점심 교대 검증 사례 18건(통합 4건 포함)과 회사 마감안 비교 이력 1건을 구분한다.

## C01 · PLN-054 회사 하루 마감과 첫 정기 임금 지급 대조

[명세 v1.0](C01_EMP_DAY_CLOSE_PAYROLL.md) · [결정·검증 색인](C01_EMP_DAY_CLOSE_DECISION_INDEX.md) · [티켓](../tasks/PLN-054_C01_DAY_CLOSE_PAYROLL.md) · [검토 결과](../tasks/PLN-054_RESULT.md). OWNER가 P~R 정책 6건을 승인했다. 채택 검증 17건(통합 4건 포함)과 누적 미지급 정산의 대안 비교 이력 1건을 구분한다.

## C01 · PLN-055 누적 미지급 임금의 일자별 정산 대조

[명세 v1.0](C01_EMP_PAYROLL_ARREARS.md) · [결정·검증 색인](C01_EMP_PAYROLL_ARREARS_DECISION_INDEX.md) · [티켓](../tasks/PLN-055_C01_PAYROLL_ARREARS.md) · [검토 결과](../tasks/PLN-055_RESULT.md). OWNER가 S~U 정책 6건을 승인했다. 기대 사례 19건(통합 4건 포함)으로 두 회차의 실제 지급 누계와 마지막 미지급 잔액, 원래 발생일별 증빙 복구를 대조한다.

## C01 · PLN-056 관제 직원 권고사직과 후임 배치·종료 정산 대조

[명세 v1.0](C01_EMP_DISPATCHER_SEPARATION.md) · [정책·기대 검증 색인](C01_EMP_DISPATCHER_SEPARATION_DECISION_INDEX.md) · [PLN 티켓](../tasks/PLN-056_C01_DISPATCHER_SEPARATION.md) · [검토 결과](../tasks/PLN-056_RESULT.md). OWNER 승인 6건(V=A, W=ABB, X=BA). 채택 범위 기대 사례 16건과 징계해고 대안 비교 이력 1건을 구분한다.

## C01 · PLN-058 지정 관제 직원의 징계해고·독립 검토 및 처분 결과 대조

[명세 v1.0](C01_EMP_DISPATCHER_DISMISSAL.md) · [결정·검증 색인](C01_EMP_DISPATCHER_DISMISSAL_DECISION_INDEX.md) · [티켓](../tasks/PLN-058_C01_DISPATCHER_DISMISSAL.md) · [검토 결과](../tasks/PLN-058_RESULT.md). 승인 정책 5건(Y=A, Z=AA, AA=AB), 기대 사례 13건. C01 A~AA 누적 정책 54건. C01 기획 종료 확인은 별도다.

## EMP-EXT · PLN-060 다중 시나리오·인피니트 직원관리

[승인 명세 v1.0](EMP-EXT.md) · [결정 색인](EMP-EXT_DECISION_INDEX.md) · [통합 의존성·기대 검증](EMP-EXT-G.md) · [미결 10건](OPEN_QUESTIONS.md#emp-ext-미결-10건) · [공식 티켓](../tasks/PLN-060_EMP_EXT_PUBLICATION.md) · [결과](../tasks/PLN-060_RESULT.md).

AGT-PLN-0013 · OWNER 승인 A~F B안 42건(3/6/7/8/8/10). G에는 신규 승인 결정이 없고 기대 검증 24건은 NOT_RUN이다. EMP-00~09 승인 315건 및 C01 A~AA 승인 54건, MVP 범위를 보존한다. 실제 프로필 채택·구현·제품 검증은 별도다.
