# PM-027 — MVP 이후 디자인 재선정 준비

- 담당 HQ / AGT-PM-0002 / 2026-11-29 KST.
- 상태 OWNER_GIT_MERGE_AND_DISPATCH_AUTHORIZED / OWNER_DIRECTION_DECIDED / NEW_CONCEPT_NOT_SELECTED.
- 기준 main `28a7c84f05233b153a12dc344e34e9a4126de063`.
- 로컬 브랜치 `codex/PM-027-post-mvp-design-reset`.
- 선행: MVP 최종 인수·패키지 전달 완료, Owner의 디오라마 방향 폐기·신규 시안 선택 지시.

## 범위와 권한

이번 Owner 지시에 따라 HQ가 디자인 방향 변경의 적용 범위와 부서별 준비 요청안을 작성한다. [결정·착수안](../PM-027_POST_MVP_DESIGN_RESET_BRIEF.md)의 OD-PM027-01은 이미 내려진 Owner 결정의 기록이며 3안 비교/적용 순서는 HQ 제안이다.

Owner가 HQ 대화에서 다음과 같이 후속 지시했다.

> PM-027 디자인 재선정 착수안과 부서별 요청안을 원격 저장소에 PR로 생성해주세요. 커밋·푸시·PR 생성과 main 병합을 승인합니다. 병합 후 디자인·개발·기획 에이전트 세션에 요청서를 전달하여 후속 작업을 진행할 수 있도록 해주세요.

대상 저장소는 wisberry2022/MetroManager, 작업 브랜치는 위 PM-027, base는 main이다. 이번 승인으로 HQ 문서의 Commit·일반 Push·PR과 policy/department-policy 성공 후 squash main 병합, 병합본을 기준으로 한 세 부서 세션 요청 전달을 수행한다. 효력은 이번 제출·병합·전달 완료까지다. main 직접 쓰기·force push·제품/타 부서/정책/CI 수정·공개 배포·타 부서 포괄 Git 위임은 포함하지 않는다.

산출물은 HQ 결정·착수안, [부서 요청서](../requests/PM-027_DESIGN_RESET_DEPARTMENT_REQUESTS.md), HQ README 진입점, 본 티켓·결과·REPORT_ONLY 출처다. 과거 산출물과 MVP 수용을 보존한다. PM-026 권한을 재사용한 것이 아니라 이번 직접 승인을 근거로 한다.

## 수용 기준

1. 디오라마 방향 폐기와 MVP 기능 인수를 구분하고 과거 증거를 보존한다.
2. 신규 시안 비교 조건·Owner 선택·상세 설계·대표 화면 실제 적용·후속 검수를 구체화한다.
3. Design/DEV/Planning/HQ의 역할과 실제 준비·미수행을 구분한다.
4. 새 디자인에 기존 GUI 수용을 자동 승계하지 않고 실제 변경 영향만 검수한다.
5. 원격 최신 SHA·상대 링크·문서 범위를 확인하고 NOT_RUN을 명시한다.

[검증 결과](PM-027_RESULT.md).
