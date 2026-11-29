# PM-024 — Stage 3 종료 반영 및 W09 실행 계획

- 담당: HQ / AGT-PM-0002 / 2026-11-29 KST.
- 상태: **OWNER_DOCUMENT_WORK_AUTHORIZED / REVIEW / COMMIT_PUSH_PR_APPROVED / MERGE_NOT_AUTHORIZED**.
- 저장소: wisberry2022/MetroManager. 기준 main `6f23cb80b05fa10118d9644e1e58e0bf1d6ed144`.
- 작업 브랜치: `codex/PM-024-w09-execution-plan`, 대상 main. 유효 범위는 이번 문서 제출 완료 또는 Owner 철회까지다.

## 1. Owner 직접 지시

현재 HQ 대화에서 Owner가 다음과 같이 지시했다.

> Stage3 최종 인수 결과를 HQ 문서에 반영하고, MVP 완성을 위한 W09 실행 계획과 부서별 요청사항을 정리하여 PR을 생성해주세요. #92의 잔여 업무와 승인된 제품 적용 시점을 반영하고, 해당 작업의 커밋·푸시·PR 생성을 승인합니다.

중단 후 동일 작업의 계속 진행을 지시했으며 기존 승인은 유지된다. 이 티켓의 기록은 위 직접 지시를 문서화한 것이며 자기 선언으로 권한을 만든 것이 아니다. 문서 게시·Commit·일반 Push/API ref 갱신·PR 생성만 포함하며 **main 병합·타 부서 제품 실행/Git·릴리스/배포는 포함하지 않는다**. 이전 PM-023의 병합 승인을 재사용하지 않는다.

## 2. 목적·선행·범위

[Stage 3 최종 결정](https://github.com/wisberry2022/MetroManager/issues/186#issuecomment-7250711796)을 HQ 현재 진입점에 반영하고 [#92 후속](https://github.com/wisberry2022/MetroManager/issues/92#issuecomment-7250742036)과 승인된 F01/F03 시점, #104/#139 종료 후 보존 의무를 W09/MVP 작업과 연결한다. 게임 규칙·제품·타 부서 산출물·정책/CI는 수정하지 않는다.

| 변경 | 파일 |
| --- | --- |
| 현재 상태 동기화 | `docs/hq/README.md`, `docs/hq/PM-020_STAGE3_EXECUTION_PLAN.md`, `docs/hq/STAGE3_FINAL_EVIDENCE_MATRIX.md`, `docs/hq/STAGE3_S3_12_ACCEPTANCE_SCOPE.md` |
| 완료 요청 진입점 | `docs/hq/requests/PM-022_DI03_DEPARTMENT_REQUESTS.md`의 현재 안내만 갱신, 원 요청 이력 보존 |
| 새 종료 기록·실행 계획 | `docs/hq/PM-024_STAGE3_CLOSEOUT.md`, `docs/hq/PM-024_W09_EXECUTION_PLAN.md` |
| 부서별 요청서 | `docs/hq/requests/PM-024_W09_DEPARTMENT_REQUESTS.md` |
| 작업·검증·출처 | 본 문서, `docs/hq/tasks/PM-024_RESULT.md`, `docs/hq/tasks/PM-024_PROVENANCE.json` |

## 3. 수용 기준

- S3-11·Stage 3 DONE과 #186/#104/#139 CLOSED, #92 OPEN을 근거 링크로 반영한다. Stage 3 종료와 MVP 최종 인수는 구분한다.
- 기존 증거 M01~19, S3-12 E/N/C 원판정·시험 SHA 및 승인된 이월/적용 시점을 보존한다.
- W09 행마다 현재 상태·담당·선행·실제 완료 증거·적용 시점을 제공한다. 제품 실행/승인 대기와 문서 작성 완료를 구분한다.
- 부서 요청에는 기존 승인 재사용·실제 부족분만 상정·검수 중복 방지·사용성/성능 목표 결정 경계를 포함한다.
- HQ 경로만 변경, 정책/링크/표 검사와 실제 제출 head의 필수 CI를 확인한다. API 제출은 단일 부모·최신 base·경로/메시지·blob 일치를 확인한다.

## 4. 검증·권한 경계

결과는 [PM-024_RESULT](PM-024_RESULT.md)와 실제 PR에 기록한다. 문서·정책 검사와 게임 검증을 구분하며 미실행은 NOT_RUN이다. provenance는 REPORT_ONLY이며 실제 신원/Owner 승인 인증이 아니다. 개인 PC 원본·비공개 대화는 업로드하지 않는다.
