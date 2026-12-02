# INF-021 — 직원·인사관리 기획 4세대 종료 및 5세대 후속 등록

- 담당: Infrastructure / AGT-INF-0002 / 2026-12-02 Asia/Seoul.
- 상태: OWNER_TRANSFER_CONFIRMED / LOCAL_PREPARATION_VERIFIED / OWNER_COMMIT_PUSH_PR_APPROVED / OWNER_MERGE_APPROVED_IF_CHECKS_PASS / REGISTRY_RECORD_PENDING.
- 준비 기준 main: `8a9d58dedc707ba0b90033d871621a8494fec307`; registry blob: `9a124209ec540c3afa8ed300d4aa8ddc52a31a38`.
- 제출 브랜치: `codex/INF-021-employee-planning-succession` / base: main.
- [등록부](../agents/registry.json) / [결과](INF-021_RESULT.md) / [INF-009](INF-009_LIGHTWEIGHT_SUCCESSION.md) / [전환 규정 v1.2](../agents/REGISTRY_TRANSITION_RULES.md).

<a id="owner-transfer"></a>
## 1. Owner 전환 결정

Owner가 현재 INF 대화에서 AGT-PLN-0008의 업무 종료·인계 진행 및 후임 등록 준비를 지시했다. 이후 전임 종료와 후임 업무 개시 시각을 모두 **2026-12-02 20:37:58 KST**로 확정하고, 후임 ID **AGT-PLN-0009**를 직접 확정했다. 이 결정으로 후보 ID를 예약·확정하며, 추가 인사 재승인이나 인수시험을 요구하지 않는다. 공개 승인 URL은 제공되지 않았고 최소 전환 사실만 기록한다.

| 항목 | 전임 | 후임 |
| --- | --- | --- |
| Agent-ID | AGT-PLN-0008 | AGT-PLN-0009 |
| 역할·scope | 직원·인사관리 기획 / PLANNING-EMPLOYEE-HR 보존 | 같은 역할·scope |
| generation | 4 보존 | 5 |
| predecessor_agent_id | AGT-PLN-0006 보존 | AGT-PLN-0008 |
| 상태 | ACTIVE → RETIRED | 신규 ACTIVE |
| activated_at | 2026-12-01T20:16:00+09:00 보존 | 2026-12-02T20:37:58+09:00 |
| retired_at | 2026-12-02T20:37:58+09:00 | null |
| record_version | 1 → 2 | 1 |

