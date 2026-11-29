# INF-016 — 검증 및 제출 기록

- 담당: Infrastructure / AGT-INF-0002 / 2026-11-29 Asia/Seoul.
- [작업·Owner 결정](INF-016_PLANNING_TOPIC_START.md).
- 기준 main: `11a0aedf3014bec51434dba96baa5982c81656a0`.
- 브랜치: `codex/INF-016-planning-topic-start`.
- 상태: OWNER_POLICY_APPROVED / OWNER_COMMIT_PUSH_PR_APPROVED / OWNER_MERGE_APPROVED_IF_CHECKS_PASS / SUBMISSION_PREPARED.

## 1. 최종 범위

INF Markdown 10파일로 Owner가 선택한 일부 기획 에이전트의 ID·주제 지정 즉시 착수와 INF 후속 일괄 등록을 규정했다. 신규 주제 배정의 최소 입력과 INF가 나중에 채울 기록을 분리했다. 실제 담당 교체·비대상 에이전트의 기존 절차, ID 중복·계보·효력·Git/CI·승인·공개정보 경계는 유지한다.

registry.json과 기존 16개 행, root·레거시 null·저자·승인 이력은 그대로다. 신규 ID를 발급하거나 상태를 변경하지 않았다. 승인된 정책 변경만 다루며 기획 규칙·제품 구현·자동화 변경은 없다.

## 2. 검증 기록

| 확인 | 결과 |
| --- | --- |
| 원격 기준·중복 | GitHub API와 독립 검토 폴더 fetch가 위 main과 일치. 열린 PR 0개, INF-016 파일·브랜치·제목 검색에서 중복 미발견 |
| 작업 전 지침·환경 | AGENTS.md, 부서 운영, INF README, 코드·Git·강제 규정, INF 정책·양식·전환 규정 확인. 공유 폴더의 기존 데이터 변경을 보존하고 별도 폴더에서 준비 |
| policy.py doctor | PASS. 원격 보호·실제 승인자 인증을 뜻하지 않음 |
| 범위·문서 링크·등록부 보존 | PASS / 2026-11-29T12:53:02+09:00. INF Markdown 10파일만 변경, 상대 링크 51개와 신규 anchor 확인. 등록부는 base와 바이트 일치(blob 58c5d9d72638c08cd97d32363ed2a3b5ea665753), 16행·root 보존 |
| 부서·티켓·메시지·작성 선언 | PASS. branch_task/ticket_check/staged_check/message_check, 기준 등록부의 AGT-INF-0002 선언 및 UTF-8/LF·공개정보 범위 확인. 실제 신원 인증은 아님 |
| 문서 시나리오 검토 | 아래 적용·예외 8개 검토 완료. 운영 실행시험과 구분 |
| policy.py check / diff 검사 | PASS. 초기 849파일 / GDScript 70개, 최신 main 동기화 후 재실행 851파일 / GDScript 70개. git diff --cached --check 통과 |
| 원격 policy·department-policy·agent-provenance-report | NOT_RUN — 이 문서 작성 시 PR 제출 전 |

| 문서 검토 사례 | 확인한 처리 |
| --- | --- |
| Owner가 선택한 신규 기획 주제 | ID·주제 배정으로 즉시 착수. 공통 지침·관련 승인 원본을 읽고 초안 작성, 별도 신청·인계·시험·착수 승인·등록 PR 대기 없음 |
| 비대상 기획/다른 부서·후보 준비 | 신규 예외를 자동 적용하지 않고 해당 Owner 지시·기존 절차 유지 |
| 기존 담당의 실제 교체 | INF-009 인계 절차 유지. 전임을 임의 은퇴시키거나 후임을 독립 1세대로 꾸미지 않음 |
| 여러 신규 주제 및 미반영 ID | Owner 단일 배정 목록·main·열린 PR 대조. 독립 역할 generation=1 / predecessor=null, 주제별 scope와 기존 담당 보존 |
| 즉시 지시의 정확한 시각 부족 | 원문 시각·시간대만 후속 확인. 해당 행은 미반영 상태로 추적하며 승인된 조사·초안을 막지 않음. 조회·commit·merge 시각 또는 임의 null로 대체하지 않음 |
| 일부 배치 행의 충돌·누락 | 대상 ID·사유·필요 입력을 분리. 번호 순서·계약을 지켜 확인된 행만 반영하며 전체 완료로 과장하지 않음 |
| 미등록 ID의 Git 제출 | 실제 새 ID·배정 근거·미반영 상태 사용. 유효 Git 승인 재사용, 필수 CI가 막은 해당 제출만 보류. 다른 ID 사용·CI 우회 없음 |
| 주제 간 충돌·세션 소실 | 영향 항목을 관련 기획·HQ가 조정. 배정 목록·공식 산출물로 복구하고 미확인 사실을 UNKNOWN/NOT_VERIFIED로 유지 |

위 표는 문서 간 규칙 정합성 검토다. 실제 배정·다중 에이전트 착수·배치 등록의 성공을 실증한 결과가 아니다. 기존 통상 인계 본문과 과거 INF 티켓·검증 기록을 유지했다.

초기 검토 기준 4ba23f58e99073b8fa3f07ce93f01fef457ca3f4 이후 기획 PLN-025 문서 3파일이 main에 병합됐다. INF 파일과 겹치지 않음을 확인하고 제출 전 독립 작업 브랜치의 base를 11a0aedf3014bec51434dba96baa5982c81656a0로 fast-forward했다. 작업 커밋·merge commit을 만든 동기화가 아니며 INF 변경 10파일을 그대로 보존했다. 최종 제출은 새 base의 단일 부모로 수행한다.

## 3. 제출·병합과 미실행

- Commit·Push/API 게시·PR: Owner 승인 확인. 이 문서 작성 시 NOT_RUN.
- main 병합: 검증에 이상이 없을 경우 실행하도록 Owner 승인 확인. 이 문서 작성 시 NOT_RUN.
- 제출 head·PR·merge SHA: NOT_CREATED. 실제 수행 후 PR에 CI 결과와 함께 연결한다. 문서의 제출 전 표기를 현재 원격 상태로 사용하지 않는다.
- 신규 에이전트 실제 배정·즉시 착수·일괄 등록 운영시험, DEV-017 workflow_dispatch·정상/부정·stale base·API/부분 실패 복구: NOT_RUN.
- ACHC·T1~T10·게임 자동 테스트·Godot 로드·GUI/플레이·Windows 빌드·성능·백업/복구: NOT_RUN(운영 문서 개정). 로컬 commit/push 훅·커밋 후 preflight는 NOT_RUN(API 제출 방식).

등록 자동화·예약 서비스·append-only 이력·ENFORCE가 구현됐다고 주장하지 않는다. F-11 권한 확인과 F-12의 기존 NO_BACKUP_REPORTED / RESTORE_NOT_RUN / NOT_SCHEDULED 이월을 유지한다. 이번 정책을 새 Stage 공통 차단이나 기존 수용 재시험으로 확대하지 않는다.

이후 실제 배정이 들어오면 INF가 배정 목록을 대조해 후속 등록을 추적한다. 누락된 정보·권한은 해당 행/동작에 한해 확인하며 즉시 착수에 같은 승인 절차를 다시 붙이지 않는다. 기존 도구가 새 흐름을 지원한다고 가정하지 않고 실제 제출의 필수 CI와 REPORT_ONLY 진단을 구분한다. 게임 명세 변경은 필요 없으며 운영 정책 변경은 Owner가 승인했다.

Agent-ID: AGT-INF-0002
Task-ID: INF-016
