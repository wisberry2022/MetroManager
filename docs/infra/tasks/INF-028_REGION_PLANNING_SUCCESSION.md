# INF-028 — 지역·지역 정보 기획 4→5세대 전환

- 담당: Infrastructure / AGT-INF-0002 / 2026-12-06 Asia/Seoul.
- 상태: OWNER_TRANSFER_CONFIRMED / LOCAL_PREPARATION_VERIFIED / OWNER_COMMIT_PUSH_PR_APPROVED / OWNER_MERGE_APPROVED_IF_CHECKS_PASS / REGISTRY_RECORD_PENDING.
- 기준 main: `038823a6fee2ef0e8d8cb7be25782c655f3275fe` / registry blob: `3715aad64db794fb7641d7b545ac39169fc843a8`.
- 브랜치: `codex/INF-028-region-planning-succession` / base: main.
- [등록부](../agents/registry.json) / [검증 결과](INF-028_RESULT.md).
- 적용: [INF-009](INF-009_LIGHTWEIGHT_SUCCESSION.md), [전환 규정 v1.2](../agents/REGISTRY_TRANSITION_RULES.md), [인계 양식 v1.3](../AGENT_HANDOFF_TEMPLATE.md).

<a id="owner-transfer"></a>
## 1. Owner 전환 결정

Owner는 AGT-PLN-0014의 후임 등록을 지시하고 **AGT-PLN-0016 / 지역·지역 정보 기획 5세대 / 선행자 AGT-PLN-0014**를 확정했다. 전임 종료와 후임 시작의 KST 효력을 묻는 질문에 **202612061413**을 지정했으므로 두 값 모두 **2026-12-06T14:13:00+09:00**으로 기록한다. 조회·작성·실제 인수·업무 수행·병합 시각으로 대체하지 않는다.

| 항목 | 전임 | 후임 |
| --- | --- | --- |
| Agent-ID | AGT-PLN-0014 | AGT-PLN-0016 |
| 역할 | Game Designer / Region and Regional Information planning | 같은 역할 |
| session_scope | PLANNING-REGION-RIF | PLANNING-REGION-RIF |
| generation / predecessor | 4 / AGT-PLN-0012 (보존) | 5 / AGT-PLN-0014 |
| 전환 후 상태 | RETIRED | ACTIVE |
| activated_at | 2026-12-06T10:44:00+09:00 (보존) | 2026-12-06T14:13:00+09:00 |
| retired_at | 2026-12-06T14:13:00+09:00 | null |
| record_version | 1 → 2 | 1 |
| session_kind | UNCONFIRMED (보존) | UNCONFIRMED |

지역 계보는 0010 → 0011 → 0012 → 0014 → 0016이다. 번호와 세대는 별개이며 독립 부서 관리 담당 0015의 후임으로 연결하지 않는다. 0016은 이번 Owner 확정으로 예약됐다.

## 2. 승계 기준선과 업무 경계

[지역 기획 진입점](../../planning/region/README.md)의 REG-00·RIF-00·RIF-01·RIF-02 v1.0 승인 기준선을 보존한다. 누적 정책 173건(26+31+44+72), 기대 사례 124건(20+24+32+48)은 정책 문서 집계이며 제품 실행 PASS가 아니다.

