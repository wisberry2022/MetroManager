# PM-023 결과 — HQ 현재 문서·최종 증거표

- HQ / AGT-PM-0002 / 2026-11-29 KST. base `7ca1f3c5beb40cddcd43b0e9b9596667737d7a20`.
- 상태: **REVIEW / OWNER_SUBMISSION_APPROVED / MAIN_MERGE_PENDING**. 제품 상태는 **DI03_OWNER_ACCEPTED / DEV027_DONE / S3_12_OWNER_ACCEPTED**.
- [작업 범위](PM-023_STAGE3_EVIDENCE_UPDATE.md), [최종 증거표](../STAGE3_FINAL_EVIDENCE_MATRIX.md).

## 변경과 결론

HQ 8파일에서 현재 수용 결정·S3 인수표·진입점·완료된 요청을 갱신하고 AC10/VP2/MUST11 대응 및 실행별 증거 M01~14를 작성했다. 기존 PM-022 결과/기획/DEV/Design 원판정은 보존했다. [Owner 결정](https://github.com/wisberry2022/MetroManager/issues/185#issuecomment-7248753844)의 완료 효력을 유지한다.

새로 분리한 G01은 **두 VP의 같은 명령·효력시각에 대한 최종 상태/원장/보고 재현 비교와 VP-02 별도 탈락→다른 사업 접근의 실제 증거 식별**이다. 기존 자동 단언·자연 경로 수용은 확보돼 있으나 이 최종 대응을 일괄 완료로 표시할 근거는 확인되지 않았다. 기존 원본에서 정확한 실행/비교 결과를 먼저 찾고, 없을 때만 최소 보완/적용 시점 처분을 제시한다. 새 게임 결함·DEV-027 재개방·전면 GUI 재실행 요구가 아니다.

G02 F-08 적용 처분과 G07 Stage 3 최종 결정은 별도. C01~05와 #139 백업/복구 이월은 비차단 관리로 보존한다. 전체 MVP 최종 수용·W09/export/FPS·최종 사용성은 완료로 선언하지 않는다.

## 검증

- 초기 shared checkout 및 별도 HQ worktree의 `tools/policy.py doctor`: PASS. 원격 보호/승인 인증은 아님.
- `tools/policy.py check`: **PASS**, worktree 836파일·GDScript 70개. 공유 checkout의 `.venv/Scripts/python.exe`로 별도 HQ worktree에서 실행했다. 이 검사는 게임 플레이/제품 자동검사와 다르다.
- `git diff --check`: **PASS**. 문서 정적 대조: HQ 8파일, UTF-8/LF, 상대 링크의 대상 경로, 고정 SHA의 Git 경로, 참조 정의와 표 열 수, AC10/VP2/MUST11/M14/G7 및 출처 manifest 7개 old/new blob **PASS**. manifest는 REPORT_ONLY이며 신원/승인 인증이 아니다.
- C01~05 원 관측 한계·E01~08 증거 행·기존 참조 정의·PM-022 착수 요청 본문 보존 **PASS**. 초기/최종 원격 main은 모두 `7ca1f3c5beb40cddcd43b0e9b9596667737d7a20`이다. 고정 Git 경로와 상대 파일의 존재 검사는 모든 외부 웹 URL·앵커의 실시간 가용성 검사와 구분한다.
- 새 게임 자동검사, Godot 프로젝트 로드, 실제 GUI/플레이, 독립 GUI, 빌드/export/성능, 백업 복구: **NOT_RUN**.
- 비공개 원본 전체 재해시·물리 환경/실행 주체 신원 재인증: **NOT_VERIFIED**.
- 최초 로컬 완료 때 원격 작업은 NOT_PERFORMED였으며, 후속 Owner 승인으로 PM-023 Commit·Push·PR 제출을 진행한다. 이 파일은 제출 전 검증 기록이다. 실제 게시 head·8경로·부모 1개·main 포함 여부 및 새 PR의 필수 CI 결과는 해당 PR 본문에 연결한다. API 제출의 로컬 훅/preflight 실행은 NOT_RUN이며 원격 SHA·부모·경로 대조와 필수 CI를 적용한다. 기존 PR189~191 CI를 이번 PM-023 CI로 재사용하지 않는다.
- main 병합·Issue 변경·다른 채팅 메시지: 이번 PM-023 **NOT_PERFORMED**. main 병합은 별도 Owner 결정 대상이다.
- 제출 시 원격 `main.protected=true`를 확인했다. 보호 규칙 상세 API는 연결 권한 제한으로 403이므로 strict·관리자 강제·필수 검사 설정의 현재 세부 값은 **NOT_VERIFIED**다. 이를 우회/변경하지 않으며 실제 PR의 `policy`·`department-policy` 결과를 별도로 확인한다.
- 게임 명세 변경 필요: **NONE**.
