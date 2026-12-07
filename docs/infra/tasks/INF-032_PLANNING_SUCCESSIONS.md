# INF-032 — 부서 관리·지역 기획 후임 전환

- 담당: Infrastructure / AGT-INF-0002 / 2026-12-07 Asia/Seoul.
- 상태: OWNER_TRANSFER_CONFIRMED / INF_DELEGATED_EFFECT_CONFIRMED / LOCAL_PREPARATION_VERIFIED / OWNER_COMMIT_PUSH_PR_APPROVED / OWNER_MERGE_APPROVED_IF_CHECKS_PASS / REGISTRY_RECORD_PENDING.
- 기준 main: `bd1046e0fbd139e30897d983e8ecef8ee5cca10c` / registry blob: `73bfb222d77a66f5687632f7b1f9800f78548000`.
- 브랜치: `codex/INF-032-planning-successions`.
- [등록부](../agents/registry.json) / [결과](INF-032_RESULT.md).
- 적용: [INF-009](INF-009_LIGHTWEIGHT_SUCCESSION.md), [전환 규정 v1.2](../agents/REGISTRY_TRANSITION_RULES.md), [인계 양식 v1.3](../AGENT_HANDOFF_TEMPLATE.md).

## 1. Owner 확정과 위임

Owner는 AGT-PLN-0019와 AGT-PLN-0018 각각의 인계 등록을 요청했다. 후임 ID·계보와 각 전임 종료/후임 시작 효력을 확인하는 질문에 **제안 ID 확정·효력 지정은 INF에 위임**으로 직접 회신했다. 따라서 요청 순서대로 부서 관리 0020, 지역 0021을 확정·예약한다.

최신 main 최대 기획 ID는 0019, 열린 PR0이며 접근 가능한 배정·인계 기록에서 충돌은 발견되지 않았다. INF는 이번 위임에 따라 두 계보의 전임 종료와 후임 시작을 모두 **2026-12-07T19:19:25+09:00**으로 새로 지정했다. 확인한 UTC 2026-12-07 10:19:25에 대응하는 Asia/Seoul 시각이다. 과거 인계·조회·작성·병합 시각을 기존 Owner 효력으로 추정한 것이 아니다. ID와 효력 지정은 이번 두 전환에만 한정하며 미래 업무의 포괄 위임이 아니다.

두 계보를 하나의 등록 갱신으로 제출 준비하되 각 결정·근거·후속 확인을 별도로 추적한다. 실제 후임 확인·업무 개시와 main 기록 반영은 지정 효력과 구분한다.

<a id="owner-transfer-dpt"></a>
## 2. 부서 관리 — 0019 → 0020

| 항목 | 전임 | 후임 |
| --- | --- | --- |
| Agent-ID | AGT-PLN-0019 | AGT-PLN-0020 |
| 역할 | Game Designer / Department Management planning | 같은 역할 |
| generation / predecessor | 3 / AGT-PLN-0017 (보존) | 4 / AGT-PLN-0019 |
| session_scope | PLANNING-DEPARTMENT-MANAGEMENT | 같은 scope |
| 전환 후 상태 | RETIRED | ACTIVE |
| activated_at | 2026-12-06T16:50:28+09:00 (보존) | 2026-12-07T19:19:25+09:00 |
| retired_at | 2026-12-07T19:19:25+09:00 | null |
| record_version | 1 → 2 | 1 |
| session_kind | UNCONFIRMED (보존) | UNCONFIRMED |

