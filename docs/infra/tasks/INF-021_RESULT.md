# INF-021 — 직원·인사관리 후임 등록 준비 결과

- 담당: Infrastructure / AGT-INF-0002 / 2026-12-02 Asia/Seoul.
- 상태: LOCAL_PREPARATION_VERIFIED / OWNER_COMMIT_PUSH_PR_APPROVED / OWNER_MERGE_APPROVED_IF_CHECKS_PASS / REGISTRY_RECORD_PENDING.
- 기준 main: `8a9d58dedc707ba0b90033d871621a8494fec307`; registry blob: `9a124209ec540c3afa8ed300d4aa8ddc52a31a38`.
- [전환 근거·변경 3파일](INF-021_EMPLOYEE_PLANNING_SUCCESSION.md) / [등록부](../agents/registry.json).
- 제출 브랜치: `codex/INF-021-employee-planning-succession` / base: main.

Owner가 AGT-PLN-0008 → AGT-PLN-0009 직원·인사관리 4→5세대 전환을 확정했다. 전임 종료·후임 업무 개시 및 등록 효력은 모두 `2026-12-02T20:37:58+09:00`다. 전임의 기존 활성화 `2026-12-01T20:16:00+09:00`와 과거 저자·승인 이력을 보존한다. 후임의 직접 인수 확인 시각 NOT_RECORDED, 후임 직접 수행 회신 NOT_VERIFIED, session_kind UNCONFIRMED는 Owner가 확정한 업무 개시값과 구분한다.

## 검증 기록

| 항목 | 결과 |
| --- | --- |
| 원격 기준선·중복 | 최신 main·registry blob 대조, 열린 PR 0건, INF-021 티켓·브랜치 없음, 0009 미등록. Owner의 0009 지정과 별도 0007 미반영 배정 보존 |
| 지침·공유 작업 보존 | 최신 AGENTS·부서 규칙·INF README·전환 규정·코드/Git/강제 규정 확인. 공유 데이터 2파일 기존 수정 보존 |
| tools/policy.py doctor | PASS. 독립 사본의 공식 install_hooks.py 설치 후 확인. 로컬 훅·도구 점검이며 원격 보호나 승인 인증 아님 |
| 등록부 구조·차이·이력·시각 | PASS / 2026-12-02T20:47:54+09:00. 기준·수정안 validate 통과, root·다른 20행·기존 순서·전임 불변 필드·notes/evidence 접두부 보존. 6필드 변경 및 후임 계보·효력·version 확인. 수정안 22행 / ACTIVE 8 / RETIRED 14 / PENDING 0 |
| 수동 전환 비교기 | 실제 compare 진단 REGISTRY_TRANSITION_REVIEW_REQUIRED. 별도 신규 번호 조건은 PASS: base 최대 0008 → 신규 0009. 전체 비교기 무진단 PASS나 신규 ACTIVE 자동 제안 계약 통과를 의미하지 않음 |
| 변경 파일·참조·공개정보 | PASS. 예정 3파일, 신규 승인·인계 참조 anchor, UTF-8/LF·공백·개인 경로/세션 URL 미포함 확인. 공유 index·브랜치 변경 없음 |
| tools/policy.py check | PASS / worktree files=994, GDScript=71. 이후 검증 결과 문구 보완의 경로·diff·문자 형식 재확인 |
| 커밋 후 preflight | NOT_RUN — Git Data API 제출 전이며 실제 원격 head의 부모·tree·경로 검사로 별도 확인 |
| 원격 policy·department-policy·agent-provenance-report | NOT_RUN — PR 미생성 |

## 미완료·후속 동작

승인 후 원격 main SHA와 등록부 blob이 준비 기준과 동일함을 재확인했다. 원격 main protected=true, 필수 policy·department-policy를 조회했다. 상세 보호 설정 전체·개별 세션 신원/승인 인증을 검증한 것은 아니다.

수정 등록부 blob은 `00fe984563cdf51a17a496a903e9a9963d03c311`이다. 현재 main과 blob 일치를 확인한 agent_registry.py (`b4b5d297bfe07212a5aadabe0f9305148b5a74dd`)·agent_provenance.py (`4af4a8423962e3b59997c84614fd299dc4c6629b`)를 읽기 전용으로 사용했다. 승인된 bootstrap의 기존 8개 레거시 null 시각만 허용했으며 새 ACTIVE의 시각을 추정하지 않았다. 비교기는 첫 수동 전환 진단에서 중단하므로 뒤 PENDING 전제 검사를 실행 완료로 보고하지 않는다.

2026-12-02 Owner가 현재 INF 대화에서 위 3파일의 Commit·Push·PR 생성과 필수 검사·전환 정합성을 충족한 main 병합을 승인했다. 해당 INF-021 브랜치에서 일반 Push/API 게시·PR·squash 병합을 수행하며 이번 등록 완료 또는 철회까지 유효하다. 이 문서는 제출 시점의 기록으로 head·PR·merge SHA는 NOT_CREATED이며 실제 생성·CI·병합 결과는 PR 후속 기록에 연결한다. 최신 main이 진전하면 승인된 자기 변경만 새 기준에 다시 준비한다.

기존 비교기의 수동 ACTIVE/RETIRED 전환 진단은 구조 검증·Owner 결정과 분리한다. REPORT_ONLY 및 identity_authenticated=false / approval_authenticated=false / enforcement_enabled=false를 유지한다. 검사기 완화·필수 CI 우회는 허용되지 않는다.

AGT-PLN-0007의 INF-019 계보·등록 보완 의무는 별도 유지한다. F-12의 NO_BACKUP_REPORTED / RESTORE_NOT_RUN / NOT_SCHEDULED도 유지한다. DEV-017 workflow_dispatch·ACHC·T1~T10·게임 자동 테스트·Godot 로드·플레이·GUI·빌드·백업/복구는 NOT_RUN(또는 ACHC NOT_ASSESSED). 게임 명세·운영 정책 변경 필요 없음.

Agent-ID: AGT-INF-0002
Task-ID: INF-021
