# INF-016 — 선택된 기획 에이전트의 즉시 착수와 후속 일괄 등록

- 담당: Infrastructure / AGT-INF-0002 / 2026-11-29 Asia/Seoul.
- 상태: OWNER_POLICY_APPROVED / OWNER_COMMIT_PUSH_PR_APPROVED / OWNER_MERGE_APPROVED_IF_CHECKS_PASS / SUBMISSION_PREPARED.
- 기준 main: `11a0aedf3014bec51434dba96baa5982c81656a0`.
- 브랜치: `codex/INF-016-planning-topic-start` / base: main.
- [검증 결과](INF-016_RESULT.md) / [정본 규정 §7](../agents/REGISTRY_TRANSITION_RULES.md#planning-topic-start) / [간이 배정 양식](../PLANNING_TOPIC_ASSIGNMENT_TEMPLATE.md).

## 1. 문제와 Owner 결정

MVP 이후 여러 근간 시스템을 병렬로 기획해야 한다. 신규 주제 담당을 매번 기존 기획 담당의 후임으로 처리하고 개별 등록을 기다리면 착수 부담이 커진다.

Owner는 2026-11-29 현재 INF 대화에서 **기획 에이전트 중 일부는 ID와 담당 주제 지정 후 즉시 착수하고, 등록부는 INF가 후속 일괄 반영**하는 방향을 승인했다. 관련 정책·양식 수정과 PR 생성을 지시하고 해당 범위의 Commit·Push·PR, 검증에 이상이 없을 경우 main 병합까지 명시 승인했다. 공개 승인 URL은 제공되지 않았으며 이 티켓은 필요한 운영 결정만 요약한다.

## 2. 변경 후 운영

- Owner가 지정한 일부 기획 에이전트의 신규 독립 주제 배정에만 적용한다. 모든 기획 담당·다른 부서·기존 담당 교체로 자동 확대하지 않는다.
- Owner 업무 지시의 고유 ID·주제/범위를 최소 배정 정보로 사용한다. 별도 등록 신청서·전체 인계서·전임·Handoff ID·시험·INF/HQ 착수 승인·동일 Owner 배정 재승인을 요구하지 않는다.
- 에이전트는 공통 지침과 해당 주제의 승인 원본 확인부터 즉시 시작한다. 등록부 PR 병합은 착수 조건이 아니다. 게임 명세 확정·구현·Stage 인수는 기존 승인 경계를 유지한다.
- INF가 미반영 Owner 배정 목록을 대조하고 여러 확인된 행을 하나의 후속 등록 PR로 묶을 수 있다. ID별 REGISTRY_RECORD_PENDING/REGISTRY_RECORDED, 실제 수행 시각과 지정 효력·기록·병합 시각을 구분한다.
- 독립 주제 역할은 generation=1 / predecessor=null이다. 기존 기획 담당과 과거 저자·승인 이력을 보존한다. 실제 후임은 기존 INF-009 인계 규정을 적용한다.
- ID 단일 배정·미반영 예약·주제별 scope·번호 순서·권한·필수 CI·공개정보 제한을 유지한다. 정확한 효력 시각 등 부족한 근거만 후속 확인하고 착수 승인 절차를 다시 만들지 않는다.

## 3. 승인 범위

대상 저장소는 wisberry2022/MetroManager다. 위 브랜치에서 아래 INF Markdown 10파일의 작성·검증·Commit·일반 Push/API 게시·PR·동일 범위 검수 보완 및 검증 통과 후 main squash 병합을 수행한다. 이번 개정의 제출·반영 완료 또는 Owner 철회까지 유효하다.

| 파일 (docs/infra/ 기준) | 변경 |
| --- | --- |
| README.md | 선택 적용 범위·운영 진입점 |
| AGENT_HEALTH_POLICY.md | 통상 인계와 신규 주제 착수 분리 |
| AGENT_HANDOFF_TEMPLATE.md | 신규 독립 주제는 전체 인계서 적용 제외 안내 |
| AGENT_REGISTRY_TEMPLATE.md | 일괄 기록·행별 상태 및 신규 배정 양식 연결 |
| PLANNING_SUCCESSION_RUNBOOK.md | 신규 주제/실제 교체 분기와 착수 흐름 |
| PLANNING_TOPIC_ASSIGNMENT_TEMPLATE.md | 최소 배정 정보와 INF 후속 기록 양식 신설 |
| agents/REGISTRY_TRANSITION_RULES.md | 적용·ID·효력·batch·권한·도구·복구 정본 |
| agents/REGISTRATION_AUTOMATION_REVIEW.md | 과거 설계와 새 수동 배정의 적용 관계 안내 |
| tasks/INF-016_PLANNING_TOPIC_START.md | Owner 결정·작업 범위 |
| tasks/INF-016_RESULT.md | 검증·미실행·후속 기록 |

기획·HQ·개발 산출물, AGENTS.md, 도구·CI·path_exceptions 및 registry.json은 수정하지 않는다. 실제 신규 ID 발급·Agent 행 변경·기존 담당 은퇴·새 자동화 실행은 없다. 예시 ID를 예약하지 않는다. main 직접 쓰기·force push·검사 우회·자동 병합·릴리스는 허용하지 않는다.

이 정책의 승인과 미래 실제 배치 등록의 Git 실행 권한은 구분한다. 업무상 후속 담당은 INF로 정해졌지만 이번 정책 PR 승인이 모든 미래 등록 PR의 포괄 위임은 아니다. 최초 배정에서 유효한 작업별 Git 권한을 함께 부여할 수 있으며 같은 범위는 재승인받지 않는다.

## 4. 적용·검증·후속

기존 INF-001~015의 결정·판정·검증 이력을 소급 변경하지 않는다. INF-009 정책에 선택된 기획 신규 주제의 예외를 추가하며, 공통 원격 문서의 반영 완료는 실제 main과 PR·merge SHA로 확인한다. 제출 당시 상태와 실제 병합 후 상태는 결과 문서·PR을 함께 본다.

기준 main의 16개 Agent-ID와 registry blob `58c5d9d72638c08cd97d32363ed2a3b5ea665753`를 그대로 보존한다. 등록부 root·lifecycle/append-only·DEV-017 자동 운영시험·ENFORCE 계약은 이번 개정으로 구현하거나 해결하지 않는다. REPORT_ONLY의 identity_authenticated=false / approval_authenticated=false / enforcement_enabled=false를 유지한다.

문서 연결·적용 범위·신규/교체·미반영 중복·시각 누락·부분 배치·Git/CI 차단 시나리오를 문서 기준으로 검토한다. 실제 신규 에이전트 배정/착수·일괄 등록 운영시험은 NOT_RUN이다. policy.py doctor/check, 부서 경로·메시지·작성 ID와 실제 PR head의 필수 CI를 확인한다. 게임 명세 변경은 없으며 운영 정책 변경은 위 Owner 결정으로 승인됐다.

Agent-ID: AGT-INF-0002
Task-ID: INF-016
