# PM-027 — MVP 이후 디자인 재선정과 5단계 실행 범위

- 담당 HQ / AGT-PM-0002 / 2026-11-29 KST.
- 상태 OWNER_GIT_MERGE_AND_DISPATCH_AUTHORIZED / OWNER_DIRECTION_DECIDED / NEW_CONCEPT_NOT_SELECTED.
- 기준 main `28a7c84f05233b153a12dc344e34e9a4126de063`.
- 최초 브랜치 `codex/PM-027-post-mvp-design-reset`; 현재 개정 브랜치 `codex/PM-027-design-system-execution`.
- 현재 개정 기준 main `23cc8136a34bcd1a985eaf91e28f5f99db9bfc7b` / OWNER_REVISION_GIT_MERGE_AND_DISPATCH_AUTHORIZED. 아래 최초 승인·로컬 검토는 역사이며 최신 권한은 마지막 절을 따른다.
- 선행: MVP 최종 인수·패키지 전달 완료, Owner의 디오라마 방향 폐기·신규 시안 선택 지시.

## 최초 제출 범위와 권한 — PR #217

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

## 2026-11-30 후속 범위 추가 — 로컬 개정

Owner는 HQ 대화에서 이번 단계에 다음 작업을 추가하도록 지시했다.

1. 디자인 시안 결정.
2. 결정된 시안을 바탕으로 버튼·컴포넌트·폰트·폰트 크기 등의 공통 요소 정의.
3. 정의된 요소를 바탕으로 디자인 시스템 구축.
4. MetroManager의 공통 디자인 컴포넌트 개발.
5. 개발한 컴포넌트를 실제 MetroManager MVP에 적용.

HQ는 착수안 §4의 DR-01~05와 요청서 §6에 단계별 산출물·담당·완료 조건을 반영한다. 단계 추가는 OWNER_REQUESTED이며 구체적 시안·토큰 값·개발 구조는 미확정이다. 최신 원격 확인 main `23cc8136a34bcd1a985eaf91e28f5f99db9bfc7b`와 PR #217 이후 차이를 확인했고, 추가분은 기획14파일뿐으로 본 HQ/제품 원본 변화가 없다.

이 개정은 HQ 문서3개의 로컬 변경이다. PR #217의 기존 제출·병합·세션 전달은 완료 이력으로 보존하며 당시 권한의 종료 조건을 바꾸지 않는다. 이번 로컬 개정을 원격 반영이나 새 세션 발송 완료로 표시하지 않는다. 기존 PM-027_RESULT·PROVENANCE는 PR #217 당시 검증/출처이며 이번 개정본의 검증을 대신하지 않는다.

검증·상태: 문서 변경·정적 대조 작업이며 제품·타 부서 원본 변경 없음. 새로운 게임 자동 검사·프로젝트 로드·플레이·제품 독립 GUI·빌드·성능·사람 사용성은 각각 NOT_RUN. 게임 명세 변경 필요 NONE.

- `.venv/Scripts/python.exe tools/policy.py doctor`: PASS. 로컬 훅/도구 확인이며 원격 보호 확인을 대신하지 않음.
- `.venv/Scripts/python.exe tools/policy.py check`: PASS, worktree files=913 / GDScript=71.
- `git diff --check`, 변경3파일의 UTF-8/LF·상대 링크20개 대상·DR-01~05 존재 정적 확인: PASS.
- 공용 main의 기존 DATA JSON2개 미커밋 변경 보존. 이번 Commit·Push·PR·병합 및 추가 세션 발송: NOT_RUN.

## 2026-11-30 개정 제출·병합·부서 전달 승인

Owner의 HQ 대화 원문:

> PM 에이전트. 이번 5단계 실행 범위를 반영한 PM-027 개정안을 원격 저장소에 PR로 생성해주세요. 커밋·푸시·PR 생성과 main 병합을 승인합니다. 병합 후 디자인·개발·기획 에이전트 세션에 갱신된 요청서를 전달해주세요.

- 대상: wisberry2022/MetroManager / PM-027 / `codex/PM-027-design-system-execution` → `main`.
- 허용: HQ 개정안·요청서·README·본 티켓·결과·REPORT_ONLY 출처의 Commit·일반 Push·PR, 필수 `policy`·`department-policy` 성공 후 squash 병합, 병합 SHA로 세 부서 기존 세션에 갱신 요청 전달.
- 효력: 이번 개정의 제출·병합·전달 완료까지. 과거 PR #217 권한의 자동 연장이 아니라 이번 직접 승인을 사용한다.
- 범위: DR-01 시안 결정, DR-02 공통 요소 정의, DR-03 디자인 시스템, DR-04 공통 컴포넌트 구현, DR-05 실제 MVP 적용·검수의 산출물·담당·완료 조건. 구체 디자인 선택·토큰 수치·개발 구조는 이 HQ 문서에서 확정하지 않는다.
- 경계: main 직접 수정·force push·제품/타 부서/정책/CI 변경·공개 Release·타 부서 포괄 Git 권한은 포함하지 않는다. 기존 MVP 인수·#92 종료·사람 사용성 이월은 유지한다.
- 인수 기준: Design 규격과 실행되는 Godot 컴포넌트를 구분하고 같은 이름/버전으로 연결. S01·P07의 공통 구현을 먼저 적용한 뒤 합의된 나머지 MVP 화면으로 확장. 구현·제품 검수와 이번 HQ 문서 게시 완료를 구분한다.
- 산출물·검증: [결과서 개정 절](PM-027_RESULT.md#2026-11-30-5단계-실행-범위-개정). 최초 로컬 3파일/NOT_RUN 기록은 당시 상태이며 현재 원격 반영·병합·발송 결과는 이번 PR의 HQ 완료 댓글로 연결한다.
