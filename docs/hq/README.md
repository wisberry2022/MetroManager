# HQ 산출물

HQ의 신규 계획·일정·공유 보고서는 이 디렉터리에 둡니다. 기존 docs/governance 문서는 공통 규정 원본으로 유지합니다.

- 티켓/결과: `docs/hq/tasks/PM-NNN_TITLE.md`, `PM-NNN_RESULT.md`
- 브랜치: `codex/PM-NNN-description`
- 커밋 예: `[HQ][docs] PM-002 프로젝트 현황을 공유합니다` + 빈 줄 + 본문
- 필수: main의 AGENTS.md와 [부서별 작업 규칙](../engineering/DEPARTMENT_WORKFLOW.md)을 명시적으로 읽고, 플러그인 쓰기 시 branch를 반드시 지정합니다.
- 다른 부서·개발 소스·CI 수정은 기본 금지입니다. main에 직접 쓰지 않습니다.

## 부서 공통 검수 안내

- [GUI 검수·증거 재사용 지침](GUI_REVIEW_PROTOCOL.md) — 관련 작업 시작 시 승인/병합 상태와 자기 부서 역할을 확인합니다. 수용 증거 재사용, 영향 범위 재검수, 독립 실행·심사, Stage 2 잔여 조건을 안내합니다.
- [PM-015 제출 범위](tasks/PM-015_GUI_REVIEW_PROTOCOL.md) / [검증 결과](tasks/PM-015_RESULT.md). 기존 PM-008·PM-014 수용 기준과 개별 실행/Git 권한을 유지합니다.
- Owner가 부서별로 전달할 공통 진입점입니다. PR 게시만으로 세션 간 자동 전달이나 숙지 완료를 가정하지 않습니다.

## Windows MVP 인수 종료 · PM-028 · 2026-12-13

Owner가 **DEV-039 candidate-01을 현 상태로 최종 인수하고 이번 MVP 인수 절차를 종료했다.** 6-2 통합 성능 검증은 이번 인수에 한해 예외로 인정했다. 실행 결과는 `NOT_RUN`이다. 실제 참여자 사용성은 기존 `OWNER_DEFERRED / NOT_RUN`을 유지한다.

