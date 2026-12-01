# INF-020 — 직원·인사관리 기획 3세대 종료 및 4세대 후속 등록

- 담당: Infrastructure / AGT-INF-0002 / 2026-12-01 Asia/Seoul.
- 상태: OWNER_TRANSFER_CONFIRMED / LOCAL_PREPARATION_VERIFIED / OWNER_COMMIT_PUSH_PR_APPROVED / OWNER_MERGE_APPROVED_IF_CHECKS_PASS / REGISTRY_RECORD_PENDING.
- 제출 기준 main: `99eb6f43d18a42f6dd5007f3ad6be2352a5f8786` (최초 준비 기준 `54d28e09759bfff8d7bfd716d0131af995e1540c`).
- 기준 registry blob: `991a391960f506374b0daaf980016a1ca9b7b974`.
- 제출 브랜치: `codex/INF-020-employee-planning-succession-submit` / base: main.
- [등록부](../agents/registry.json) / [검증 결과](INF-020_RESULT.md).
- 적용: [INF-009](INF-009_LIGHTWEIGHT_SUCCESSION.md), [등록부 전환 규정 v1.2](../agents/REGISTRY_TRANSITION_RULES.md).

<a id="owner-transfer"></a>
## 1. Owner 전환 결정

Owner가 현재 INF 대화에서 AGT-PLN-0006의 업무 종료와 후임 등록을 지시했다. 최초 요청의 후임 번호 0007은 이미 회사 내부 상태값 담당에게 배정된 번호여서 중복을 보고했다. Owner는 직원·인사관리 후임을 **AGT-PLN-0008**로 지정하고 전임 종료·후임 시작 효력을 모두 **2026-12-01 20:16 KST**로 확정했다. 공개 승인 URL은 제공되지 않았으며 최소 전환 사실만 기록한다. 비공개 대화 원문·세션 식별자·개인 경로는 공개하지 않는다.

| 항목 | 전임 | 후임 |
| --- | --- | --- |
| Agent-ID | AGT-PLN-0006 | AGT-PLN-0008 |
| 역할 | Game Designer / Employee and HR planning (보존) | Game Designer / Employee and HR planning |
| generation | 3 (보존) | 4 |
| predecessor_agent_id | AGT-PLN-0005 (보존) | AGT-PLN-0006 |
| 상태 | ACTIVE → RETIRED | 신규 ACTIVE |
| activated_at | 2026-11-30T20:32:00+09:00 (보존) | 2026-12-01T20:16:00+09:00 |
| retired_at | 2026-12-01T20:16:00+09:00 | null |
| record_version | 1 → 2 | 1 |

