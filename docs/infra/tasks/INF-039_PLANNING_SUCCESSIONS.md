# INF-039 — 부서 관리 및 지역·지역 정보 기획 후임 등록

v1.0 · 2026-12-13 KST · Infrastructure / AGT-INF-0002 · 제출 시 REGISTRY_RECORD_PENDING

## 전환 결정

Owner는 2026-12-13 INF에 두 기획 역할의 후임 ID와 전환 효력 지정, 등록부 작성 및 main 병합을 위임했다. [INF-009](INF-009_LIGHTWEIGHT_SUCCESSION.md)와 [전환 규정 v1.2](../agents/REGISTRY_TRANSITION_RULES.md) §1~6에 따라 기존 소관을 이어받는다. 전임의 인계서 준비 당시 미정이던 ID와 효력은 이번 지시로 지정했다.

| 담당 | 전임 RETIRED | 후임 ACTIVE | 전임 종료와 후임 시작 공통 효력 |
| --- | --- | --- | --- |
| 부서 관리 | AGT-PLN-0030 · 8세대 | AGT-PLN-0031 · 9세대 | 2026-12-13T11:35:31+09:00 |
| 지역·지역 정보 | AGT-PLN-0029 · 11세대 | AGT-PLN-0032 · 12세대 | 2026-12-13T11:35:31+09:00 |

[기준 main](https://github.com/wisberry2022/MetroManager/commit/75bedef1914c89904b3e4809dc6ca3d6478f6e07) `75bedef1914c89904b3e4809dc6ca3d6478f6e07`의 [등록부](../agents/registry.json) 전체 47행, 열린 PR과 INF가 확인한 미반영 배정·인계 기록을 대조했다. 열린 [PR #309](https://github.com/wisberry2022/MetroManager/pull/309)는 기획 문서만 다룬다. 충돌하는 배정은 발견되지 않았다. 기획의 마지막 번호 0030 다음부터 Owner 요청 순서로 배정했다. 각 후임은 해당 전임을 선행자로 두고 세대를 1씩 올렸다.

<a id="owner-transfer-dpt"></a>
## 부서 관리 기획 · AGT-PLN-0030 → AGT-PLN-0031

`PLANNING-DEPARTMENT-MANAGEMENT` 소관과 기존 승인 정책을 유지한다. [PLN-077 결과](../../planning/tasks/PLN-077_RESULT.md)와 [PR #313](https://github.com/wisberry2022/MetroManager/pull/313) 병합 `75bedef1914c89904b3e4809dc6ca3d6478f6e07`를 대조했다. DPT-07 포함 누적 정책 561건, DPT-07 기대 검증 100건 NOT_RUN과 후속 20건을 보존한다. 다음 인계 범위는 DPT-08 부서 예산·자원 배분·협업 및 비용 귀속이다.

<a id="handoff-dpt"></a>
### 부서 관리 인계 기록

제한 인계서 `HOF-20261213-PLN-DEPARTMENT-0030-TBD` v1.0과 후임의 자료 확인 회신을 확인했다. 후임은 `2026-12-13T11:34:20+09:00`에 인계서와 위 기준 main을 확인했다고 보고했다. 새 ID 및 효력 지정 전의 자료 확인이다. 실제 DPT-08 착수 시각은 NOT_RECORDED다.

<a id="owner-transfer-region"></a>
## 지역·지역 정보 기획 · AGT-PLN-0029 → AGT-PLN-0032

`PLANNING-REGION-RIF` 소관과 기존 승인 정책을 유지한다. [PLN-076 결과](../../planning/tasks/PLN-076_RESULT.md)와 [PR #310](https://github.com/wisberry2022/MetroManager/pull/310) 병합 `2fc9025e22b41e4908d576dd670046ff3bc6876e`를 대조했다. REG-02 포함 누적 정책 825건·기대 사례 442건, REG-02 기대 검증 68건 NOT_RUN과 후속 24건 OPEN을 보존한다. 다음 인계 범위는 REG-03 초기 지역 분류 및 선택이다.

<a id="handoff-region"></a>
### 지역 인계 기록

`INF-039#handoff-region`에서 AGT-PLN-0029의 2026-12-13 인계서 작성 완료 보고(HANDOFF_PREPARED)를 추적한다. 작성 시점에 제한 원본의 인계 ID 및 전문과 후임의 직접 인수 회신은 NOT_VERIFIED다. 인수 확인 및 REG-03 착수 시각은 각각 NOT_RECORDED다. 후임은 인계서와 최신 승인 원본을 직접 확인하고 실제 시각을 구분해 회신한다.

## 권한 및 보존 범위

- 전임은 종료 효력부터 해당 업무의 신규 쓰기를 중단한다. 전임의 최초 활성화·계보·저자·승인 근거를 보존한다. 후임은 자기 ID로 허용된 업무를 수행한다. 발급 후 ID·효력에 대한 회신은 작성 시점에 두 건 모두 NOT_VERIFIED다. 이후 인수 확인이나 업무 개시를 효력 시각으로 소급하지 않는다.
- 등록으로 DPT-08·REG-03의 정책, 신규 실행 또는 기획 Git 권한을 추가하지 않는다. 완료한 게시 권한을 재사용하지 않는다. 제한 원본은 공개하지 않는다. 통상 인계의 ACHC는 NOT_ASSESSED, T1~T10은 NOT_RUN이다.
- INF는 `wisberry2022/MetroManager`의 `codex/INF-039-planning-successions`에서 등록부·이 티켓·[검증 결과](INF-039_RESULT.md)만 Commit·Push·PR로 제출한다. 필수 검사와 전환 정합성 확인 후 squash 병합하고 실제 main을 대조하면 위임이 끝난다. main 직접 쓰기, 강제 푸시, 검사 우회, 타 부서 변경 및 릴리스는 제외한다.

Agent-ID: AGT-INF-0002
Task-ID: INF-039