[DPT 진입점](../../planning/department/README.md)의 DPT-00~02 승인 기준선 **153건**을 보존하고 부서 관리 후속 기획을 승계한다. [PLN-066 결과](../../planning/tasks/PLN-066_RESULT.md) / [PR #287](https://github.com/wisberry2022/MetroManager/pull/287) MERGED를 확인했다. 제출 head `bf71eef0dee783b8af2bafd0877bf6f13783533f`, merge `bd1046e0fbd139e30897d983e8ecef8ee5cca10c`, 병합 2026-12-07T08:20:41+09:00이다.

DPT-02 승인 51건, 기대 검증 **60건 NOT_RUN**, 별도 후속 **20개 묶음 OPEN**을 구분한다. [DPT-02 통합 검토](../../planning/department/DPT-02-G_INTEGRATION_REVIEW.md)와 [미결 장부](../../planning/department/OPEN_QUESTIONS.md)를 연결한다. 기존 DPT-OQ-005/006의 명세 범위 해결은 모든 후속 상세 검증 완료가 아니다. 다음 범위는 DPT-03~10이며 첫 DPT-03은 생산성·업무 수행 능력이다. 산식·직원 능력·실제 업무량·외부 인력 기여·집계 기간/정밀도 및 EMP 정합성을 검토한다. 후임에게 별도 Owner 후속 기획 진행 지시와 DPT-03 제안 착수 회신이 있는 것을 확인했다. 신규 문항의 채택·공식 게시·제품 적용 승인은 별도다.

<a id="handoff-dpt"></a>
### 부서 관리 인계 확인

INF는 제한 원본 **HOF-20261207-PLN-0019-PENDING / v1.0** 본문을 직접 읽었다. 원본의 TRANSFER_NOT_AUTHORIZED·ID/효력 미정은 작성 당시 상태로 보존하고 이번 Owner 확정과 연결한다. 원본 사본·해시는 제한 보관한다.

후임의 인계서 및 최신 main `bd1046e0fbd139e30897d983e8ecef8ee5cca10c` 승인 기준선·미결 대조 회신을 확인했다. 이어 별도 Owner 후속 기획 진행 지시에 따라 DPT-03 제안 착수도 보고했다. 회신에는 아직 ID·효력이 미확정으로 남아 있어, 이번 확정값을 포함한 최종 인수 회신은 **NOT_VERIFIED**다. 실제 최종 인수 확인·업무 개시 시각은 각각 **NOT_RECORDED**이며 메시지 메타데이터로 수행 시각을 추정하지 않는다. 이번 확정값·기록 상태와 연결할 후속 사항으로 추적한다.

<a id="owner-transfer-region"></a>
## 3. 지역·지역 정보 — 0018 → 0021

| 항목 | 전임 | 후임 |
| --- | --- | --- |
| Agent-ID | AGT-PLN-0018 | AGT-PLN-0021 |
| 역할 | Game Designer / Region and Regional Information planning | 같은 역할 |
| generation / predecessor | 6 / AGT-PLN-0016 (보존) | 7 / AGT-PLN-0018 |
| session_scope | PLANNING-REGION-RIF | 같은 scope |
| 전환 후 상태 | RETIRED | ACTIVE |
| activated_at | 2026-12-06T16:20:00+09:00 (보존) | 2026-12-07T19:19:25+09:00 |
| retired_at | 2026-12-07T19:19:25+09:00 | null |
| record_version | 1 → 2 | 1 |
| session_kind | UNCONFIRMED (보존) | UNCONFIRMED |

[지역 진입점](../../planning/region/README.md)의 REG-00·RIF-00~04를 보존한다. 누적 승인 정책 **359건**, 기대 검증 **222건**은 제품 실행/통과 건수가 아니다. [PLN-065 결과](../../planning/tasks/PLN-065_RESULT.md) / [PR #286](https://github.com/wisberry2022/MetroManager/pull/286) MERGED를 확인했다. 제출 head `df98a74425722e53227dd9655a53e03e706d2c12`, merge `74e7379456bd68408094e5339fe443c7cef844fd`, 병합 2026-12-07T08:03:21+09:00이다.

RIF-04 승인 **96건**, 기대 검증 **36건 NOT_RUN**, 미결 **18개 OPEN**을 구분한다. [통합 검토](../../planning/region/RIF-04-I_INTEGRATION_REVIEW.md), [미결](../../planning/region/OPEN_QUESTIONS.md), [의존성](../../planning/region/DEPENDENCIES.md)을 연결한다. 인구·경제·교통·매력도 사이의 인과관계와 중복 반영 방지를 보존한다. 다음 모듈의 확정 범위는 원본 인계·Owner 지시로 확인하며 이번 등록에서 임의로 기획하지 않는다.

<a id="handoff-region"></a>
### 지역 기획 인계 확인

전임에게 공식 인계서 작성을 지시한 Owner 원문은 확인했다. 후속 조회에서 공식 인계서 작성 완료 보고도 직접 확인했다. 제한 파일 본문·최종 Handoff ID는 **NOT_VERIFIED**다. 최신 승인 기준선은 Git과 PR로 직접 복원했다. 후임의 인계서·최신 main 확인 회신은 **NOT_VERIFIED**, 실제 최종 인수 확인·업무 개시 시각은 각각 **NOT_RECORDED**다. 미확인을 인계 완료로 처리하지 않는다.

## 4. 권한·보존·변경 범위

두 전임은 지정 종료 이후 해당 업무의 신규 쓰기를 중단하며, 완료된 PLN-066/065 Git 권한을 후임의 새 작업에 재사용하지 않는다. 각 후임은 새 ID로 인계서·최신 승인 원본을 확인하고 지정 효력과 실제 인수/개시 시각을 구분한다. INF/HQ 시험·합격이나 동일 Owner 전환의 재승인은 추가하지 않는다.

두 계보는 독립적이다. 직원·인사·회사 내부 상태값 및 HQ·Design·Development의 소관을 이전하지 않으며 기존 MVP/C01·세이브·타 기획 원본을 자동 변경하지 않는다. 제품 적용·게시·새 정책 채택은 별도 근거를 따른다.

| 파일 | 변경 |
| --- | --- |
| docs/infra/agents/registry.json | 0019/0018 RETIRED/version2, 0020/0021 ACTIVE/version1 |
| docs/infra/tasks/INF-032_PLANNING_SUCCESSIONS.md | 두 전환의 결정·인계·기준선·권한을 별도 기록 |
| docs/infra/tasks/INF-032_RESULT.md | 각 전환 정합성·공통 보존·검증·제출 추적 |

다른 **30행**·순서·root 전체를 보존한다. 두 전임은 status·retired_at·role_retirement_observed_on·record_version·role_evidence_refs·notes의 6필드만 변경하고 기존 근거·notes는 추가 방식으로 보존한다. 결과는 **34행 / ACTIVE9 / RETIRED25 / PENDING0**이며 신규 ID를 0020, 0021 순서로 추가한다. 접근 불가능한 비공개 배정 전체는 NOT_VERIFIED이며 제출 직전 중복을 재확인한다.

## 5. Git 실행 범위와 완료

Owner는 2026-12-07 INF-032의 검토 가능한 3파일에 대한 Commit·Push·PR 생성과 필수 검사·전환 정합성 확인 후 main 병합을 요청한 건에 대해 main까지 병합을 승인했다. 이 승인은 이번 두 전환의 제출과 완료에 한정하며, 완료 또는 철회 시 종료된다. 완료된 INF-031 등의 승인을 재사용하지 않으며 미래 작업·타 부서 수정·릴리스 권한으로 확대하지 않는다.

승인 대상은 wisberry2022/MetroManager, codex/INF-032-planning-successions 및 위 3파일이다. 최신 main 단일 부모·정확한 경로·검토 tree·expected SHA·force=false를 확인하고 제출 head의 policy·department-policy 및 병합 가능 상태를 확인한다. main 직접 쓰기·검사 우회·타 부서 수정은 하지 않는다.

REPORT_ONLY 및 identity_authenticated=false / approval_authenticated=false / enforcement_enabled=false를 유지한다. 실제 main의 네 행·효력·PR·merge SHA 확인 전까지 각 전환은 REGISTRY_RECORD_PENDING이다. 등록부 기록은 실제 후임 인수·수행 완료 인증이 아니다.

Agent-ID: AGT-INF-0002
Task-ID: INF-032
