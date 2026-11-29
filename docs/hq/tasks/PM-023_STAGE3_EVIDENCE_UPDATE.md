# PM-023 후속 — Stage 3 최종 인수용 HQ 문서 동기화

- 담당: HQ / AGT-PM-0002 / 2026-11-29 KST.
- 상태: **REVIEW / OWNER_COMMIT_PUSH_PR_MERGE_APPROVED / S3_11_OWNER_DECISION_PENDING**.
- base: `9e1eafd4ff430b7076d26da87af58635f8ba9daa`. 별도 작업 브랜치: `codex/PM-023-stage3-final-acceptance`.
- 입력: [#186 최신 본문](https://github.com/wisberry2022/MetroManager/issues/186), [OD-PM023-01~03](https://github.com/wisberry2022/MetroManager/issues/186#issuecomment-7249906985), [후속 실행 결과](https://github.com/wisberry2022/MetroManager/issues/186#issuecomment-7250190238), [#97 공식 Design 판정](https://github.com/wisberry2022/MetroManager/issues/97#issuecomment-7250273323), [#92 이름 공급](https://github.com/wisberry2022/MetroManager/issues/92#issuecomment-7250256914). PR #192 최초 제출/병합은 완료 이력이다.

## 이번 Owner 승인과 정확한 범위

> PM 에이전트. Issue #186의 최신 취합 결과를 HQ 문서와 최종 증거표에 반영하여 Stage3 최종 인수용 PR을 생성해주세요. 기존 수용 상태와 승인된 이월·제품 적용 시점은 유지해주세요. 해당 작업의 커밋·푸시·PR 생성, PR 머지 병합을 승인합니다.

- 원문 위치: 2026-11-29 본 HQ/Owner 대화, #186 추가 점검·본문 갱신 완료 보고 다음 사용자 메시지.
- 대상: wisberry2022/MetroManager, 위 PM-023 작업 브랜치, 아래 기존 HQ 8파일의 후속 문서 갱신. 승인된 정합성 수정·검증과 이 PR의 Commit/Push/생성 및 필수 CI 통과 후 main squash 병합까지 적용한다.
- 파일: PM-020 실행표, S3-12 범위, 최종 증거표, HQ README, PM-022 완료 요청 진입점, PM-023 티켓·결과·출처 JSON. 모두 `docs/hq/` 안이다.
- 기존 Stage 2/DI-03/DEV-027/S3-12 수용, C01~05 원판정, #139 승인 이월을 유지한다. G01 승인 방식의 실제 A/B 결과와 F01/F03 담당·시점/완료 범위를 연결한다. 과거 기획/부서 원판정·실행 SHA는 보존한다.
- 제품·기획/Design/INF 원본·CI/정책 수정, 타 부서 새 실행/Git 권한, 전체 GUI 재실행, 배포·릴리스, Stage 3/전체 MVP DONE과 Issue 종료·다른 채팅 발송은 포함하지 않는다.
- API 제출은 최신 main·작업 ref·단일 부모·8경로·원본/제출 blob을 대조하고 expected_sha·force=false를 사용한다. 실제 head의 policy·department-policy SUCCESS를 확인한 뒤 expected_head_sha를 지정해 squash 병합한다. API가 로컬 훅을 실행했다고 기록하지 않는다.

## 이번 수용·검증 기준

1. G01-A 국소 GUI와 G01-B 자동 비교, 기존 자연 실행의 관측 범위/해시를 분리해 S3-09/11에 연결한다.
2. F03 이름 콘텐츠 승인·공개 공급·Design 정적 PASS를 유지하고 실제 제품은 Stage 3 이후·MVP 최종 인수 전으로 기록한다. F01 최종 규격/폰트는 W09 준비~MVP 최종 인수 전이다.
3. #92/#104/#139 및 POST-MVP PLN-025의 후속 담당·시점과 Stage 3 비차단 경계를 명시한다.
4. HQ 문서·상대/참조 링크·표 열·변경 경로·UTF-8/LF·출처 blob 및 정책 검사, 실제 PR 필수 CI·병합 tree를 확인한다. 이번 게임 자동/로드/GUI/빌드 NOT_RUN, 명세 변경 필요 NONE.
5. G06 문서 반영과 G07 Owner Stage 3 최종 수용을 구분한다. 병합 승인은 이번 문서 반영 승인이다.

## 최초 PM-023 승인·제출 기록 — 당시 상태 보존

PR #192의 최초 8파일 제출은 병합 `ea44df546f59bf51cf5363290ff2f00b33cd36b9`로 완료됐다. 아래 당시 제출 제한/병합 대기는 이번 후속 승인을 취소하는 조건이 아니다.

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
