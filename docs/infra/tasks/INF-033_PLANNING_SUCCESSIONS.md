# INF-033 — 부서 관리·지역 기획 후임 전환

- 담당: Infrastructure / AGT-INF-0002 / 2026-12-08 Asia/Seoul.
- 상태: OWNER_TRANSFER_AUTHORIZED / INF_DELEGATED_ID_AND_EFFECT_CONFIRMED / OWNER_SUBMISSION_AND_MAIN_MERGE_APPROVED / REGISTRY_RECORD_PENDING.
- 기준 main: `37a3c82bcb36d56fe3137c8b0be286dd667a133b` / registry blob: `d3dd6c71eb4dcaf2447363fdc6d20d3579300ea8`.
- 브랜치: `codex/INF-033-planning-successions`.
- [등록부](../agents/registry.json) / [결과](INF-033_RESULT.md) / [INF-009](INF-009_LIGHTWEIGHT_SUCCESSION.md) / [전환 규정 v1.2](../agents/REGISTRY_TRANSITION_RULES.md).

## 1. Owner 결정과 INF 지정

Owner는 2026-12-08 이 INF 대화에서 AGT-PLN-0020·0021의 인계, 후임 Agent-ID 채번과 효력 자동 지정, 등록부 작업 및 원격 main 병합을 직접 지시했다. 이번 두 전환의 작성·Commit·Push/API 브랜치 게시·PR·필수 검사 후 squash 병합까지의 실행 근거다. 과거 INF-032의 완료된 권한을 재사용하지 않는다.

최신 main의 기획 ID는 0021까지이고 열린 PR은 0개다. 두 전임·후임의 접근 가능한 인계·착수 기록과 INF 등록 티켓·동명 브랜치를 대조해 별도 예약 충돌을 발견하지 못했다. 요청 순서대로 **0020→0022**, **0021→0023**을 확정·예약한다. 접근 불가능한 비공개 배정 전체는 NOT_VERIFIED로 남긴다.

INF는 이번 명시적 위임에 따라 두 전임 종료·후임 시작 효력을 모두 **2026-12-08T19:47:29+09:00**으로 새로 지정했다. UTC 2026-12-08 10:47:29에 대응하는 KST 시각이다. 인계서 작성·과거 실제 수행·PR 병합 시각을 추정한 값이 아니며 이후 병합 시각으로 바꾸지 않는다. 두 계보를 하나의 INF 갱신으로 제출하고 결정·근거·후속 확인을 분리한다.

<a id="owner-transfer-dpt"></a>
## 2. 부서 관리 — AGT-PLN-0020 → AGT-PLN-0022

| 항목 | 전임 | 후임 |
| --- | --- | --- |
| 역할 / scope | Game Designer / Department Management planning / PLANNING-DEPARTMENT-MANAGEMENT | 동일 |
| generation / predecessor | 4 / AGT-PLN-0019 (보존) | 5 / AGT-PLN-0020 |
| 상태 / record_version | ACTIVE→RETIRED / 1→2 | ACTIVE / 1 |
| activated_at | 2026-12-07T19:19:25+09:00 (보존) | 2026-12-08T19:47:29+09:00 |
| retired_at | 2026-12-08T19:47:29+09:00 | null |
| session_kind | UNCONFIRMED (보존) | UNCONFIRMED |

