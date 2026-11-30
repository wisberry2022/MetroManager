# INF-017 — 직원·인사관리 기획 계보 보완 및 후임 등록

- 담당: Infrastructure / AGT-INF-0002 / 2026-11-30 Asia/Seoul.
- 상태: OWNER_TRANSFER_CONFIRMED / OWNER_COMMIT_PUSH_PR_APPROVED / OWNER_MERGE_APPROVED_IF_CHECKS_PASS / REGISTRY_RECORD_PENDING.
- 기준 main: `e46875359eb3bae798810ba2962d75f498f0ace4`.
- 기준 registry blob: `58c5d9d72638c08cd97d32363ed2a3b5ea665753`.
- 브랜치: `codex/INF-017-planning-employee-succession` / base: main.
- [등록부](../agents/registry.json) / [검증 결과](INF-017_RESULT.md).
- 적용: [INF-009](INF-009_LIGHTWEIGHT_SUCCESSION.md), [전환 규정 v1.2](../agents/REGISTRY_TRANSITION_RULES.md), [INF-016](INF-016_PLANNING_TOPIC_START.md).

<a id="owner-transfer"></a>
## 1. Owner 결정과 실제 계보

Owner가 직원·인사관리 기획 V3→V4의 인계 완료와 등록부·관련 기록 반영을 INF에 지시했다. 인계 준비본, 이후 Owner 임명·ID 확정·종료 지시, 이번 INF 대화의 시각 보완 결정을 대조했다. 공개 승인 URL은 제공되지 않았으며 아래는 필요한 최소 결정 요약이다. 제한 인계서·대화 원문·세션 URL·개인 경로는 게시하지 않는다.

채팅 표시 버전 V3→V4는 직원 기획의 `AGT-PLN-0005 → AGT-PLN-0006`, generation 2→3이다. 기존 MVP 기획 `AGT-PLN-0003`의 3→4세대 전환이 아니다. 앞선 독립 직원 기획 `AGT-PLN-0004`부터 미등록이므로 선행자·배정 순서를 복구해 아래 3행을 함께 추가한다.

| Agent-ID | generation / predecessor | 기록할 상태 | activated_at | retired_at |
| --- | --- | --- | --- | --- |
| AGT-PLN-0004 | 1 / null | RETIRED | 2026-11-29T16:32:00+09:00 | 2026-11-29T20:52:00+09:00 |
| AGT-PLN-0005 | 2 / AGT-PLN-0004 | RETIRED | 2026-11-29T20:52:00+09:00 | 2026-11-30T20:32:00+09:00 |
| AGT-PLN-0006 | 3 / AGT-PLN-0005 | ACTIVE | 2026-11-30T20:32:00+09:00 | null |

- 0004의 최초 시작 2026-11-29 16:32는 이번 Owner 확인값이다. 기존 종료 보고에 있던 20:54:05는 보존된 당시 보고이며, Owner가 이번에 **후임 0005 시작과 같은 20:52를 종료 효력으로 지정**했다. 과거 보고·작성 이력이나 실제 수행 시각을 다시 쓰지 않는다.
- 0005 시작 2026-11-29 20:52는 인계서에 보존된 이전 Owner 지정 효력이다. 0005 종료 2026-11-30 20:32는 이번 Owner 확인값이다.
- 0006은 후임 대화에서 Owner가 최종 확정한 ID다. 먼저 제시됐던 0005 재사용안은 이미 배정된 전임 ID와 충돌하여 폐기됐고, 0006 확정이 이를 대체한다. Owner의 후임 임명 효력은 2026-11-30 20:32다.
- 세 행 모두 이번에 처음 등록하므로 `record_version=1`. 과거 업무상 ACTIVE였던 0004·0005를 현재 ACTIVE나 가상의 PENDING 후보로 등록하지 않는다.

<a id="handoff-record"></a>
## 2. 인계 근거·승계 범위·미확인

Owner 제한 자료인 직원 기획 인계 준비본 v1.0(0004 작성 2026-11-29, 0005 작성 2026-11-30)을 확인했다. 원본의 후임 ID·전환 효력 PENDING은 작성 당시 상태이며 이후 Owner 결정과 구분한다. 원본 Handoff ID는 미확정이므로 임의의 승인된 HOF 번호를 만들지 않는다. 공개 추적 참조는 이 티켓의 `#handoff-record`다.

후임의 범위는 직원·인사관리 기획 총괄, EMP-00~02 승인 기준선 보존과 EMP-03~09 기획이다. 다음 공개 기록을 재사용한다.