승계 범위는 EMP-00~04 승인 기준선 보존과 EMP-05~09 직원·인사관리 기획이다. 다음 작업은 EMP-05 고용·채용·해고·퇴직이다. [PLN-042 결과](../../planning/tasks/PLN-042_RESULT.md) / [PR #235](https://github.com/wisberry2022/MetroManager/pull/235)의 EMP-04 게시 완료를 보존한다. PR #235 merge SHA는 `c3c1b36a11d327befdc63bbfd42662225a5d0c21`다. 누적 정책 197개·기대 사례 506개를 실제 실행 시험 수로 해석하지 않는다.

완료된 PLN-029·034·038·040·042의 Git 권한은 새 업무에 재사용하지 않는다. 회사 내부 상태값·기존 MVP 기획·HQ 일정·제품 인수·Design·DEV·Convention 권한을 함께 이전하지 않는다. 전임은 지정 종료 이후 해당 업무의 신규 쓰기를 중단하며 기존 저자·승인·판정은 보존한다.

## 2. 중복 방지와 미반영 배정

확인 main의 등록부는 21행이며 PLN 최대 번호는 0008, 0009 행은 없다. 열린 PR은 0건이며 INF-021 티켓·원격 브랜치도 없다. 이번 Owner의 0009 확정을 단일 배정 근거로 기록한다. 접근하지 못한 다른 비공개 배정 전체를 검증했다고 주장하지 않으며 이후 제출 직전 다시 대조한다.

AGT-PLN-0007은 별도 회사 내부 상태값 후임에게 이미 배정·사용 중이다. INF-019의 과거 계보 보완·등록 의무를 유지하며 이번 교체에 재사용하거나 추정 행을 추가하지 않는다. 기존 공개 번호 공백은 유지하되 이번 신규 번호 0009는 현재 등록부 최대 0008의 다음 번호다.

<a id="handoff-record"></a>
## 3. 인계 및 시각의 증거 수준

- 원본: 2026-12-02 작성된 AGT-PLN-0008 직원·인사관리 인계 준비본 v1.0 / OWNER_RESTRICTED. 원본은 보존한다.
- 준비본 Handoff ID는 OWNER_ASSIGNMENT_PENDING이었다. 공개 추적 참조는 `INF-021#handoff-record`이며 최종 HOF ID가 원본에 존재했다고 꾸미지 않는다.
- 준비본의 ID·종료·시작 미정은 §1의 후속 Owner 결정으로 보완됐다. 준비 요청 표시 시각 20:28이나 문서 조회 시각은 전환 시각이 아니다.
- Owner가 확정한 전임 종료·후임 업무 개시 및 등록 효력은 2026-12-02T20:37:58+09:00다. 후임 업무 개시값의 출처는 **OWNER_CONFIRMED**로 기록한다.
- 후임의 직접 인수 확인 시각은 **NOT_RECORDED**, 실제 수행에 관한 후임 직접 회신은 **NOT_VERIFIED**다. Owner가 제공한 업무 개시값을 미기록으로 취급하지 않으며, 직접 원본 확인·실행을 INF가 관찰했다고 주장하지도 않는다.
- 후임 session_kind는 **UNCONFIRMED**. role_observed_on은 역할 지정일이다. 실제 확인·기록·commit·merge 시각은 효력과 구분한다.
- 통상 인계 ACHC NOT_ASSESSED / T1~T10 NOT_RUN. INF 수용시험·HQ 전환 재승인을 추가하지 않는다. 직접 인수 확인의 후속 기록을 별도 인수 승인으로 만들거나 등록 지연을 승인된 읽기·기획 준비의 일괄 차단으로 삼지 않는다.

## 4. 변경 범위 및 보존

| 파일 | 변경 |
| --- | --- |
| docs/infra/agents/registry.json | 0008의 status·retired_at·role_retirement_observed_on·role_evidence_refs·record_version·notes 6필드, 0009 1행 추가 |
| docs/infra/tasks/INF-021_EMPLOYEE_PLANNING_SUCCESSION.md | 전환·계보·범위·시각·인계·권한 근거 |
| docs/infra/tasks/INF-021_RESULT.md | 검증 및 제출·병합 추적 |

root 전체, 다른 20행, 기존 순서, 전임 활성화·계보·종류·원래 승인·인계 참조를 보존한다. 전임 notes와 evidence는 원문 뒤에 근거만 추가한다. 수정안은 **22 ID / ACTIVE 8 / RETIRED 14 / PENDING 0**이다. 이는 아직 main 반영 전 수정안이며 미등록 0007을 포함한 실제 모든 세션 수를 의미하지 않는다. 정책·schema·CI·도구·다른 부서 파일·제한 원본은 수정하지 않는다.

## 5. 제출 권한 및 완료 기준

2026-12-02 Owner가 현재 INF 대화에서 **INF-021의 위 3파일에 대한 Commit·Push·PR 생성과, 필수 검사·전환 정합성 확인 후 이상이 없을 경우 main 병합을 명시 승인했다.** 대상은 wisberry2022/MetroManager, 위 3파일, codex/INF-021-employee-planning-succession 브랜치이며 유효 범위는 이번 등록 완료 또는 철회까지다. 일반 Push/API 게시와 PR을 통한 squash 병합에 한정하고 main 직접 쓰기·force push·검사 우회·릴리스는 포함하지 않는다. 완료된 INF-020의 승인은 재사용하지 않는다.

승인 후 최신 main·registry·열린 PR·미반영 배정을 재대조해 승인된 3파일만 작업 브랜치에 제출한다. 필수 policy·department-policy와 REPORT_ONLY 진단을 분리하고 실제 head 결과를 확인한다. identity_authenticated=false / approval_authenticated=false / enforcement_enabled=false를 유지한다. main 직접 쓰기·force push·검사 우회·자동 병합은 하지 않는다.

현재 REGISTRY_RECORD_PENDING이다. 실제 main의 두 행·효력과 PR·merge SHA를 확인한 후에만 REGISTRY_RECORDED로 보고한다. 공개 Git에는 비공개 대화 원문·세션 식별자·개인 경로를 게시하지 않는다.

Agent-ID: AGT-INF-0002
Task-ID: INF-021
