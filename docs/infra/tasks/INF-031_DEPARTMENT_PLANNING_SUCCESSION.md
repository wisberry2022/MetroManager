# INF-031 — 부서 관리 기획 2→3세대 전환

- 담당: Infrastructure / AGT-INF-0002 / 2026-12-06 Asia/Seoul.
- 상태: OWNER_TRANSFER_AUTHORIZED / INF_DELEGATED_ID_AND_EFFECT_CONFIRMED / OWNER_SUBMISSION_AND_MERGE_APPROVED / REGISTRY_RECORD_PENDING.
- 기준 main: `9ee42008a0c32e4e9d4cf8cd06413b59f8589eaf` / registry blob: `9406c8b9f8cc1ec38ffd4fefcd0f1add8a5ac1cc`.
- 브랜치: `codex/INF-031-department-planning-succession`.
- [등록부](../agents/registry.json) / [검증 결과](INF-031_RESULT.md).
- 적용: [INF-009](INF-009_LIGHTWEIGHT_SUCCESSION.md), [전환 규정 v1.2](../agents/REGISTRY_TRANSITION_RULES.md), [인계 양식 v1.3](../AGENT_HANDOFF_TEMPLATE.md).

<a id="owner-transfer"></a>
## 1. Owner 위임과 이번 전환 결정

Owner는 현재 INF 대화에서 **AGT-PLN-0017 후임의 공식 등록부 작업과 main 병합**을 지시하고, **작업 효력 시간과 Agent-ID는 INF가 확인하여 중복되지 않게 결정**하도록 명시 위임했다. 추가로 동일 결정을 재승인받는 단계는 두지 않는다.

최신 main·열린 PR·접근 가능한 배정·인계 기록을 대조한 결과 기획 최대 ID는 0018이며 지역 기획에 사용 중이다. 부서 관리 후임이 제안한 0019는 미예약 후보였고 별도 확정 근거·충돌은 발견되지 않았다. INF는 이번 위임에 따라 **AGT-PLN-0019 / 부서 관리 기획 3세대 / 선행자 AGT-PLN-0017**을 확정·예약했다. 접근 불가능한 비공개 배정 전체는 NOT_VERIFIED다.

준비 인계서에는 두 효력이 미확정이었다. 과거 값을 추정하지 않고, INF는 이번 위임의 결정 시점인 **2026-12-06T16:50:28+09:00**을 전임 종료와 후임 시작의 동일 효력으로 새로 지정했다. UTC 시계 2026-12-06 07:50:28을 Asia/Seoul +09:00으로 확인하여 지정했으며, 단순 조회·작성·병합 시각을 과거 Owner 결정으로 치환한 것이 아니다. 이번 사건에 한정한 Owner 위임의 실행이며 일반 전환 정책이나 미래 작업의 권한을 변경하지 않는다.

| 항목 | 전임 | 후임 |
| --- | --- | --- |
| Agent-ID | AGT-PLN-0017 | AGT-PLN-0019 |
| 역할 | Game Designer / Department Management planning | 같은 역할 |
| session_scope | PLANNING-DEPARTMENT-MANAGEMENT | PLANNING-DEPARTMENT-MANAGEMENT |
| generation / predecessor | 2 / AGT-PLN-0015 (보존) | 3 / AGT-PLN-0017 |
| 전환 후 상태 | RETIRED | ACTIVE |
| activated_at | 2026-12-06T14:51:00+09:00 (보존) | 2026-12-06T16:50:28+09:00 |
| retired_at | 2026-12-06T16:50:28+09:00 | null |
| record_version | 1 → 2 | 1 |
| session_kind | UNCONFIRMED (보존) | UNCONFIRMED |

0019는 지역 기획 0018의 후임이 아니다. 전임은 종료 이후 부서 관리의 신규 쓰기를 중단하며 과거 작성·승인 이력은 보존한다.

## 2. 승계 업무와 정본

[부서 관리 진입점](../../planning/department/README.md)의 DPT-00·DPT-01 승인 기준선을 보존하고 **DPT-02~10 상세 기획**을 승계한다. 누적 승인 정책 **102건**, 기대 검증 **100건 NOT_RUN**을 구분한다.

