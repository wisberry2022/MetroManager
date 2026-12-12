# INF-036 — Desktop 기획·디자인 독립 에이전트 등록

2026-12-12 KST · Infrastructure · AGT-INF-0002 · 승인자 Owner · REGISTRY_RECORD_PENDING

[등록부](../agents/registry.json) · [검증 결과](INF-036_RESULT.md) · [등록부 전환 규정 v1.2](../agents/REGISTRY_TRANSITION_RULES.md) · [기록 양식 v1.3](../AGENT_REGISTRY_TEMPLATE.md)

## 등록 결정

Owner는 2026-12-12 INF에 Desktop에서 별도로 활동할 기획자와 디자이너의 등록을 지시하고, 두 ID의 채번과 시작 효력 지정을 위임했다. INF는 두 역할의 시작 효력을 **2026-12-12T14:26:32+09:00**로 함께 지정했다. 두 역할은 각각 독립 1세대이며 기존 Laptop 담당의 업무·저자·승인 이력을 승계하지 않는다.

| 항목 | 기획 | 디자인 |
| --- | --- | --- |
| Agent-ID | AGT-PLN-0028 | AGT-DSG-0006 |
| department | PLN | DSG |
| session_scope | PLANNING-DESKTOP | DESIGN-DESKTOP |
| generation / record_version | 1 / 1 | 1 / 1 |
| status | ACTIVE | ACTIVE |
| activated_at | 2026-12-12T14:26:32+09:00 | 2026-12-12T14:26:32+09:00 |
| predecessor_agent_id / handoff_ref / retired_at | null / null / null | null / null / null |
| session_kind | UNCONFIRMED | UNCONFIRMED |

Desktop은 두 역할을 구분하는 작업 환경이다. 실제 세션 종류와 기술적 신원은 확인되지 않았다. 각 담당의 실제 원본 열람·업무 개시 시각은 NOT_RECORDED다. ID 발급 효력, 실제 활동, 등록부 병합 시각을 각각 구분한다.

<a id="desktop-planning"></a>
## AGT-PLN-0028 · Desktop 기획

Owner가 지정한 Desktop 기획 업무의 요구사항·게임 흐름·수용 기준을 정리한다. [기획 지침](../../planning/README.md)과 [신규 주제 배정 원칙](../agents/REGISTRY_TRANSITION_RULES.md#planning-topic-start)에 따라 배정된 주제의 최신 승인 원본을 먼저 확인한다. 기존 기획 AGT-PLN-0003, 지역 AGT-PLN-0026, 부서 관리 AGT-PLN-0027의 소관과 상태를 유지한다.

<a id="desktop-design"></a>
## AGT-DSG-0006 · Desktop 디자인

[디자인 지침](../../design/README.md)에 따라 Owner가 지정한 Desktop 화면·사용자 흐름의 디자인을 담당한다. Track A의 AGT-DSG-0005는 ACTIVE, Track B의 AGT-DSG-0003은 RETIRED로 유지한다. 기존 [PM-027 #222](https://github.com/wisberry2022/MetroManager/issues/222) 및 [DR-05 #227](https://github.com/wisberry2022/MetroManager/issues/227)의 검수 책임을 이전하지 않는다.

## 범위와 승인

- 두 역할은 Owner가 배정한 범위에서 협업한다. 등록만으로 특정 기획안·디자인 채택, 기존 문서의 소유권 이전, 구현 또는 새 PLN·DSG 작업의 Git 권한을 부여하지 않는다.
- 기준 main은 `f15601c7d884aa516896173bdb7164a7bf45369c`, 등록부 blob은 `28aa023d95f37d5b5be9d8c2dfffaac47c6233d1`이다. 전체 상태의 최대 번호는 PLN 0027, DSG 0005다. 열린 PR 0건과 확인 가능한 미반영 배정·예약, 두 부서 기록을 대조해 충돌이 없음을 확인했다. 이전 번호의 공백은 보존한다.
- 등록부에 두 행만 추가하며 기존 40행과 순서, root, 레거시 시각, 이전 근거는 그대로 둔다. 결과는 총 42행으로 ACTIVE 11, RETIRED 31, PENDING 0이다.
- 이 INF 대화에 보관한 Owner의 이번 지시는 `wisberry2022/MetroManager`에서 위 등록부·본 티켓·결과 3파일의 작성, `codex/INF-036-desktop-agent-registration` 브랜치의 Commit·일반 Push/API 게시·PR 및 필수 검사 후 main squash 병합까지 적용한다. 완료 또는 Owner 철회 시 종료한다. 타 부서 파일·정책·CI·릴리스는 범위 밖이다.
- 제출 head의 단일 부모·변경 경로와 필수 policy·department-policy를 확인한다. 실제 main의 두 행·효력과 PR·merge SHA를 대조한 뒤 PR에 REGISTRY_RECORDED를 남긴다. 공개 기록에는 최소 배정 근거만 포함한다.

Agent-ID: AGT-INF-0002
Task-ID: INF-036
