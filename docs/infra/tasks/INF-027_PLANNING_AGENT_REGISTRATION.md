# INF-027 — 신규 독립 부서 관리 기획 에이전트 등록

- 담당: Infrastructure / AGT-INF-0002 / 2026-12-06 Asia/Seoul.
- 상태: OWNER_ASSIGNMENT_CONFIRMED / OWNER_COMMIT_PUSH_PR_MERGE_APPROVED / REGISTRY_RECORD_PENDING.
- 기준 main: `b121073898a6a46dbda188f8446e49317c8bf7d8`; registry blob `75e6420a943445999e009a4e0a9ea5fe32838320`.
- 브랜치: `codex/INF-027-planning-agent-registration` / base: main.
- [등록부](../agents/registry.json) / [검증 기록](INF-027_RESULT.md).
- 적용: [INF-016](INF-016_PLANNING_TOPIC_START.md), [전환 규정 §7](../agents/REGISTRY_TRANSITION_RULES.md#planning-topic-start), [간이 배정 양식](../PLANNING_TOPIC_ASSIGNMENT_TEMPLATE.md).

<a id="owner-assignment"></a>
## 1. Owner 배정과 시작 효력

Owner는 AGT-PLN-0015를 확정하고 후속 등록의 Commit·Push·PR 및 필수 검사 후 main 병합을 승인했다. 추가 확인에 **신규 독립 부서 관리 기획이며 기존 담당자의 후임이 아님**을 명시했다. 시작 효력은 **이번 ID 확정 메시지를 보낸 시각**으로 지정했다.

해당 ID 확정·등록 승인 원문 메시지의 기록 시각은 `2026-12-06T03:03:01.011Z`이며 KST로 변환한 **2026-12-06T12:03:01.011+09:00**를 activated_at에 적용한다. 최초 ID 추천 시각, 추가 정보 회신·조회·작성·PR·병합 시각을 대신 쓰지 않는다. 원문과 기록 위치는 Owner 제한 보관하고 공개 기록에는 최소 결정 사실·시각만 남긴다.

| 필드 | 확정·기록 값 |
| --- | --- |
| Agent-ID / department | AGT-PLN-0015 / PLN |
| 역할·담당 주제 | Game Designer / Department Management planning — 부서 관리 기획 |
| session_scope | PLANNING-DEPARTMENT-MANAGEMENT |
| generation / predecessor_agent_id | 1 / null |
| status / record_version | ACTIVE / 1 |
| activated_at / retired_at | 2026-12-06T12:03:01.011+09:00 / null |
| session_kind | UNCONFIRMED — 이 ID와 실제 세션 종류의 확정 근거는 별도 |
| handoff_ref | null — 신규 독립 배정으로 전임·인계서 없음 |

## 2. 착수·소관·검증 경계

배정된 부서 관리 주제는 [기획 README](../../planning/README.md)·공통 지침·관련 최신 승인 원본을 확인하는 것부터 시작한다. 별도 인수시험·전체 인계서·INF/HQ 착수 승인·Owner의 동일 배정 재승인·등록부 병합을 대기 조건으로 추가하지 않는다.

- 기존 직원 기획 AGT-PLN-0013의 RETIRED, 지역 기획 AGT-PLN-0014의 ACTIVE 및 다른 현직의 범위·계보·승인·저자 이력을 그대로 보존한다. 이번 독립 배정을 직원 기획 7세대나 직원·인사관리 전체 승계로 기록하지 않는다.
- [EMP-02 승인 조직·직무 명세](../../planning/employee/EMP-02_ORGANIZATION.md) 등 기존 부서·직원 관련 규칙을 임의로 대체하지 않는다. 공통 용어·규칙·같은 파일 책임이 겹치는 행은 기존 관련 소관·HQ·Owner 조정 절차를 따른다. 등록을 이유로 게임 정책·제품 구현·MVP 범위를 확정하지 않는다.
- 이번 Git 승인은 INF의 등록 3파일 제출에 한정한다. 신규 기획 에이전트의 PLN 작업 Git 권한으로 이전하지 않는다.
- 부서 관리 역할 배정 후 최신 원본 확인의 완료 근거는 NOT_VERIFIED, 실제 원본 확인·업무 개시 시각은 각각 NOT_RECORDED다. 지정 효력으로 소급하지 않는다.
- ACHC NOT_ASSESSED / T1~T10 NOT_RUN(신규 주제 간소화 정책상 미요구). 실제 신원·Owner 승인 인증을 주장하지 않는다.

## 3. 변경·보존과 중복 확인

변경 파일은 등록부와 본 티켓, [INF-027_RESULT.md](INF-027_RESULT.md) 3개다. 등록부에 0015 한 행을 추가하고 기존27행·순서·root·notes/evidence 전체는 보존한다. 결과는 **총28행 / ACTIVE9 / RETIRED19 / PENDING0**이다.

최초 최신 main의 기획 최대 번호는 0014이고 열린 PR은 0건, INF-027 티켓·동명 원격 브랜치는 없었다. 이번 Owner의 0015 확정과 접근 가능한 배정을 대조했다. 전체 비공개 배정의 기술적 인증은 아니며 제출 직전 최신 main·열린 등록 PR·ID/브랜치 중복을 다시 확인한다. 기존 0007 미등록 이력 등 별도 후속 범위를 새로 채우거나 재번호화하지 않는다.

root의 역사적 상태 문자열·lifecycle/append-only 미결 계약·CI/도구/정책을 수정하지 않는다. F-12의 NO_BACKUP_REPORTED / RESTORE_NOT_RUN / NOT_SCHEDULED도 별도 이월로 유지한다.

## 4. 제출 승인과 완료 기준

2026-12-06 현재 INF 대화의 Owner 승인 범위는 wisberry2022/MetroManager의 AGT-PLN-0015 후속 등록, 위3파일, codex/INF-027-planning-agent-registration의 Commit·일반 Push/API 게시·PR 생성과 필수 검사 후 main squash 병합이다. 이번 등록 완료 또는 철회까지 유효하며 이전 INF-026 등의 완료된 권한을 재사용하지 않는다.

정확한 base/head·단일 부모·3경로·검토한 tree·expected SHA/force=false를 확인해 제출한다. 실제 head의 policy·department-policy, 원격 보호와 REPORT_ONLY 진단을 대조한 뒤 승인 범위에서 병합한다. main 직접 쓰기·force push·검사 우회·자동 병합·타 부서 변경·릴리스·배포는 제외한다.

DEV-017의 PENDING 제안 계약과 Owner의 수동 ACTIVE 등록을 구분한다. 실제 REGISTRY_NEW_PENDING_ONLY 진단을 숨기지 않으며 agent-provenance-report의 REPORT_ONLY, identity_authenticated=false / approval_authenticated=false / enforcement_enabled=false를 유지한다.

실제 main의 새 행·효력과 PR·merge SHA를 확인한 뒤 REGISTRY_RECORDED로 보고한다. 등록 완료가 실제 원본 확인·업무 개시·제품 인수 완료를 대신하지 않는다.

Agent-ID: AGT-INF-0002
Task-ID: INF-027
