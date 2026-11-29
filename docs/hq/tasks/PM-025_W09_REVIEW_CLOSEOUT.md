# PM-025 — W09 검수 취합·사용성 이월·지원 범위 권고

- 담당 HQ / AGT-PM-0002 / 2026-11-29 KST.
- 상태 REVIEW / OWNER_GIT_AND_MERGE_AUTHORIZED. 제품/MVP 최종 인수는 별도.
- 기준 main 1f48c3bc287efe9ac50c7b56ca3e417f7a9d9aa5.
- 브랜치 codex/PM-025-w09-review-closeout, 대상 wisberry2022/MetroManager, PR base main.
- 선행: Stage1~3 수용, PR #205·#208 및 DEV/Design/Planning 후속 결과, Owner의 내부 사용성 이월 결정.

## Owner 직접 승인과 권한

Owner가 HQ 대화에서 다음과 같이 지시했다.

> 내부 사용성 검토 이월 결정과 최신 검수 결과를 HQ 문서 및 Issue #92에 반영하고, 현재 MVP의 지원 환경·폰트 범위 권고안을 정리해 PR을 생성해주세요. 기존 수용 상태는 유지하고, 해당 작업의 커밋·푸시·PR 생성, main 머지를 승인합니다.

이 지시로 해당 HQ 문서의 작성·Commit·Push·PR·필수 CI 확인 후 squash main 병합, #92 댓글/현재 본문 반영을 수행한다. 효력은 이번 작업 완료까지다. force push·main 직접 쓰기·제품/다른 부서 파일·정책/CI 수정·공개 배포는 범위 밖이다.

[공식 결정 연결](https://github.com/wisberry2022/MetroManager/issues/92#issuecomment-7254800267). OD-PM025-01은 이미 내려진 사용성 이월의 기록 ID다. REC-PM025-01·02는 지원 권고이며 Git 병합 승인으로 최종 지원 규격·DEV-028 DONE·MVP 인수를 선취하지 않는다.

## 범위·산출물

- HQ README, PM-024 W09 계획/부서 요청과 Stage3 최종 증거표 진입점에 현행 상태를 연결.
- PM-025 결정·지원 권고, W09 현재 R01~10·E01~07 증거·잔여표.
- 본 티켓, PM-025 결과/REPORT_ONLY 출처.
- #92 최신 댓글·본문 요약, 원 최초 요청과 과거 판정은 보존. #92 OPEN 유지.
- 게임 규칙/코드·검사·부서 원본/등록부 수정0. 기존 공유 사본의 데이터2개 변경 보존.

## 수용 기준·검증

- 사용성 OWNER_DEFERRED / NOT_RUN과 현재 비차단, 프로토타입 준비 후 재계획을 구분.
- 이름 적용·자동/빌드·성능·Design/Planning 범위를 각각 고정 SHA·해시로 연결.
- 원시 QUERY·실행별 보고키·과거 실패/제외·C01~05 및 백업 이월 유지.
- 권고안에서 실측과 미검증 지원 범위를 구분, 새 폰트/아트 의무 없음.
- policy.py doctor/check, diff/링크/표·HQ 경로/보존 검사, commit 후 fetch/preflight, 제출 head의 policy·department-policy 확인.
- 병합 후 PR/main/실제 파일·tree와 Issue 게시를 재조회. 이번 HQ 게임 자동·로드·플레이/GUI·빌드·성능·사용성·복구는 각각 NOT_RUN.

[검증 결과](PM-025_RESULT.md), [결정·권고](../PM-025_W09_REVIEW_AND_SUPPORT_RECOMMENDATION.md), [증거표](../W09_FINAL_EVIDENCE_MATRIX.md).
