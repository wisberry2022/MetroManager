# INF-037 — 지역·지역 정보와 부서 관리 기획 후임 등록

v1.0 · 2026-12-12 KST · Infrastructure / AGT-INF-0002 · 등록부 반영 전 `REGISTRY_RECORD_PENDING`

## 전환 결정과 배정 순서

2026-12-12 Owner가 INF에 두 기존 역할의 후임 ID와 전환 효력 지정, 등록부 작성 및 main 병합을 위임했다. 이 지시와 [INF-009](INF-009_LIGHTWEIGHT_SUCCESSION.md), [전환 규정 v1.2](../agents/REGISTRY_TRANSITION_RULES.md) §1~6에 따라 두 역할을 전환한다. 인계서 준비 당시에 미정이었던 값은 아래 결정으로 확정한다. 제한 원본은 변경하지 않는다.

[기준 main](https://github.com/wisberry2022/MetroManager/commit/83680795fcbe5aef0eec1c62fbbe2cdf9b8d1e58) `83680795fcbe5aef0eec1c62fbbe2cdf9b8d1e58`에서 [등록부](../agents/registry.json) 42개 ID 전 상태와 열린 PR(0건), INF가 확인한 미반영 배정·인계 기록을 대조했다. 독립 Desktop 기획 담당 `AGT-PLN-0028`은 [INF-036](INF-036_DESKTOP_AGENT_REGISTRATION.md)에서 이미 배정됐다. 두 후임 번호와 충돌하는 배정은 확인되지 않았다. Owner 요청 순서로 연속 채번하고 각 계보에서 세대를 1씩 올렸다.

전임의 종료와 각 후임의 시작 효력은 INF가 위임에 따라 **2026-12-12T19:31:50+09:00**로 함께 지정했다. 이 시각부터 전임은 해당 업무의 신규 쓰기를 중단한다. 두 후임의 자료 확인 시각은 본인 회신을 따르며 실제 업무 개시 시각은 모두 `NOT_RECORDED`다. 새 ID와 효력에 대한 회신은 `NOT_VERIFIED`다.

<a id="owner-transfer-region"></a>
## 지역·지역 정보 기획

- `AGT-PLN-0026` 10세대 RETIRED → `AGT-PLN-0029` 11세대 ACTIVE. 후임의 선행자는 `AGT-PLN-0026`이고 범위는 `PLANNING-REGION-RIF`다.
- 종료와 시작 효력은 각각 `2026-12-12T19:31:50+09:00`다.

<a id="handoff-region"></a>
### 지역 인계 근거

`HOF-20261212-PLN-REGION-0026-TBD` v1.0과 후임의 인수 확인 회신을 확인했다. 후임은 `2026-12-12T19:26:39+09:00`에 자료를 확인하고 위 main과 대조했다고 보고했다.

[PLN-074 결과](../../planning/tasks/PLN-074_RESULT.md) · [PR #305](https://github.com/wisberry2022/MetroManager/pull/305) · `83680795fcbe5aef0eec1c62fbbe2cdf9b8d1e58`. REG-01 포함 누적 정책 699건, 기대 사례 374건을 보존한다. REG-01 기대 사례 48건은 제품 시험 NOT_RUN이며 후속 24건을 유지한다. [PR #303](https://github.com/wisberry2022/MetroManager/pull/303)은 대체되어 병합 없이 닫혔다. REG-02 착수는 별도 업무 지시를 따른다.

<a id="owner-transfer-dpt"></a>
## 부서 관리 기획

- `AGT-PLN-0027` 7세대 RETIRED → `AGT-PLN-0030` 8세대 ACTIVE. 후임의 선행자는 `AGT-PLN-0027`이고 범위는 `PLANNING-DEPARTMENT-MANAGEMENT`다.
- 종료와 시작 효력은 각각 `2026-12-12T19:31:50+09:00`다.

<a id="handoff-dpt"></a>
### 부서 관리 인계 근거

`HOF-20261212-PLN-DEPARTMENT-0027-TBD` v1.0과 후임의 인수 자료 검토 회신을 확인했다. 후임은 `2026-12-12T19:27:20+09:00`에 자료를 확인하고 위 main과 대조했다고 보고했다.

[PLN-073 결과](../../planning/tasks/PLN-073_RESULT.md) · [PR #304](https://github.com/wisberry2022/MetroManager/pull/304) · `28e44b4d9985d9a587be634c7aa2fb488c34cc30`. DPT-06 포함 누적 정책 461건을 보존한다. DPT-06 기대 사례 72건은 제품 시험 NOT_RUN이며 후속 18묶음을 유지한다. DPT-07 착수는 별도 업무 지시를 따른다.

## 등록 범위와 종료 조건

- 등록 담당은 AGT-INF-0002다. Owner의 이번 지시로 `wisberry2022/MetroManager`의 `codex/INF-037-planning-successions`에서 등록부·이 티켓·[결과](INF-037_RESULT.md) 세 파일에 한해 Commit·Push·PR을 진행한다. 필수 검사와 전환 정합성을 확인한 뒤 main에 squash 병합하고 반영을 대조하면 위임을 종료한다.
- 전임의 기존 활성화·저자·승인 기록과 타 역할을 보존한다. 종료된 기획 게시 권한은 새 작업에 이전하지 않는다. 기획 변경·제품 구현·릴리스·타 부서 수정·main 직접 쓰기·검사 우회는 범위에서 제외한다.
- 두 인계서와 회신 원문은 Owner 제한 자료로 보관한다. 통상 인계에서 ACHC는 NOT_ASSESSED, T1~T10은 NOT_RUN이다. 등록부 반영에 별도 인수 심사를 추가하지 않는다.

Agent-ID: AGT-INF-0002
Task-ID: INF-037
