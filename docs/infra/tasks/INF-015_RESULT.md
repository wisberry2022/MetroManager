# INF-015 — 검증 및 제출 기록

- 담당: Infrastructure / AGT-INF-0002 / 2026-11-29 Asia/Seoul.
- 연결: [작업·전환 근거](INF-015_TRACK_A_SUCCESSION.md), [등록부](../agents/registry.json).
- 상태: LOCAL_PREPARATION_VERIFIED / OWNER_COMMIT_PUSH_PR_APPROVED / OWNER_MERGE_APPROVED_IF_CHECKS_PASS / REGISTRY_RECORD_PENDING.
- 기준 main: `50ce645d07340ee8e6ba4134129c75c5c4690350`.
- 기준 registry blob: `c0d58c56c8ea013301bbd68c0c49fb4e24d10ab1`.
- 작업 브랜치: `codex/INF-015-track-a-succession`.

## 1. 전환 및 보존 대상

AGT-DSG-0004를 RETIRED, AGT-DSG-0005를 ACTIVE로 기록한다. 전임 종료와 후임 활성화의 효력은 각각 `2026-11-29T11:49:40+09:00`이며 전임의 기존 활성화 `2026-11-22T08:42:00+09:00`는 보존한다. 신규 generation=4, predecessor=AGT-DSG-0004다.

root·다른 14행·Track B 종료 기록·과거 승인 및 저자 이력을 보존한다. 실제 후임 인수 확인·업무 개시 시각은 각각 NOT_RECORDED이며 지정 효력 시각으로 대체하지 않는다. 이 회신 대기는 승인된 등록 작업의 추가 선행 조건이 아니다.

## 2. 검증 기록

| 검증 | 결과·근거 |
| --- | --- |
| 최신 원격 기준선 | GitHub API 및 독립 검토 폴더의 실제 fetch가 위 main과 일치. 열린 PR 0개, 후임 ID·INF-015 파일/브랜치 중복 미발견 |
| 정책·시작 상태 | AGENTS.md, 부서 운영, INF-009, 전환 규정 v1.1, 코드·Git·강제 규정 확인. 공유 작업 폴더의 기존 데이터 변경은 보존하고 독립 폴더에서 준비 |
| tools/policy.py doctor | PASS. 원격 보호·실제 Owner 신원 인증을 뜻하지 않음 |
| 등록부 구조·변경 정합성 | PASS / 2026-11-29T11:58:48+09:00. 기준 main과 수정안 각각 agent_registry.validate 통과. root·다른 14행·기존 순서·레거시 null 보존, 전임 6필드 변경 및 이력 접두부 보존, 신규 1행·세대·계보·효력·ID 순서·scope 중복 검증. 최종 16 ID / ACTIVE 7 / RETIRED 9 / PENDING 0 |
| 수동 전환 비교기 | agent_registry.compare 실제 실행: REGISTRY_TRANSITION_REVIEW_REQUIRED. 기존 비교기의 미결 전환 계약 진단이며 무진단 PASS가 아님. 승인된 수동 전환 규정과 구조 검증을 별도 적용 |
| 부서 경로·제목·티켓·작성 ID | PASS. branch_task/ticket_check/staged_check/message_check 및 기준 등록부의 AGT-INF-0002 선언 확인. 수정 3파일만 포함. 상대 링크 6개·등록 참조 anchor·UTF-8/LF·공개정보 범위 확인. 물리 신원 인증은 아님 |
| tools/policy.py check / git diff --cached --check | PASS. 독립 검토 폴더 전체 840파일 / GDScript 70개; 실제 변경은 INF 문서·등록부 3파일 |
| 실제 제출 head·원격 필수 CI | NOT_RUN — 아직 제출하지 않음 |

검사기는 기준 main의 `tools/agent_registry.py` blob `b4b5d297bfe07212a5aadabe0f9305148b5a74dd`, `tools/agent_provenance.py` blob `4af4a8423962e3b59997c84614fd299dc4c6629b`, `tools/department_policy.py` blob `ef695b3e862a12bdb07849483b583bda3a763b7e`와 대조한다. 구조 검사와 승인된 수동 전환 의미 검토를 구분하고 기존 검사기를 변경하지 않는다.

사용한 Python은 프로젝트 .venv의 Python이다. 등록 구조 검증은 승인된 bootstrap `682a4f10f2cfe14bed6984e87bff75c05f37d8b5`로 레거시 null 허용 ID를 복원했다. 로컬 등록부 수정안 blob은 `58c5d9d72638c08cd97d32363ed2a3b5ea665753`이며 아직 원격 main의 blob이 아니다. 비교기의 진단이나 로컬 PASS를 identity_authenticated / approval_authenticated / enforcement_enabled 활성화로 해석하지 않는다.

## 3. 제출·병합 및 미실행

| 항목 | 현재 값 |
| --- | --- |
| 업무 전환 근거 | Owner의 Design 전환·후속 등록 지정이 Design을 통해 전달됨 |
| Commit·Push/API 게시·PR | Owner가 INF-015 3파일에 대해 명시 승인 / 이 문서 작성 시 NOT_RUN |
| 제출 head SHA·PR | NOT_CREATED |
| main 병합·merge SHA | Owner가 PR 검증 결과에 이상이 없을 경우 병합 승인 / 이 문서 작성 시 NOT_RUN / NOT_CREATED |
| 실제 main 등록 상태 | REGISTRY_RECORD_PENDING |
| 실제 후임 인수 확인 시각 | NOT_RECORDED |
| 실제 후임 업무 개시 시각 | NOT_RECORDED |

통상 인계의 ACHC·T1~T10·별도 독립 인수시험은 NOT_RUN(정책상 필수 아님)이며 PASS로 표시하지 않는다. 로컬 Commit·Push 훅·커밋 후 preflight, 원격 CI, DEV-017 workflow_dispatch, 게임 자동 테스트·Godot 로드·GUI/플레이·빌드·성능·백업/복구 시험은 NOT_RUN이다. 기존 수용 결과를 재검증하거나 Stage 완료를 판단하는 작업이 아니다.

Owner의 Git 제출·조건부 병합 승인은 확인됐다. 남은 수행은 실제 Commit·게시·PR·원격 CI·병합과 main 확인, 후임 직접 회신에 따른 두 실제 시각의 후속 기록이다. 제출 head·PR·CI·merge SHA와 실제 반영 상태는 PR에 후속 연결하며, 이 문서의 제출 전 NOT_RUN/PENDING을 현재 원격 상태로 오인하지 않는다. F-12의 NO_BACKUP_REPORTED / RESTORE_NOT_RUN / NOT_SCHEDULED는 기존 Owner 결정대로 유지하며 이번 등록의 추가 차단 조건으로 만들지 않는다. 게임·운영 명세 변경은 필요 없다.

Agent-ID: AGT-INF-0002
Task-ID: INF-015