승계 범위는 직원·인사관리 EMP-00~03의 승인 기준선 보존, EMP-04~09 상세 기획 총괄 및 모듈별 Owner 결정·정합성·게시 준비다. [PLN-040](../../planning/tasks/PLN-040_EMPLOYEE_PRODUCTIVITY.md) / [PR #231](https://github.com/wisberry2022/MetroManager/pull/231)에서 EMP-03이 병합됐으며 merge SHA는 `54d28e09759bfff8d7bfd716d0131af995e1540c`다. 정책 승인·기대 검증 사례의 문서화와 실제 제품 검증을 구분한다.

완료된 PLN-029·034·038·040의 Git 권한을 새 기획 업무에 재사용하지 않는다. 회사 내부 상태값 담당, 기존 MVP 기획 추적, HQ 일정·Stage·제품 인수, Design·Development·Convention 소관을 이전하지 않는다.

<a id="reserved-id"></a>
## 2. 미반영 0007 배정 보존과 중복 방지

기준 main에는 PLN-0001~0006만 있다. 그러나 **AGT-PLN-0007은 INF-019에서 Owner가 2026-11-30T21:43:00+09:00 효력으로 별도 회사 내부 상태값 후임에게 확정한 ID**다. 해당 후임의 직접 인수·업무 개시 회신도 확인했다. 그 등록은 과거 전임 식별·계보 보완이 남아 REGISTRY_RECORD_PENDING이며, main에 행이 없다는 이유로 번호를 재사용할 수 없다.

Owner는 이 충돌 설명을 받은 후 이번 후임 번호를 0008로 확정했다. 이는 확인된 두 배정의 순서를 보존하는 개별 결정이며, 0007 배정 취소·다른 주체 재할당 또는 이후 번호의 임의 건너뛰기를 허용하는 포괄 정책이 아니다. 이번에는 근거가 확정된 직원 기획 전환을 기록하고 0007의 미반영 사유와 INF-019 후속 의무를 함께 남긴다. 기존 0007 담당의 세대·전임 정보를 추정하여 행을 만들지 않는다.

제출 전 진전한 main의 [PLN-041 커밋](https://github.com/wisberry2022/MetroManager/commit/99eb6f43d18a42f6dd5007f3ad6be2352a5f8786)도 Agent-ID AGT-PLN-0007을 선언한다. 기획 문서 31경로의 변경을 최신 base로 그대로 보존하며 INF 변경 3파일과 겹치지 않음을 대조했다. 이 선언은 실제 신원 인증을 뜻하지 않는다.

기존 비교기는 base의 PLN 최댓값 다음 연속 번호로 PENDING 후보만 추가하는 모델이다. 따라서 0006의 RETIRED 전환은 `REGISTRY_TRANSITION_REVIEW_REQUIRED`, 0007 행이 없는 상태의 0008 추가는 번호 조건 `[8] != [7]`, 신규 ACTIVE는 PENDING 전제와 다르다. 실제 compare는 먼저 발견한 진단에서 중단하므로 뒤 조건을 검사 완료로 보고하지 않는다. 검사기를 완화하지 않으며 Owner의 개별 번호 결정·구조 검증과 REPORT_ONLY 진단을 분리한다. 필수 CI가 실제로 실패하면 해당 원인을 해결하기 전 제출·병합을 진행하지 않는다.

<a id="handoff-record"></a>
## 3. 인계와 실제 수행 시각

- 원본: 2026-12-01 작성된 AGT-PLN-0006 직원·인사관리 공식 인계서 v1.0 / OWNER_RESTRICTED. 제한 원본은 보존한다.
- 원본의 Handoff ID는 OWNER_ASSIGNMENT_PENDING이었다. 본 전환의 공개 추적 참조는 `INF-020#handoff-record`이며, 준비본을 확정본으로 덮어쓰거나 원본에 최종 HOF ID가 있었다고 주장하지 않는다.
- 준비본의 후임 ID·종료·시작·등록 담당 대기는 §1의 후속 Owner 결정으로 보완됐다. 준비 당시 ACTIVE·TRANSFER_EFFECTIVE_PENDING을 현재 결정으로 오인하지 않는다.
- Owner가 후임의 인계서 열람을 확인한 기록을 대조했다. 정확한 실제 인수 확인 시각·업무 개시 시각은 각각 **NOT_RECORDED**이며 직접 확인된 실제값으로만 후속 보완한다.
- 후임 session_kind는 **UNCONFIRMED**. 전임의 세션 종류나 채팅 표시명에서 추정하지 않는다.
- `role_observed_on=2026-12-01`은 역할 지정일이며 실제 개시 시각을 뜻하지 않는다. 논리적 scope `PLANNING-EMPLOYEE-HR`를 승계한다.
- 전임의 지정 종료 효력 이후 신규 업무 쓰기는 중단한다. 실제 업무 전환과 main 기록 시각을 분리하며 등록 지연을 후임의 승인된 읽기·기획 준비에 대한 일괄 차단으로 삼지 않는다.
- ACHC NOT_ASSESSED / T1~T10 NOT_RUN(통상 인계 정책상 생략). 별도 INF 수용시험·HQ 전환 승인·동일 인사 결정 재승인은 추가하지 않는다.

## 4. 변경 범위 및 보존

| 파일 | 변경 |
| --- | --- |
| docs/infra/agents/registry.json | 0006의 status·retired_at·role_retirement_observed_on·role_evidence_refs·record_version·notes 6필드 변경, 0008 1행 추가 |
| docs/infra/tasks/INF-020_EMPLOYEE_PLANNING_SUCCESSION.md | 전환 결정·승계 범위·미반영 번호 예약·인계·권한 |
| docs/infra/tasks/INF-020_RESULT.md | 검증·제출 및 미완료 추적 |

root 전체, 다른 19행, 기존 순서, 0006의 활성화·세대·선행자·종류·원래 승인·인계 참조를 보존한다. 기존 notes와 role_evidence_refs에는 후속 근거만 추가한다. 최종 수정안은 **총 21 ID / ACTIVE 8 / RETIRED 13 / PENDING 0**이다. 미등록 0007의 실제 배정·업무 상태가 이 행 개수에 포함됐다고 보고하지 않는다. 정책·schema·도구·CI·다른 부서 산출물·원본 인계서는 변경하지 않는다.

## 5. Git 권한과 완료 기준

최초 Owner 결정은 전환·ID·효력 및 INF의 등록 준비 근거였다. 위 3파일의 수정·검증 결과와 Commit·Push·PR 생성 및 필수 CI·전환 근거 검증 후 main 병합 요청을 제시한 뒤, **2026-12-01 Owner가 현재 INF 대화에서 main 병합까지 승인했다.** 승인 범위는 wisberry2022/MetroManager의 위 3파일, INF-020 작업 브랜치, Commit·일반 Push/API 게시·PR 생성 및 검증을 충족한 main squash 병합이며 이번 등록 완료 또는 철회까지다. 이전 등록이나 PLN-040의 종료된 승인을 재사용하지 않는다. main 직접 쓰기·force push·검사 우회·자동 병합·릴리스는 범위 밖이다.

승인 이후 최신 main·열린 PR·미반영 배정을 재대조하고 작업 브랜치에 제출한다. 실제 head의 `policy`·`department-policy`와 REPORT_ONLY 진단을 확인한다. `identity_authenticated=false`, `approval_authenticated=false`, `enforcement_enabled=false`를 유지한다. 필수 CI 통과는 신원 인증·Owner 승인·제품 인수가 아니다.

현재 REGISTRY_RECORD_PENDING이다. 실제 main의 두 행·효력과 PR·merge SHA를 확인한 뒤에만 REGISTRY_RECORDED로 보고한다. 공개 Git에는 최소 전환 근거만 게시한다.

Agent-ID: AGT-INF-0002
Task-ID: INF-020