| 담당 이력 | 공개 근거 | 실제 merge SHA |
| --- | --- | --- |
| 0004 / EMP-00 | [PLN-029 / PR #207](https://github.com/wisberry2022/MetroManager/pull/207) | c4a4f1a9b66a530b5be4e1debe3ee8c39d14954c |
| 0004 / EMP-01 | [PLN-034 / PR #213](https://github.com/wisberry2022/MetroManager/pull/213) | efc3b177c0184bb203abeb440494bafe69d4df64 |
| 0005 / EMP-02 | [PLN-038 / PR #219](https://github.com/wisberry2022/MetroManager/pull/219)・[結果](../../planning/tasks/PLN-038_RESULT.md) | 23cc8136a34bcd1a985eaf91e28f5f99db9bfc7b |

Owner의 인계 완료 확인과 후임의 원본 열람·임명/ID 수락 회신은 확인했다. **실제 인수 확인 시각과 실제 기획 업무 개시 시각은 NOT_RECORDED**다. 메시지 조회·응답 완료·임명 효력·commit·merge 시각으로 대체하지 않는다. 실제 인수 확인·업무 개시 시각 보완은 이미 승인된 등록을 막는 추가 수용 게이트가 아니다.

논리적 `session_scope=PLANNING-EMPLOYEE-HR`로 직원 기획 계보를 묶는다. `session_kind=UNCONFIRMED`를 사용하고 기술적 세션 신원 인증을 주장하지 않는다. 기존 MVP/회사 상태값 기획, HQ 인수·일정, Design, Development·Convention 역할은 자동 승계하지 않는다. 종료된 PLN 티켓의 Git 권한을 재사용하거나 새 기획·제품 구현·릴리스 권한을 부여하지 않는다.

## 3. 변경 및 보존 범위

| 파일 | 변경 |
| --- | --- |
| docs/infra/agents/registry.json | 미등록 0004·0005의 확정 이력 및 0006 ACTIVE 3행 추가 |
| docs/infra/tasks/INF-017_EMPLOYEE_PLANNING_SUCCESSION.md | 전환·계보·시각 정정 근거·범위·Git 승인 |
| docs/infra/tasks/INF-017_RESULT.md | 실제 검증·미실행·제출/병합 추적 |

기준 main의 기존 16행·순서·내용과 root 전체를 그대로 보존한다. 새 행은 0004→0005→0006 배정 순서대로 추가한다. 최종 **19 ID / ACTIVE 8 / RETIRED 11 / PENDING 0**이다. root의 역사적 pending 문자열, bootstrap null, 과거 저자·승인 기록, 다른 부서 파일·정책·검사기·CI는 변경하지 않는다.

최신 main 및 열린 PR 0개, INF-017 파일·브랜치 부재와 미반영 0004~0006 배정을 대조했다. 조회 가능한 범위에서 충돌을 찾지 못했으며 모든 비공개 배정 목록을 기술적으로 인증한 것은 아니다. 원격 제출·병합 직전에 base·head·중복을 다시 확인한다.

## 4. Git 승인·완료 조건

2026-11-30 Owner가 현재 INF 대화에서 인계 기준 등록부·관련 기록 반영, 해당 범위의 Commit·Push·PR 생성 및 검증 이상이 없을 경우 main 병합을 명시 승인했다. 이후 누락 계보의 시작·종료 효력도 직접 지정했다. 이 승인에 따라 위 3파일을 해당 INF-017 브랜치에서 한 PR로 제출한다. 적용 기간은 이번 반영 완료 또는 Owner 철회까지다. 이전 INF 티켓의 승인을 재사용하지 않는다.

필수 `policy`·`department-policy`와 실제 전환 의미·구조·범위 보존을 확인한 뒤 main에 squash 병합한다. main 직접 쓰기·force push·검사 우회·자동 병합·릴리스는 수행하지 않는다. REPORT_ONLY 비교기의 `REGISTRY_NEW_PENDING_ONLY` 등 수동 후속 등록 진단은 실제 로그로 분리해 설명하며 검사기를 수정하여 숨기지 않는다. `identity_authenticated=false`, `approval_authenticated=false`, `enforcement_enabled=false`를 유지한다.

실제 main의 3행·효력·PR·merge SHA 확인 전에는 REGISTRY_RECORD_PENDING, 확인 후 REGISTRY_RECORDED다. 이 제출 전 문서의 상태를 현재 원격 상태로 오인하지 않도록 PR에 실제 CI·병합 증거를 연결한다. 통상 인계에 별도 T1~T10·HQ 전환 승인·동일 결정 재승인을 추가하지 않는다.

Agent-ID: AGT-INF-0002
Task-ID: INF-017