- [PLN-064 결과](../../planning/tasks/PLN-064_RESULT.md) / [PR #281](https://github.com/wisberry2022/MetroManager/pull/281) MERGED. 제출 head `ee388ed36b273d74439f1cdf70ab39fada756a14`, merge `14748dd64c4003090c367809897fc37acb7a7928`, 병합 2026-12-06T16:07:57+09:00. 기획 Markdown 17파일의 공식 게시다.
- DPT-01 v1.0: 승인 61건, 표준 부서 10종·공통 직무 24종. 기대 검증 60건 **NOT_RUN**, 후속 검토 20개 묶음 **OPEN**. [통합 검토](../../planning/department/DPT-01-G_INTEGRATION_REVIEW.md), [미결 장부](../../planning/department/OPEN_QUESTIONS.md), [의존성](../../planning/department/DEPENDENCIES.md)을 연결한다.
- 기존 DPT-OQ-001~003의 명세 범위 정리, 004 PARTIAL_OPEN, 005~020 OPEN과 별도 후속 검토 20개 묶음을 혼동하지 않는다.
- 첫 검토는 **DPT-OQ-005 부서장·팀장·하위 팀, DPT-OQ-006 부서별 정원·직원 배치**다. DPT/EMP 정본을 대조한 뒤 임명·공석·대행·실제 권한, 하위 팀·보고선, 정원·자리·배치, 겸임·이동·책임 충돌의 문항을 준비한다. 문항 수·세부 모듈·요건·정원 수치는 미확정이다.
- Owner 참여형 문항별 동작·선택지·장단점·예시·권고 이유와 실제 결정 제출을 유지한다. 기획안·UI 선택을 정책 승인으로 처리하지 않는다.
- 직원·인사, 지역·지역 정보, 회사 내부 상태값 및 HQ·Design·Development의 소관을 이전하지 않는다. 기존 MVP/C01·세이브·EMP 원본에 자동 적용하지 않는다.
- 완료된 PLN-064의 Commit·Push·PR·병합 권한은 종료됐으며 새 작업에 재사용하지 않는다. 이번 INF 등록 승인이 후임의 기획 게시·제품 구현·릴리스 승인으로 확대되지 않는다.

<a id="handoff-record"></a>
## 3. 인계 근거와 실제 확인

INF는 제한 인계 원본 **HOF-20261206-PLN-0017-PENDING / v1.0** 본문을 직접 읽었다. 원본의 HANDOFF_PREPARED / TRANSFER_NOT_AUTHORIZED와 미확정 ID·시각은 작성 당시 상태로 보존하고 이번 후속 위임·결정은 §1에 연결한다. 원본을 소급 덮어쓰지 않는다. 원본 사본·해시·상세 출처는 Owner 제한 보관한다.

후임의 원본 열람·DPT-00/01 기준선·DPT-02~10 범위 확인 회신을 직접 확인했다. 해당 회신은 신규 ID를 미확정 후보로, 최신 원격 main·필독 원본 확인을 후속 예정으로 남겼다. 이번 결정 이후의 실제 최종 인수 확인·업무 개시 완료로 해석하지 않는다.

| 항목 | 상태 |
| --- | --- |
| INF 제한 인계 원본 열람 | VERIFIED |
| 후임 인계서 열람·승계 범위 파악 | 회신 확인 |
| 후임 최신 main·필독 원본 직접 확인 완료 | NOT_VERIFIED |
| 이번 확정 ID·효력을 포함한 최종 인수 확인 | NOT_VERIFIED / 시각 NOT_RECORDED |
| 실제 후임 업무 개시 시각 | NOT_RECORDED |
| 지정 업무 효력 | §1의 2026-12-06T16:50:28+09:00 |
| ACHC / T1~T10 | NOT_ASSESSED / NOT_RUN (통상 인계 정책상 생략) |

후임은 최신 승인 원본을 확인하고 신규 ID·계보·효력·조회한 전체 SHA·첫 행동·미확인과 실제 확인/개시 시각을 짧게 연결한다. 등록 지연을 승인된 조사·준비의 일괄 차단으로 삼지 않고 INF/HQ 합격이나 동일 Owner 전환 재승인을 추가하지 않는다. 등록 완료가 실제 인수·수행 완료의 인증은 아니다.

## 4. 변경·보존·중복 대조

| 파일 | 변경 |
| --- | --- |
| docs/infra/agents/registry.json | 0017 RETIRED/version2 및 종료 근거 추가, 0019 ACTIVE/version1 추가 |
| docs/infra/tasks/INF-031_DEPARTMENT_PLANNING_SUCCESSION.md | Owner 위임·확정값·인계·기준선·권한 |
| docs/infra/tasks/INF-031_RESULT.md | 검증·진단·미실행·제출 추적 |

기존 다른 **30행**·순서·root 전체, 0017의 최초 활성화·계보·역할·scope·session_kind·승인·handoff 참조를 보존한다. 0017의 status·retired_at·role_retirement_observed_on·record_version·role_evidence_refs·notes만 변경하며 기존 근거·notes에 추가한다. 결과는 **32행 / ACTIVE9 / RETIRED23 / PENDING0**이다.

열린 PR0, INF-031 티켓·동명 원격 브랜치 부재와 접근 가능한 배정 기록을 확인했다. 제출 직전 최신 main·열린 등록 PR·예약 충돌을 다시 대조한다.

## 5. 제출·병합 승인 범위

Owner의 이번 직접 지시는 wisberry2022/MetroManager의 INF-031, 위 3파일, codex/INF-031-department-planning-succession에 필요한 Commit·일반 Push/API 게시·PR 생성·동일 범위 보완 및 필수 검사·정합성 충족 후 main squash 병합까지 포함한다. 이번 등록 완료 또는 Owner 철회까지 유효하다. ID·효력 선택 위임도 이번 전환에만 한정한다.

기준 main 단일 부모·정확한 경로·검토 tree·expected SHA·force=false를 확인하고 제출 head의 policy·department-policy 및 병합 가능 상태를 확인한다. main 직접 쓰기·검사 우회·타 부서 수정·과거 완료 승인 재사용은 하지 않는다.

REPORT_ONLY 및 identity_authenticated=false / approval_authenticated=false / enforcement_enabled=false를 유지한다. 실제 main의 두 행·효력·PR·merge SHA 확인 전까지 REGISTRY_RECORD_PENDING이다.

Agent-ID: AGT-INF-0002
Task-ID: INF-031
