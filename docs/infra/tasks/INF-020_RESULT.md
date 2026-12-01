# INF-020 — 직원·인사관리 후임 등록 검증 및 제출 준비

- 담당: Infrastructure / AGT-INF-0002 / 2026-12-01 Asia/Seoul.
- [전환 근거·권한](INF-020_EMPLOYEE_PLANNING_SUCCESSION.md) / [등록부](../agents/registry.json).
- 제출 기준 main: `99eb6f43d18a42f6dd5007f3ad6be2352a5f8786`. 최초 준비 기준은 `54d28e09759bfff8d7bfd716d0131af995e1540c`.
- 기준 registry blob: `991a391960f506374b0daaf980016a1ca9b7b974`.
- 제출 브랜치: `codex/INF-020-employee-planning-succession-submit`.
- 상태: LOCAL_PREPARATION_VERIFIED / OWNER_COMMIT_PUSH_PR_APPROVED / OWNER_MERGE_APPROVED_IF_CHECKS_PASS / REGISTRY_RECORD_PENDING.

## 반영 내용

Owner가 AGT-PLN-0006 → AGT-PLN-0008 직원·인사관리 3→4세대 전환을 확정했다. 전임 RETIRED와 후임 ACTIVE의 효력은 모두 `2026-12-01T20:16:00+09:00`다. 전임의 기존 시작 `2026-11-30T20:32:00+09:00`와 기존 저자·승인·계보를 보존한다. 전임 version은 1→2, 후임은 1이며 predecessor는 0006이다.

0007은 INF-019의 별도 회사 상태값 후임에게 이미 배정돼 있다. Owner가 충돌 설명을 받은 뒤 0008로 정정·확정했다. 미반영 0007의 예약과 이력 보완 의무를 티켓에 연결하고 해당 행을 추정해 만들지 않는다. 0007 행 부재의 사유 및 기존 비교기의 연속 번호 조건과의 차이를 공개한다.

준비 인계서와 Owner의 후임 열람 확인을 대조했다. 실제 인수·개시 시각은 각각 NOT_RECORDED, 후임 session_kind는 UNCONFIRMED다. 공개 파일에는 비공개 원문·개인 경로·세션 식별자를 포함하지 않는다.

## 검증 기록

| 항목 | 결과 |
| --- | --- |
| 원격 기준선·중복 | API·독립 사본 fetch의 main 일치. 열린 PR 0건. 등록부 0006 ACTIVE, 0007/0008 행 없음. 미반영 0007 배정 및 Owner의 0008 지정 대조 |
| 지침·공유 작업 보존 | 최신 AGENTS·부서 운영·INF README·전환 규정 및 코드/Git/강제 규정 확인. 독립 사본에서 준비하며 공유 작업 디렉터리의 데이터 2파일 수정 보존 |
| tools/policy.py doctor | PASS. 독립 사본의 미설치 훅을 공식 install_hooks.py로 설치 후 재확인. 원격 보호·승인 진위를 인증하지 않음 |
| 등록부 구조·변경·시각 | PASS / 최초 2026-12-01T20:23:32+09:00, 최신 base 재검증 2026-12-01T20:56:40+09:00. 기준·수정안 validate 통과. root·다른 19행·기존 행 순서·전임 불변 필드 보존, 전임 6필드 및 notes/evidence 접두부·새 계보·효력·version·scope 검증. 21 ID / ACTIVE 8 / RETIRED 13 / PENDING 0 |
| 수동 전환 비교기·번호 조건 | 실제 compare 진단 REGISTRY_TRANSITION_REVIEW_REQUIRED. 별도 번호 조건 대조는 기존 자동 제안 계약의 예상 [7]과 실제 [8]이 불일치. Owner의 중복 회피·0008 지정 및 INF-019 미반영 의무를 근거에 명시. 무진단 PASS나 자동 등록 계약 충족으로 보고하지 않음 |
| 경로·메시지·티켓·링크·diff | PASS. branch_task/ticket_check/staged_check/message_check, 변경 3파일·상대 링크 7개·등록 참조 anchor·UTF-8/LF·공개정보 최소화·git diff --cached --check 확인 |
| tools/policy.py check | PASS. 최초 준비 953파일, 최신 base 재검증 969파일 / GDScript 71개. 결과 기록 보완 후 최종 diff·경로 재확인 |
| 원격 policy·department-policy·provenance | NOT_RUN — PR 미생성 |

기준 main의 검사기를 그대로 사용한다. bootstrap에 승인된 기존 null 시각 허용 목록, root와 다른 19행·전임 불변 필드·이력 접두부·새 행 계보·효력을 검증한다. 비교기의 수동 전환·연속 번호·PENDING 전제는 구조 검증과 분리한다. 필수 검사 우회·REPORT_ONLY의 ENFORCE 전환·자기 승인 인증은 수행하지 않는다.

수정 등록부 blob은 `9a124209ec540c3afa8ed300d4aa8ddc52a31a38`이다. 원격 필수 CI는 제출 전이므로 미실행이며, 위 비교 진단을 원격 CI 성공으로 표시하지 않는다. 기존 자동 비교기 및 미반영 ID 예약 처리의 도구 계약은 별도 미결 상태로 보존한다.

## 남은 동작

로컬 검증안과 구체적 Git 동작 요청에 대해 2026-12-01 Owner가 현재 INF 대화에서 main 병합까지 승인했다. 대상은 위 3파일, INF-020의 Commit·일반 Push/API 게시·PR 생성 및 필수 CI·전환 정합성 확인 후 main squash 병합이다. 이 문서 작성 시 실행은 NOT_RUN, head·PR·merge SHA는 NOT_CREATED이며 실제 제출·검사·병합 결과는 PR의 후속 기록을 따른다. 완료된 INF-017·018 및 PLN-040 권한을 재사용하지 않는다.

승인 후 main이 PLN-041로 진전해 최신 base의 새 제출 브랜치에 승인된 3파일만 옮겼다. 기존 등록부 blob·검사 도구·정책이 동일하고 기획 31경로의 변경을 보존함을 확인했다. 원격 main은 protected=true, 필수 policy·department-policy가 조회됐으며 상세 protection API는 연결 권한 제한(403)으로 NOT_VERIFIED다. 설정 변경이나 우회는 수행하지 않는다.

로컬 Commit/Push 훅·커밋 후 preflight, DEV-017 workflow_dispatch, 독립 ACHC, 게임 자동 테스트·Godot 로드·플레이·GUI·빌드·백업/복구는 NOT_RUN이다. T1~T10은 통상 인계 정책상 NOT_RUN. F12-03의 NO_BACKUP_REPORTED / RESTORE_NOT_RUN / NOT_SCHEDULED를 유지한다. 실제 업무 인수·개시 시각의 기록 보완을 재인수 심사로 만들지 않는다. 게임 명세 변경 필요 없음.

Agent-ID: AGT-INF-0002
Task-ID: INF-020