- 최신 완료 근거: [PLN-061 결과](../../planning/tasks/PLN-061_RESULT.md) / [PR #274](https://github.com/wisberry2022/MetroManager/pull/274). 제출 head `d19488dd6625533848165c13f0ff9d7257b7e7ac`, merge `038823a6fee2ef0e8d8cb7be25782c655f3275fe`, 병합 2026-12-06T13:57:15+09:00. 기획 Markdown 14파일 게시이며 제품 검증은 NOT_RUN이다.
- RIF-02의 승인 정책 72건, 기대 사례 48건, 미결 20개를 연결한다. INF-025와 0014의 기존 notes에 있는 RIF-02 미착수는 당시 기록이므로 삭제하지 않고 이후 병합과 구분한다.
- [의존성](../../planning/region/DEPENDENCIES.md)·[미결](../../planning/region/OPEN_QUESTIONS.md)과 Owner 참여형 문항별 정책 결정·통합 검토 방식을 잇는다. RIF-03 지역 교통 정보는 차기 권고이며 별도 Owner 착수 지시가 필요하다. 이번 등록으로 새 정책·제품 구현·공식 게시 권한을 만들지 않는다.
- 기존 MVP/C01, 직원·인사관리, 회사 내부 상태값, 부서 관리의 소관·상태·승인 범위는 별도 유지한다.
- 완료한 PLN-061의 Commit·Push·PR·병합 승인은 신규 업무에 재사용하지 않는다. 그 밖에 승계할 개별 유효 Git 권한은 NOT_VERIFIED다.

<a id="handoff-record"></a>
## 3. 원본과 후임 확인

INF는 제한 원본 **HOF-20261206-PLN-0014-TBD**를 직접 읽었다. 후임 ID·효력 확정 전의 준비본 식별자와 당시 미확정 표기를 보존하고 이번 Owner 결정을 이 티켓으로 연결한다. 원본·해시·상세 출처는 Owner 제한 기록에 보관한다.

후임의 인계서 열람 및 최신 main·운영 원본 확인 회신을 직접 확인했다. 회신 당시 기준 main은 이 티켓의 기준과 같다. 다만 일부 필독 원본의 조회 출력이 잘렸다고 명시되어 있으므로 모든 원본 정독 완료로 확대하지 않는다. 준비 당시 ID·효력 대기는 §1의 이번 확정과 구분한다.

| 항목 | 확인 상태 |
| --- | --- |
| Owner ID·계보·종료/시작 효력 | §1 확정 |
| 전임 인계서 작성 / INF 원본 열람 | 작성 완료 및 원본 본문 직접 확인 |
| 후임 인계서 열람 / 최신 main 확인 회신 | 회신 확인 |
| 후임의 필독 원본 전체 확인 완료 | 일부 출력 잘림 / 전체 완료 NOT_VERIFIED |
| 확정 ID·효력을 포함한 최종 인수 회신 시각 | NOT_RECORDED |
| 실제 후임 업무 개시 시각 | NOT_RECORDED |
| ACHC / T1~T10 | NOT_ASSESSED / NOT_RUN (통상 인계 정책상 생략) |

후임은 누락된 원본 범위를 확인하고 확정 ID·역할·효력·기준 SHA·첫 행동·미확인을 짧게 연결한다. 별도 INF/HQ 합격이나 같은 Owner 전환의 재승인을 추가하지 않는다. 실제 확인·수행 시각을 지정 효력으로 소급하지 않는다. 전임은 종료 후 해당 업무의 신규 쓰기를 중단하고 필요한 질의만 지원한다.

후속 등록 담당은 INF, 추적 티켓은 INF-028이다. 등록 지연을 이미 승인된 읽기·준비의 일괄 차단으로 삼지 않으며 등록 완료를 실제 인수·수행 증거로 사용하지 않는다. 비공개 대화·세션 식별자·개인 경로·상세 자기평가는 공개하지 않는다.

## 4. 변경 범위와 보존

| 파일 | 변경 |
| --- | --- |
| docs/infra/agents/registry.json | 0014 RETIRED/version2 및 종료 근거 추가, 0016 ACTIVE/version1 추가 |
| docs/infra/tasks/INF-028_REGION_PLANNING_SUCCESSION.md | Owner 결정·인계·권한·업무 기준선 |
| docs/infra/tasks/INF-028_RESULT.md | 실제 검증·진단·미실행·제출 추적 |

기존 다른 **27행**·순서·root 전체를 보존한다. 0014의 기존 활성화·계보·역할·session_kind·최초 승인·handoff 참조·notes 원문을 유지하며 종료와 최신 업무 근거만 덧붙인다. 변경 필드는 status·retired_at·role_retirement_observed_on·record_version·role_evidence_refs·notes 6개다. 예정 등록부는 **29행 / ACTIVE9 / RETIRED20 / PENDING0**이다.

기준 main의 기획 최대 ID는 0015다. 열린 PR 0건, INF-028 티켓·동명 원격 브랜치 부재와 접근 가능한 미반영 배정 및 이번 Owner 확정을 대조해 확인된 충돌이 없다. 접근할 수 없는 비공개 배정 전체는 NOT_VERIFIED다. 제출 직전 최신 main·열린 등록 PR·미반영 예약을 다시 대조한다.

## 5. Git 승인과 완료 기준

2026-12-06 현재 INF 대화에서 §4의 3파일과 검증 결과를 제시하고 Commit·Push·PR 생성 및 필수 검사 확인 후 main 병합을 요청했으며 Owner가 이를 승인했다. 대상은 wisberry2022/MetroManager, 브랜치는 codex/INF-028-region-planning-succession, 허용 범위는 해당 3파일의 Commit·일반 Push/API 게시·PR 생성·동일 범위 보완과 필수 검사·전환 정합성 충족 후 main squash 병합이다. 이번 등록 완료 또는 Owner 철회까지 유효하며 다른 작업·릴리스·배포로 확대하지 않는다. 완료된 INF-027 등의 권한을 재사용하지 않는다.

승인 후 전용 INF 브랜치·정확한 3경로·최신 base·단일 부모·expected SHA·force=false를 확인해 제출하고 실제 head의 policy·department-policy를 대조한다. main 병합은 해당 동작의 유효 Owner 승인과 검사 결과를 확인한 뒤 squash로 수행한다. main 직접 쓰기·force push·CI 우회·타 부서 수정은 하지 않는다.

REPORT_ONLY와 identity_authenticated=false / approval_authenticated=false / enforcement_enabled=false를 유지한다. 현재 REGISTRY_RECORD_PENDING이며 실제 main의 두 행·효력·PR·merge SHA 확인 후 REGISTRY_RECORDED로 보고한다.

Agent-ID: AGT-INF-0002
Task-ID: INF-028