- [인수 빌드·화면별 적용표·잔여 사항](PM-028_MVP_ACCEPTANCE_CLOSEOUT.md) · [Owner 결정](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7663089469) · [DR-05 #227](https://github.com/wisberry2022/MetroManager/issues/227) · [통합 #222](https://github.com/wisberry2022/MetroManager/issues/222)
- [PM-028 작업과 승인 범위](tasks/PM-028_MVP_ACCEPTANCE_CLOSEOUT.md) · [검증 결과](tasks/PM-028_RESULT.md). 후속 타이틀·저장 기능과 공개 배포는 이번 인수 범위에서 제외한다.

## PM-027 디자인 재선정과 적용 이력

아래 내용은 2026-11-30 당시의 실행 계획이다. 진행 상태와 인수 결과는 위 PM-028을 따른다.

- Owner가 기존 디오라마 방향을 폐기하고 현재 MVP 기반의 신규 디자인 선택·실제 적용을 지시했다. [PM-027 착수안·OD-PM027-01](PM-027_POST_MVP_DESIGN_RESET_BRIEF.md), [디자인·개발·기획 요청서](requests/PM-027_DESIGN_RESET_DEPARTMENT_REQUESTS.md).
- 2026-11-30 개정: **시안 결정 → 공통 요소 정의 → 디자인 시스템 구축 → 공통 컴포넌트 개발 → 실제 MVP 적용·검수**의 DR-01~05를 진행한다. 같은 이름·버전으로 디자인 규격과 Godot 구현을 연결하고 S01·P07에서 먼저 적용한 뒤 나머지 MVP 화면으로 확장한다.
- 기존3안·DEV 기술 검토·Planning 의미 체크리스트를 재사용해 차이만 보완한다. [갱신 요청서 §6](requests/PM-027_DESIGN_RESET_DEPARTMENT_REQUESTS.md#6-2026-11-30-추가-요청안--디자인-시스템과-공통-컴포넌트)의 부서별 산출물·의존성을 따른다. 방향 선택은 Owner, 구체 시각 규격은 Design, 구현은 DEV 소관이다.
- 기존 디오라마 자료는 이력으로 보존하며 새 시안의 기본값으로 사용하지 않는다. 기존 MVP 최종 인수·전달·#92 종료·사용성/보관 이월은 아래 PM-026 상태를 유지한다.
- [PM-027 작업·이번 Git/세션 전달 승인](tasks/PM-027_POST_MVP_DESIGN_RESET.md), [검증 결과](tasks/PM-027_RESULT.md). 문서 게시와 실제 발송/수신·시안 선택·제품 검수를 구분한다.

## 기존 MVP 인수·전달 이력 — PM-026 / 2026-11-29

- **MVP_OWNER_FINAL_ACCEPTED / SUPPORT_SPEC_OWNER_ADOPTED / OWNER_PLAY_PACKAGE_DELIVERED**. [MVP 최종 인수·패키지·이슈 종료 기록](PM-026_MVP_FINAL_ACCEPTANCE_AND_DELIVERY.md). Owner가 REC-PM025-01·02를 전부 채택하고 MVP를 최종 인수했다.
- [W09 최종 증거표](W09_FINAL_EVIDENCE_MATRIX.md): 이름 적용·자동/성능·Design/Planning·E08 패키지·R09 인수를 연결한다. [채택된 지원 권고와 과거 이력](PM-025_W09_REVIEW_AND_SUPPORT_RECOMMENDATION.md), [W09 계획](PM-024_W09_EXECUTION_PLAN.md), [부서별 현재 범위](requests/PM-024_W09_DEPARTMENT_REQUESTS.md).
- [#92](https://github.com/wisberry2022/MetroManager/issues/92#issuecomment-7255242215)는 승인된 MVP F08-01~04 범위에서 CLOSED(completed)다. 병합 SHA·CI는 마지막 HQ 댓글에서 확인한다. 지원 규격/MVP 승인 대기는 해소됐다. 현재 POST-MVP 기획을 MVP 필수로 편입하지 않는다.
- 지정 Windows PC·내부 Owner 플레이/OS200%·관측 창 모드·현행 폰트/표현 유지. 패키지는 제한 로컬 전달이며 공개 Release가 아니다. 저장/불러오기 미지원, Owner 실제 플레이는 NOT_VERIFIED다.
- 사용성은 **OWNER_DEFERRED / NOT_RUN / NON_BLOCKING_FOR_CURRENT_MVP**. MVP 후 실제 프로토타입 준비 시 Design/HQ 재계획→Owner. [#139 보관·복구 이월](https://github.com/wisberry2022/MetroManager/issues/139#issuecomment-7250731327)도 유지한다. [후속 담당·재개조건](PM-026_MVP_FINAL_ACCEPTANCE_AND_DELIVERY.md)에 별도 보존한다.
- **Stage1~3 DONE / DI-03 제품 수용 / DEV-027 DONE / S3-12·S3-11 OWNER_ACCEPTED** 유지. [Stage3 종료](PM-024_STAGE3_CLOSEOUT.md), [최종 증거표](STAGE3_FINAL_EVIDENCE_MATRIX.md), [인수표](PM-020_STAGE3_EXECUTION_PLAN.md), [S3-12 상세](STAGE3_S3_12_ACCEPTANCE_SCOPE.md). 원 판정/저자·시험SHA·C01~05/NOT_VERIFIED 등 한계를 보존한다.
- [#186](https://github.com/wisberry2022/MetroManager/issues/186#issuecomment-7250711796), [#104](https://github.com/wisberry2022/MetroManager/issues/104#issuecomment-7250723250), #139는 기존 CLOSED 유지. 본문 역사 표기를 신규 작업 지시로 재사용하지 않는다.
- [PM-026 작업·승인](tasks/PM-026_MVP_FINAL_CLOSEOUT.md) / [검증 결과](tasks/PM-026_RESULT.md). 이번 Commit·Push·PR·main 병합과 #92 반영·종료는 Owner 승인 범위다. 제품·타 부서 원본·등록부는 수정하지 않는다.

## 기존 부서 요청·승인 이력

- [PM-022 DI-03 요청](requests/PM-022_DI03_DEPARTMENT_REQUESTS.md)은 **완료된 착수 범위의 원문**이다. 같은 작업·수용·GUI를 반복할 지시가 아니다. [PM-022 티켓](tasks/PM-022_S3_12_DI03_TRANSITION.md) / [결과](tasks/PM-022_RESULT.md).
- 최초 Stage 3 부서 요청: [DEV](requests/PM-020_DEVELOPMENT_STAGE3.md), [Planning](requests/PM-020_PLANNING_STAGE3.md), [Design A](requests/PM-020_DESIGN_A_STAGE3.md), [Design B](requests/PM-020_DESIGN_B_STAGE3.md), [INF](requests/PM-020_INFRA_STAGE3.md), [Convention](requests/PM-020_CONVENTION_STAGE3.md). 당시 담당/상태·승인 원문을 보존하고 현재 상태는 위 진입점을 우선한다. DI-03 당시 디자인 판정은 AGT-DSG-0004, 과거 Track B 저자 이력은 원상태 보존.
- [PM-021 F-08 결정](tasks/PM-021_STAGE3_F08_DIRECTIONS.md), [PM-020 진입](tasks/PM-020_STAGE3_ENTRY_PLAN.md), [PM-019 Stage 2 최종](tasks/PM-019_STAGE2_FINAL_ACCEPTANCE.md). 과거 DRAFT/REVIEW·Git/수용 대기와 이후 Owner 결정을 구분한다.
- 게시/파일 작성이 타 채팅 전달·숙지나 새 Git/구현 권한을 뜻하지 않는다.
