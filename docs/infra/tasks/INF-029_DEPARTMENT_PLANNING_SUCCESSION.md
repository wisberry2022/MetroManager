# INF-029 — 부서 관리 기획 1→2세대 전환

- 담당: Infrastructure / AGT-INF-0002 / 2026-12-06 Asia/Seoul.
- 상태: OWNER_TRANSFER_CONFIRMED / LOCAL_PREPARATION_VERIFIED / OWNER_COMMIT_PUSH_PR_APPROVED / OWNER_MERGE_APPROVED_IF_CHECKS_PASS / REGISTRY_RECORD_PENDING.
- 기준 main: `65bac504d1e120f12bf291af9cf7464b4e5eea79` / registry blob: `e2eacae701c8a7c6c4171bd3f794ed7690822a22`.
- 브랜치: `codex/INF-029-department-planning-succession` / base: main.
- [등록부](../agents/registry.json) / [검증 결과](INF-029_RESULT.md).
- 적용: [INF-009](INF-009_LIGHTWEIGHT_SUCCESSION.md), [전환 규정 v1.2](../agents/REGISTRY_TRANSITION_RULES.md), [인계 양식 v1.3](../AGENT_HANDOFF_TEMPLATE.md).

<a id="owner-transfer"></a>
## 1. Owner 전환 결정

Owner는 AGT-PLN-0015의 후임 등록을 지시하고 **AGT-PLN-0017 / 부서 관리 기획 2세대 / 선행자 AGT-PLN-0015**를 확정했다. 전임 종료와 후임 시작의 KST 효력을 묻는 질문에 **202612061451**을 지정하여 두 효력 모두 **2026-12-06T14:51:00+09:00**으로 기록한다. 인계서 작성·조회·실제 수행·병합 시각으로 대신하지 않는다.

| 항목 | 전임 | 후임 |
| --- | --- | --- |
| Agent-ID | AGT-PLN-0015 | AGT-PLN-0017 |
| 역할 | Game Designer / Department Management planning | 같은 역할 |
| session_scope | PLANNING-DEPARTMENT-MANAGEMENT | PLANNING-DEPARTMENT-MANAGEMENT |
| generation / predecessor | 1 / null (보존) | 2 / AGT-PLN-0015 |
| 전환 후 상태 | RETIRED | ACTIVE |
| activated_at | 2026-12-06T12:03:01.011+09:00 (보존) | 2026-12-06T14:51:00+09:00 |
| retired_at | 2026-12-06T14:51:00+09:00 | null |
| record_version | 1 → 2 | 1 |
| session_kind | UNCONFIRMED (보존) | UNCONFIRMED |

0015는 신규 독립 역할로 시작했고 이번 후임은 같은 부서 관리 계보의 2세대다. 번호 0017을 세대 번호로 해석하거나 지역 기획 0016의 후임으로 연결하지 않는다. 0017은 이번 Owner 확정으로 예약됐다.

## 2. 승계 업무와 승인 기준선

[DPT 기획 진입점](../../planning/department/README.md)의 **DPT-00 v1.0** 기준선을 유지하며 DPT-01~10 부서 관리 상세 기획을 승계한다. 승인 정책 41건, 기대 사례 40건(NOT_RUN), 후속 미결 20개(OPEN)를 구분한다. 등록은 새 정책·제품 적용·전체 DPT DONE 승인이 아니다.

