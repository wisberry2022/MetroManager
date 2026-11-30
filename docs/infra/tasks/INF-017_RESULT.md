# INF-017 — 검증 및 제출 기록

- 담당: Infrastructure / AGT-INF-0002 / 2026-11-30 Asia/Seoul.
- [작업·Owner 전환 근거](INF-017_EMPLOYEE_PLANNING_SUCCESSION.md) / [등록부](../agents/registry.json).
- 기준 main: `e46875359eb3bae798810ba2962d75f498f0ace4`.
- 기준 registry blob: `58c5d9d72638c08cd97d32363ed2a3b5ea665753`.
- 브랜치: `codex/INF-017-planning-employee-succession`.
- 상태: OWNER_COMMIT_PUSH_PR_APPROVED / OWNER_MERGE_APPROVED_IF_CHECKS_PASS / REGISTRY_RECORD_PENDING.

## 1. 결과 범위

직원·인사관리 계보 AGT-PLN-0004(1세대) → 0005(2세대) → 0006(3세대)를 후속 등록한다. 0004·0005는 RETIRED, 0006은 ACTIVE다. 채팅 V3→V4와 등록 generation 2→3을 구분한다. 기존 MVP 기획 AGT-PLN-0003 및 다른 15행, root·기존 행 순서를 그대로 보존한다.

0004 시작은 2026-11-29T16:32:00+09:00, 종료는 Owner의 이번 지정에 따라 2026-11-29T20:52:00+09:00다. 0005 시작은 2026-11-29T20:52:00+09:00, 종료와 0006 시작은 각각 2026-11-30T20:32:00+09:00다. 이전 0004 종료 보고의 20:54:05를 삭제하지 않고 새 효력 지정과 구분했다. 각 행의 최초 record_version은 1이다.

## 2. 검증

| 항목 | 결과 |
| --- | --- |
| 최신 원격·로컬 기준선 | API 조회와 독립 사본 fetch가 위 main과 일치. 열린 PR 0개. INF-017 파일·브랜치 없음. 0004~0006 미반영 배정 대조 |
| 지침·시작 상태 | AGENTS.md, DEPARTMENT_WORKFLOW, INF README, INF-009/016, 전환 규정 v1.2, CODE_CONVENTIONS/GIT_WORKFLOW/ENFORCEMENT/GITHUB_SUBMISSION 확인. 공유 폴더의 기존 데이터 변경 보존 |
| tools/policy.py doctor | PASS. 독립 사본의 훅 설치·도구 확인. API 쓰기는 로컬 Commit/Push 훅을 실행하지 않음 |
| 등록부 구조·이력·시각 | PASS / 2026-11-30T20:44:52+09:00. 기준·수정안 각각 validate 통과. root·기존 16행 완전 일치, 새 3행 ID·배정 순서·계보·효력·version·scope 확인. 총 19 / ACTIVE 8 / RETIRED 11 / PENDING 0 |
| 수동 일괄 등록 비교기 | 실제 compare 진단 REGISTRY_NEW_PENDING_ONLY. 새 PENDING 제안만 허용하는 기존 도구 계약이며 무진단 PASS가 아님. Owner 승인 수동 후속 기록·구조 검증을 별도 확인 |
| 부서 경로·제목·티켓·링크 | PASS. branch_task/ticket_check/staged_check/message_check, 기존 base의 AGT-INF-0002 ACTIVE, 변경 3파일·상대 링크 8개·신규 등록 참조 anchor·UTF-8/LF 확인 |
| tools/policy.py check / git diff --cached --check | PASS. 독립 사본 938파일 / GDScript 71개. 실제 변경은 INF 등록부·Markdown 3파일 |
| 실제 제출 head·원격 필수 CI | NOT_RUN — 제출 전 작성 기록. 이후 실제 PR에 연결 |

기존 `agent_registry.validate`와 승인된 bootstrap의 레거시 null 허용 목록을 사용한다. 추가 행에 임의의 null 활성화 시각을 넣거나 선행자 행을 누락하지 않는다. root·기존 16행·배정 순서·고유 ID·계보·활성 scope·오프셋 시각을 확인한다. 비교기의 새 PENDING 제안 계약과 승인된 수동 후속 기록을 구분한다.

수정 등록부 blob: `6f1b79aab5478006508c7ac2115c7c00ba0e9293`. 구조·차이 확인은 프로젝트 .venv Python과 기준 main의 기존 검사기로 실행했다. 정책 검사 통과는 실제 Owner 신원·승인 인증 또는 운영시험 완료가 아니다.

원격 main 보호는 enabled=true, 필수 검사 policy·department-policy를 확인했다. 보호 설정을 변경하거나 모든 우회 권한의 부재까지 검증한 것으로 해석하지 않는다. 기술적 신원·승인 인증과 Provenance ENFORCE는 비활성이다.

## 3. 제출·병합·후속

Owner의 Commit·Push/API 게시·PR 및 검증 통과 후 squash 병합 승인을 확인했다. 이 문서 작성 시 제출 head·PR·merge SHA는 NOT_CREATED, 실제 main 등록은 REGISTRY_RECORD_PENDING이다. 실제 head의 두 필수 CI, PR·main 행·merge SHA를 확인하고 PR에 REGISTRY_RECORDED 결과를 연결한다. 작성 당시 상태를 실제 병합 후 상태로 사용하지 않는다.

후임 원본 열람·임명 및 ID 수락과 Owner의 인계 완료는 확인했으나 실제 인수 확인 시각·기획 업무 개시 시각은 각각 NOT_RECORDED다. 후임의 직접 기록을 받을 때 해당 값만 후속 보완하며 효력으로 소급하지 않는다. Handoff ID는 원본에서 미확정이므로 본 티켓을 추적 참조로 사용한다.

통상 인계의 ACHC·T1~T10은 NOT_RUN(정책상 필수 아님). 로컬 Commit/Push 훅과 커밋 후 preflight는 API 제출로 NOT_RUN이며 원격 SHA·단일 부모·경로 검증으로 구분한다. DEV-017 workflow_dispatch, 게임 자동 테스트·Godot 로드·GUI·플레이·빌드·성능·백업/복구는 NOT_RUN이다. 기존 #139/F12-03의 NO_BACKUP_REPORTED / RESTORE_NOT_RUN / NOT_SCHEDULED를 유지하며 이번 등록의 새 차단 조건으로 만들지 않는다. 기획 명세·제품 구현 변경은 필요 없다.

Agent-ID: AGT-INF-0002
Task-ID: INF-017