[DPT 진입점](../../planning/department/README.md)과 [PLN-068 결과](../../planning/tasks/PLN-068_RESULT.md), [PR #290](https://github.com/wisberry2022/MetroManager/pull/290) MERGED를 직접 확인했다. head `4b5f1d46e7d38e998b2498bccfb199b4e5913af8`, merge `37a3c82bcb36d56fe3137c8b0be286dd667a133b`, 병합 2026-12-08T08:02:09+09:00이다.

DPT-00~03 승인 정책 222건, DPT-03 신규 69건 및 [제품 기대 검증 14건 NOT_RUN](../../planning/department/DPT-03_EXPECTED_VALIDATION.md)을 보존한다. 후임 범위는 DPT-04~10이며 첫 대상은 DPT-04 부서 효과와 회사 상태 연계다. [미결 장부](../../planning/department/OPEN_QUESTIONS.md)의 DPT-OQ-007/008 PARTIAL_OPEN·009 DESIGN_RESOLVED 및 후속 상세·제품 검증의 미결을 구분한다. 높은 부서 생산성 자체를 회사 상태 효과로 자동 대입하지 않으며 승인 정본·다른 소관을 변경하지 않는다.

<a id="handoff-dpt"></a>
### 인계 근거

제한 원본 **HOF-20261208-PLN-0020-PENDING / v1.0**을 직접 읽었다. 원본의 TRANSFER_NOT_AUTHORIZED·후임/효력 미정은 작성 당시 기록이며 이번 Owner 위임과 INF 지정으로 연결한다. 후임의 인계서 열람·기준선 이해 회신 및 별도 Owner 기획 착수 지시와 DPT-04 착수 회신을 확인했다. 확정된 새 ID·효력을 포함한 최종 회신과 후임의 최신 main 직접 대조 완료는 **NOT_VERIFIED**다. 실제 인수 확인·업무 개시 시각은 각각 **NOT_RECORDED**이며 메시지 시각으로 추정하지 않는다.

<a id="owner-transfer-region"></a>
## 3. 지역·지역 정보 — AGT-PLN-0021 → AGT-PLN-0023

| 항목 | 전임 | 후임 |
| --- | --- | --- |
| 역할 / scope | Game Designer / Region and Regional Information planning / PLANNING-REGION-RIF | 동일 |
| generation / predecessor | 7 / AGT-PLN-0018 (보존) | 8 / AGT-PLN-0021 |
| 상태 / record_version | ACTIVE→RETIRED / 1→2 | ACTIVE / 1 |
| activated_at | 2026-12-07T19:19:25+09:00 (보존) | 2026-12-08T19:47:29+09:00 |
| retired_at | 2026-12-08T19:47:29+09:00 | null |
| session_kind | UNCONFIRMED (보존) | UNCONFIRMED |

[지역 진입점](../../planning/region/README.md)과 [PLN-067 결과](../../planning/tasks/PLN-067_RESULT.md), [PR #289](https://github.com/wisberry2022/MetroManager/pull/289) MERGED를 직접 확인했다. head `84e6802f23522bac186e09716588240fc28cc3c4`, merge `30b6e2d77f6149a5e3b4039c2ef79fed66d64401`, 병합 2026-12-07T21:17:22+09:00이다.

REG-00·RIF-00~05 승인 정책 379건·기대 사례 246건을 보존하며 이를 실행 통과로 보고하지 않는다. [RIF-05 통합 검토](../../planning/region/RIF-05-D_INTEGRATION_REVIEW.md)의 신규 승인 20건·기대 검증24건 NOT_RUN·미결12개 OPEN을 구분한다. 후임은 RIF-06 지역 상태·정보의 갱신 범위와 주기를 착수 대상으로 보고했다. 실제 상태·기록/집계·공개/회사 확보와 과거 원본을 분리하며 [미결·후속 의존성](../../planning/region/OPEN_QUESTIONS.md)의 상세 정책·제품 검증을 자동 확정하지 않는다.

<a id="handoff-region"></a>
### 인계 근거

제한 원본의 준비본 식별자 **HOF-20261207-PLN-REGION-0021-TBD** 본문을 직접 읽었다. 최종 Handoff ID는 NOT_VERIFIED이며 임시 참조를 그대로 보존한다. OWNER_TRANSFER_PENDING·후임/효력 미정은 작성 당시 기록이다. 후임의 인계서 분석 회신과 별도 Owner 기획 착수 지시·RIF-06 착수 회신을 확인했다. 확정된 새 ID·효력을 포함한 최종 회신과 후임의 최신 main 직접 대조 완료는 **NOT_VERIFIED**, 실제 인수 확인·업무 개시 시각은 각각 **NOT_RECORDED**다. 이번 등록으로 미확인을 PASS로 바꾸지 않는다.

## 4. 권한·기록 보존

지정 종료 이후 두 전임은 해당 업무의 신규 쓰기를 중단하고 후임은 새 ID를 사용한다. 이미 승인된 기획 착수와 실제 확인·수행 시각, 지정 효력과 등록부 main 반영을 나누어 기록한다. 별도 INF 수용시험·HQ 전환 승인·동일 Owner 결정의 재승인은 추가하지 않는다.

완료된 PLN-068/067의 Git 권한은 후임 새 업무에 재사용하지 않는다. 후속 신규 정책 채택·게시·제품 적용은 각 유효 Owner 결정을 따르며 등록만으로 포괄 권한이 생기지 않는다. 다른 기획 주제·HQ·Design·Development·Convention의 소관과 기존 MVP/C01·세이브를 이전하거나 변경하지 않는다.

두 전임의 status·retired_at·role_retirement_observed_on·record_version·role_evidence_refs·notes 6필드만 변경하고 근거·notes는 추가한다. 기존 활성화·계보·저자·승인 이력과 다른 **32행**, root 전체 및 순서를 보존한다. 새 0022·0023은 순서대로 추가하며 결과는 **36행 / ACTIVE9 / RETIRED27 / PENDING0**이다. 레거시 null과 session_kind=UNCONFIRMED를 추측으로 보완하지 않는다.

## 5. Git 범위·검증·완료

| 허용 파일 | 변경 |
| --- | --- |
| docs/infra/agents/registry.json | 전임2행 RETIRED/version2, 후임2행 ACTIVE/version1 |
| docs/infra/tasks/INF-033_PLANNING_SUCCESSIONS.md | 이번 결정·두 계보·인계·권한·미확인 |
| docs/infra/tasks/INF-033_RESULT.md | 검증 및 제출/병합 근거 연결 |

이번 Owner 승인 대상은 wisberry2022/MetroManager, codex/INF-033-planning-successions 및 위 3파일의 제출·검수 보완·필수 검사 후 squash 병합이다. 이번 등록 완료 또는 철회 시 종료하며 미래 업무·릴리스·배포·타 부서 수정으로 확대하지 않는다. main 직접 쓰기·force push·검사 우회는 하지 않는다.

최신 main·중복을 제출 직전 재확인하고 단일 부모·정확한 경로·검토 tree·expected SHA·force=false를 대조한다. 제출 head의 필수 policy·department-policy, 실제 원격 병합 가능 상태를 확인한 후 병합한다. REPORT_ONLY 및 identity_authenticated=false / approval_authenticated=false / enforcement_enabled=false를 유지한다. 실제 main의 네 행·효력·PR·merge SHA 확인 전은 REGISTRY_RECORD_PENDING, 확인 후 PR 완료 기록에 REGISTRY_RECORDED를 연결한다.

Agent-ID: AGT-INF-0002
Task-ID: INF-033
