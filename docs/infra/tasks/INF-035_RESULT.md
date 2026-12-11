# INF-035 — 지역·부서 관리 전환 검증 기록

- 담당: Infrastructure / AGT-INF-0002 / 2026-12-10 Asia/Seoul.
- 상태: OWNER_SUBMISSION_AND_MAIN_MERGE_APPROVED / LOCAL_VALIDATION_PASS / REGISTRY_RECORD_PENDING.
- 기준 main: `49e666c61547aaef85993f4623302c7ea4541270` / registry blob: `80bdb58965de1942ed484fd569828b91b50d462e`.
- 브랜치: `codex/INF-035-planning-successions`.
- [지역 전환](INF-035_PLANNING_SUCCESSIONS.md#owner-transfer-region) / [부서 전환](INF-035_PLANNING_SUCCESSIONS.md#owner-transfer-dpt) / [등록부](../agents/registry.json).

Owner의 이번 전환·ID/효력 지정·main 반영 위임에 따라 **0024→0026(지역10세대), 0025→0027(부서7세대)**, 공통 효력 **2026-12-10T21:31:28+09:00**을 지정한다. 기존 최초 활성화 2026-12-10T19:22:13+09:00와 다른36행/root/순서를 보존한다. 최종40행 / ACTIVE9 / RETIRED31 / PENDING0이다.

등록부 변경 blob: `28aa023d95f37d5b5be9d8c2dfffaac47c6233d1`. 2026-12-11 20:31 KST 재조회에서도 기준 main·열린 PR0·동명 원격 브랜치 없음이 유지됐다. 12월 10일 지정한 전환 효력은 제출·병합 시각으로 바꾸지 않는다.

## 근거와 한계

- [PR #298](https://github.com/wisberry2022/MetroManager/pull/298) / PLN-072 MERGED: head `bec8ca18aa5a21b70f646164bfeeabead13adbe2`, merge `49e666c61547aaef85993f4623302c7ea4541270`. RIF-07 신규120건·누적597건, 기대326건은 제품 PASS가 아니다. 신규 기대24건 NOT_RUN, 선행 미결 세칙 OPEN.
- [PR #296](https://github.com/wisberry2022/MetroManager/pull/296) / PLN-071 MERGED: head `95a4abffff5e68fe8cdd1bcb34f46523bd2c8251`, merge `2519917ab112e6966c980950ca48cd03e1e2e5b3`. DPT-05 신규75건·누적379건, 기대48건 NOT_RUN. 관련4항목 PARTIAL_OPEN·표준 하위 팀23종 미승인 보존.

두 제한 인계 원본과 후임 열람 회신을 직접 읽었다. 지역은 후속 배정 확인 대기, 부서는 별도 Owner 지시에 따라 DPT-06 기획을 시작했다. 양쪽 후임의 최신 원격·승인 정본 직접 대조 완료는 NOT_VERIFIED다. 정확한 실제 인수 확인·업무 개시 시각 NOT_RECORDED, 새 ID·효력 최종 회신 NOT_VERIFIED를 보존한다. 이 미확인은 추가 인수 승인 게이트가 아니며 등록 완료로 PASS로 바꾸지 않는다. 준비본의 이전 미확정 문구와 이번 결정은 별개다.

## 검사

| 항목 | 결과 |
| --- | --- |
| main·중복·티켓·브랜치 | 기준 main·registry, 열린 PR0, INF-035 티켓/동명 원격 브랜치 없음. 접근 가능한 인계·배정에 충돌 미발견 |
| doctor | PASS — 로컬 훅·도구 확인; 원격 보호·신원 인증 아님 |
| 구조·계보·효력·36행/root 보존·경로·텍스트·링크 | PASS — 기준/변경본 validate, 전임6필드/version+1, 두 계보·scope별 ACTIVE1·효력, 다른36행/root/순서, 상대 링크14개·UTF-8/LF·branch/task/title/path·diff 확인 |
| policy.py check | PASS — worktree files=1340 / GDScript=83. 공유 가상환경 Python으로 실행 |
| registry compare | REGISTRY_TRANSITION_REVIEW_REQUIRED — 첫 수동 전환에서 중단. 두 전환 의미·시각·보존은 별도 확인하며 뒤의 신규 ACTIVE 진단까지 실행했다고 보고하지 않음 |
| Commit·API Push·PR·원격 필수 CI·main 병합 | 작성 시 NOT_RUN — 이번 승인 범위 실행 후 PR/head/CI/merge 연결 |
| 로컬 commit 훅·preflight | NOT_RUN — API 제출은 SHA·부모·경로·tree·필수 원격 CI 별도 확인 |

원격 main protected=true, 필수 policy·department-policy / enforcement_level=everyone 확인. strict·독립 리뷰·관리자 우회 등 상세 설정 전체는 NOT_VERIFIED다. 제출·병합 전 최신 main과 정확한 head의 검사·리뷰·병합 가능 상태를 다시 확인한다.

ACHC NOT_ASSESSED / T1~T10 NOT_RUN(통상 인계 생략). 원본·비공개 대화·개인 경로·상세 세션 평가는 제한 보관한다. REPORT_ONLY 및 identity_authenticated=false / approval_authenticated=false / enforcement_enabled=false 유지. lifecycle/append-only·DEV-017 운영시험·ENFORCE 미결은 변경하지 않는다. F-12 NO_BACKUP_REPORTED / RESTORE_NOT_RUN / NOT_SCHEDULED 유지. 게임 자동 시험·Godot 로드·플레이·GUI·빌드·DEV-017 운영시험·백업·복구 NOT_RUN.

게임 명세·일반 정책 변경은 필요하지 않다. 실제 main 네 행·효력·merge SHA 확인 후 PR 완료 기록에 REGISTRY_RECORDED를 연결한다.

Agent-ID: AGT-INF-0002
Task-ID: INF-035
