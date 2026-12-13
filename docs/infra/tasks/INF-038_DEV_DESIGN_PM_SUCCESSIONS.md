# INF-038 — 개발·디자인 Track A·PM 전환

v1.0 · 2026-12-13 KST · 등록 담당 AGT-INF-0002 · 제출 시 REGISTRY_RECORD_PENDING

Owner는 세 후임에게 각자의 인계서와 원격 저장소를 전달해 프로젝트 파악을 시작하도록 요청했다. 후임 ID 및 효력 지정과 등록부 작성부터 main 병합까지 INF에 위임했다. 개발 수신자는 Owner가 확인한 LAPTOP 개발 3세대다. [INF-009 통상 인계](INF-009_LIGHTWEIGHT_SUCCESSION.md)와 [전환 규정 §1~6](../agents/REGISTRY_TRANSITION_RULES.md)을 적용한다.

전임 종료와 후임 시작은 세 역할 모두 **2026-12-13T09:35:50+09:00**로 지정했다. 전임은 이때부터 해당 소관의 신규 쓰기를 중단하고 기존 자료와 작성 이력을 보존한다. 후임별 인수 확인과 프로젝트 파악 착수 시각은 회신에 따라 별도로 기록한다.

| 소관 | 전임 · RETIRED | 후임 · ACTIVE | 인수 확인 (KST) | 프로젝트 파악 착수 (KST) |
| --- | --- | --- | --- | --- |
| 개발 / LAPTOP Project Leader B | AGT-DEV-0004 · 2세대 | AGT-DEV-0005 · 3세대 | 2026-12-13T09:36:37+09:00 | 2026-12-13T09:36:43+09:00 |
| 디자인 / Track A | AGT-DSG-0005 · 4세대 | AGT-DSG-0007 · 5세대 | 2026-12-13T09:36:41+09:00 | 2026-12-13T09:36:47+09:00 |
| HQ / Project Manager | AGT-PM-0003 · 3세대 | AGT-PM-0004 · 4세대 | 2026-12-13T09:36:30+09:00 | 2026-12-13T09:36:36+09:00 |

## 배정 근거

[기준 main](https://github.com/wisberry2022/MetroManager/commit/2fc9025e22b41e4908d576dd670046ff3bc6876e) `2fc9025e22b41e4908d576dd670046ff3bc6876e`의 [등록부](../agents/registry.json) 44행, 열린 PR과 INF가 확인한 미반영 배정·인계 기록을 대조했다. 열린 [#309](https://github.com/wisberry2022/MetroManager/pull/309)는 기획 문서만 다룬다. 충돌하는 배정은 발견되지 않았다. 부서별 다음 번호를 한 번씩 배정하고 선행자별 세대를 1씩 올렸다. 인계 ID 끝의 TBD는 준비본 식별자로 보존한다.

<a id="owner-transfer-dev"></a>
### 개발 · LAPTOP Project Leader B

AGT-DEV-0004 → AGT-DEV-0005. 기존 `DEVELOPMENT-PROJECT-LEADER-LAPTOP-INCLUDING-B` 범위로 전환한다. 독립 DESKTOP과 Convention 담당은 유지한다.

<a id="handoff-dev"></a>
**개발 인계** · `HOF-20261213-DEV-AGT-DEV-0004-TBD`. [DEV-039](../../engineering/tasks/DEV-039_DR05_MAP_HUD_BUSINESS.md)와 [PR #307](https://github.com/wisberry2022/MetroManager/pull/307) 병합본 `3ba0db3224c58998b61688a847d519ec6e726739`, 인수 빌드와 검증 기록, 기존 작업 보존 범위를 확인한다.

<a id="owner-transfer-design"></a>
### 디자인 · Track A

AGT-DSG-0005 → AGT-DSG-0007. `DESIGN-TRACK-A-SUCCESSOR-CURRENT` 범위를 유지한다. 독립 Desktop 디자인 AGT-DSG-0006과 종료된 Track B의 이력을 보존한다.

<a id="handoff-design"></a>
**디자인 인계** · `HOF-20261213-DESIGN-TRACK-A-AGT-DSG-0005-TBD`. [DSG-012](../../design/tasks/DSG-012_RESULT.md), DEV-039 독립 검수 및 재검수 범위와 잔여 시각 차이를 구분한다. [DSG-013 목업](https://github.com/wisberry2022/MetroManager/pull/308)은 Desktop 디자인 소관이다.

<a id="owner-transfer-pm"></a>
### HQ · Project Manager

AGT-PM-0003 → AGT-PM-0004. `HQ-PM-SUCCESSOR-CURRENT`에서 담당과 의존성, 통합 현황 및 후속 결정 사항을 관리한다.

<a id="handoff-pm"></a>
**PM 인계** · `HOF-20261213-PM-AGT-PM-0003-TBD`. [PM-027](../../hq/tasks/PM-027_RESULT.md), [#227](https://github.com/wisberry2022/MetroManager/issues/227)의 Windows MVP 최종 인수와 [#222](https://github.com/wisberry2022/MetroManager/issues/222)·#227의 종료 판단을 구분한다. 6-2 통합 성능 NOT_RUN 및 참여자 사용성 OWNER_DEFERRED / NOT_RUN을 유지한다.

## 권한과 기록

- 후임 세 명에게 각각 제한 인계서와 원격 주소를 전달했다. 세 후임은 새 ID와 CODEX 세션 종류, 담당 인계서 열람과 위 기준 main의 직접 확인을 각각 회신했다(SUCCESSOR_ACKNOWLEDGED). 후임의 첫 업무는 승인 원본과 현재 프로젝트 파악이다. 종료된 티켓의 권한을 재사용하지 않으며 이번 지시로 후임에게 구현·재검수·Issue 수정·Git 쓰기 권한을 추가하지 않는다.
- INF는 `wisberry2022/MetroManager`의 `codex/INF-038-dev-design-pm-successions`에서 이 티켓과 [결과](INF-038_RESULT.md), 등록부만 Commit·Push·PR로 제출한다. 필수 검사와 전환 정합성을 확인한 뒤 squash 병합하고 실제 main을 대조하면 이번 위임은 종료된다. main 직접 쓰기, 강제 푸시, 타 부서 변경과 릴리스는 제외한다.
- 제한 인계서와 회신 원문은 공개하지 않는다. 통상 절차에서 ACHC는 NOT_ASSESSED, T1~T10은 NOT_RUN이다. 인계에 추가 심사나 등록부 병합 대기 조건을 두지 않는다.

Agent-ID: AGT-INF-0002
Task-ID: INF-038
