# PM-023 — HQ 현재 문서·Stage 3 최종 증거표 갱신

- 담당: HQ / AGT-PM-0002 / 2026-11-29 KST.
- 상태: **OWNER_SUBMISSION_APPROVED / REVIEW / MAIN_MERGE_PENDING**.
- 저장소: wisberry2022/MetroManager. base `7ca1f3c5beb40cddcd43b0e9b9596667737d7a20`.
- 별도 로컬 브랜치: `codex/PM-023-stage3-evidence`. 공유 checkout의 기존 데이터2개를 보존한다.

## 요청과 적용 범위

Owner 현재 요청:

> PM에이전트. 그럼 HQ 문서/최종 증거표를 갱신해주세요

선행 [Owner 결정](https://github.com/wisberry2022/MetroManager/issues/185#issuecomment-7248753844): DI-03 제품 수용·#185 종료, DEV-027 전체 DONE·S3-12 최종 인수. 해당 결정은 이미 확정됐으며 이 문서의 검토/게시 여부와 별개다. [HQ 공식 후속](https://github.com/wisberry2022/MetroManager/issues/186#issuecomment-7248776940)을 입력으로 사용한다.

최초 요청에서는 로컬 문서 갱신까지 수행했으며, 다음 Owner 추가 승인으로 PM-023 원격 제출 범위를 확정했다. PM-022의 과거 Git 권한을 전용하지 않는다.

### Owner 제출 승인 — 2026-11-29

> PM 에이전트. 갱신한 HQ 문서와 최종 증거표를 원격 저장소에 PR로 생성해주세요. PM-023의 커밋·푸시·PR 생성을 승인합니다.

- 원문 위치: 본 HQ/Owner 대화의 PM-023 로컬 완료 보고 다음 사용자 메시지.
- 대상: `wisberry2022/MetroManager`, `codex/PM-023-stage3-evidence`, 아래 HQ 8파일.
- 허용: 이 변경의 Commit·작업 브랜치 Push·base=main PR 생성, 제출 검사 및 같은 범위의 정합성 수정. 이번 제출 완료까지 적용하며 후속 작업의 포괄 권한이 아니다.
- main 병합·릴리스/배포, 제품/타 부서 문서·CI/정책 변경, 새 게임 테스트/GUI·재현 runner·F-08 실행/규격 확정, 다른 채팅 발송은 포함하지 않는다.
- GitHub API 제출 시 최신 main/작업 head·부모 1개·8경로·출처 blob을 대조하고 `expected_sha`와 `force=false`를 사용한다. 로컬 훅이 API에서 실행된 것으로 표시하지 않는다. 필수 CI와 최종 게시 SHA는 PR에서 확인한다.

## 변경 파일

1. `docs/hq/PM-020_STAGE3_EXECUTION_PLAN.md` — 현재 S3 상태·순서·잔여.
2. `docs/hq/STAGE3_S3_12_ACCEPTANCE_SCOPE.md` — 최종 수용·DI-03 E09~11/D01·이관.
3. `docs/hq/STAGE3_FINAL_EVIDENCE_MATRIX.md` — AC10/VP2/MUST11·SHA·CI·G01~07.
4. `docs/hq/README.md` — 현재 진입점.
5. `docs/hq/requests/PM-022_DI03_DEPARTMENT_REQUESTS.md` — 완료 표기와 원 요청 보존.
6. `docs/hq/tasks/PM-023_STAGE3_EVIDENCE_UPDATE.md` — 본 범위.
7. `docs/hq/tasks/PM-023_RESULT.md` — 검사·한계·잔여.
8. `docs/hq/tasks/PM-023_PROVENANCE.json` — 변경 출처/바이트 식별, REPORT_ONLY.

## 수용 기준

- DEV-027·DI-03·S3-12의 기존 Owner 결정을 대기로 되돌리지 않는다.
- AC-01~10·VP-01/02·11 MUST의 모든 행에 실제 근거/범위/차이를 연결한다.
- 원 실행/시험 SHA·fixture/자동/실제 GUI·독립 실행/심사를 구별하고 과거 한계를 보존한다.
- G01의 기존 VP 증거 연결 차이, G02 F-08 실제 적용 처분, G07 S3-11 최종 결정과 비차단 이월을 구분한다.
- Markdown/참조/상대 링크·고정 Git 경로·UTF-8/LF·변경 경로·출처 blob 및 정책 검사를 확인한다. 게임 자동/로드/GUI/빌드는 NOT_RUN.

게임 명세 변경 요구 NONE. 계획·상위 인수 문서의 정합성 갱신이며 Stage 3/전체 MVP DONE 결정은 아니다.