- 공식 완료 근거: [PLN-062 결과](../../planning/tasks/PLN-062_RESULT.md), [대체 PR #277](https://github.com/wisberry2022/MetroManager/pull/277). 제출 head `5f8e13e26dbc772b37085f42fd08ad4d86516074`, merge `65bac504d1e120f12bf291af9cf7464b4e5eea79`, 병합 2026-12-06T14:29:21+09:00. 변경은 기획 Markdown 17파일이다.
- [최초 PR #276](https://github.com/wisberry2022/MetroManager/pull/276)은 CLOSED / NOT_MERGED이며 #277로 대체됐다. 원본 인계서의 대체 PR 번호·최초 PR 종료 상태 NOT_VERIFIED는 원본 당시 한계다. INF가 후속 조회로 확인한 위 사실을 연결하며 원본을 소급 수정하지 않는다.
- 첫 후속은 DPT-01-A 표준 부서 유형의 기본 체계다. **5개 문항은 미승인 제안**이며 UI 선택만으로 승인으로 처리하지 않는다. DPT-01 세부 모듈 구성도 미확정이고 철도 특화·필수 기능 공백의 누락 여부를 원본과 Owner 결정에 따라 확인한다.
- Owner 참여형 문항별 배경·선택지·실제 게임 동작·장단점·권고 이유와 결정 제출 방식을 이어간다. 후속 정책 채택·공식 게시·제품 적용은 해당 별도 결정을 따른다.
- [의존성](../../planning/department/DEPENDENCIES.md)과 [미결](../../planning/department/OPEN_QUESTIONS.md)을 보존한다. DPT 활성화 범위의 EMP-02-A-Q03/Q06 개정 관계와 OQ-004/016의 최초 고용·부서 생성 효력 미결을 구분한다. 기존 EMP 원본·MVP/C01·세이브에 자동 적용하지 않는다.
- 직원·인사관리, 회사 내부 상태값, 지역·지역 정보, HQ·Design·Development의 역할과 승인 범위를 이전하지 않는다. 완료된 PLN-062의 Git 승인은 신규 업무에 재사용하지 않으며 그 밖의 승계 가능한 개별 Git 권한은 NOT_VERIFIED다.

<a id="handoff-record"></a>
## 3. 인계 원본과 후임 확인

INF는 Owner 제한 원본 **HOF-20261206-PLN-0015-PENDING**(v1.0, 2026-12-06 14:40 KST 작성 기준)을 직접 읽었다. 임시 식별자와 준비 당시 미확정 기록을 보존하고 이번 Owner 결정을 본 티켓으로 연결한다. 원본·해시·상세 출처는 제한 보관하며 공개 기록에 첨부하지 않는다.

후임의 인계서 열람 및 DPT-00 기준선·DPT-01-A 미승인·승계 범위 확인 회신을 관찰했다. 해당 회신에서는 최신 main·등록부·DPT/EMP 필독 원본을 지정 후 확인하겠다고 했으므로 직접 확인 완료로 간주하지 않는다.

| 항목 | 확인 상태 |
| --- | --- |
| Owner ID·계보·종료/시작 효력 | §1 확정 |
| 전임 인계서 작성 / INF 원본 열람 | 작성 완료 및 본문 직접 확인 |
| 후임 인계서 열람 | 열람 완료 회신 확인 |
| 후임 최신 main·필독 원본 직접 확인 완료 | 회신 당시 후속 예정 / 완료 NOT_VERIFIED |
| 확정 ID·효력·최신 원본을 포함한 최종 인수 회신 시각 | NOT_RECORDED |
| 실제 후임 업무 개시 시각 | NOT_RECORDED |
| ACHC / T1~T10 | NOT_ASSESSED / NOT_RUN (통상 인계 정책상 생략) |

후임은 최신 원본을 직접 확인하고 신규 ID·역할·효력·전체 SHA·첫 행동·미확인과 실제 확인/개시 시각을 짧게 연결한다. 늦은 확인을 지정 효력으로 소급하지 않는다. 별도 INF/HQ 합격 또는 동일 Owner 전환 재승인을 추가하지 않는다. 전임은 종료 이후 해당 업무의 신규 쓰기를 중단하고 필요한 질의만 지원한다.

등록 담당은 INF, 추적 티켓은 INF-029다. 등록 지연을 이미 승인된 읽기·준비의 일괄 차단으로 삼지 않으며 main 반영이 실제 인수·수행을 증명하지도 않는다.

## 4. 변경 범위·중복·보존

| 파일 | 변경 |
| --- | --- |
| docs/infra/agents/registry.json | 0015 RETIRED/version2 및 종료 근거 추가, 0017 ACTIVE/version1 추가 |
| docs/infra/tasks/INF-029_DEPARTMENT_PLANNING_SUCCESSION.md | Owner 결정·인계·업무 기준선·권한 |
| docs/infra/tasks/INF-029_RESULT.md | 검증·진단·미실행·제출 추적 |

기존 다른 **28행**·순서·root 전체를 보존한다. 0015의 최초 활성화·역할·scope·session_kind·계보·승인·handoff 참조·notes 원문을 유지한다. status·retired_at·role_retirement_observed_on·record_version·role_evidence_refs·notes의 6개 필드만 변경한다. 예정 등록부는 **30행 / ACTIVE9 / RETIRED21 / PENDING0**이다.

기준 main의 기획 최대 ID는 0016이다. 열린 PR0, INF-029 티켓·동명 원격 브랜치 부재, 접근 가능한 배정·인계 기록과 이번 Owner 확정을 대조해 확인된 충돌은 없다. 접근 불가능한 비공개 배정 전체는 NOT_VERIFIED다. 제출 직전 최신 main·열린 등록 PR·미반영 예약을 다시 확인한다.

## 5. Git 승인·완료 기준

2026-12-06 현재 INF 대화에서 Owner가 INF-029의 3파일에 대한 Commit·Push·PR 생성 및 필수 검사·전환 정합성 확인 후 이상이 없으면 main 병합까지 명시 승인했다. 대상 저장소는 wisberry2022/MetroManager, 브랜치는 codex/INF-029-department-planning-succession, 파일은 §4의 3개다. Commit·일반 Push/API 게시·PR 생성·동일 범위 보완과 조건 충족 후 main squash 병합에 한정하며 이번 등록 완료 또는 Owner 철회까지 유효하다. 다른 작업·릴리스·배포로 확대하지 않으며 완료된 INF-027·028 또는 PLN-062 승인을 재사용하지 않는다.

승인 후 전용 작업 브랜치·3경로·최신 base·단일 부모·expected SHA·force=false를 대조하고 실제 제출 head의 policy·department-policy를 확인한다. main은 해당 동작의 유효 승인과 정합성 충족 후 squash 병합한다. main 직접 쓰기·검사 우회·타 부서 수정은 하지 않는다.

REPORT_ONLY 및 identity_authenticated=false / approval_authenticated=false / enforcement_enabled=false를 유지한다. 실제 main의 두 행·효력·PR·merge SHA 확인 전까지 REGISTRY_RECORD_PENDING이다.

Agent-ID: AGT-INF-0002
Task-ID: INF-029
