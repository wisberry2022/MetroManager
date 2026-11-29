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

## 현재 인수·증거 진입점 — PM-025 / 2026-11-29

- **Stage 1/2/3 DONE / DI-03 제품 수용 / DEV-027 DONE / S3-12·S3-11 OWNER_ACCEPTED**. [Stage 3 종료 기록](PM-024_STAGE3_CLOSEOUT.md), [Owner 최종 결정](https://github.com/wisberry2022/MetroManager/issues/186#issuecomment-7250711796). 전체 MVP 최종 인수는 별도다.
- [W09 최종 증거·잔여표](W09_FINAL_EVIDENCE_MATRIX.md): PR #205 이름 적용·#208 빌드/성능·DEV/Design/Planning 결과를 R01~10과 고정 증거에 연결한다. [최초 계획과 현재 상태](PM-024_W09_EXECUTION_PLAN.md).
- [사용성 이월·지원 범위 권고](PM-025_W09_REVIEW_AND_SUPPORT_RECOMMENDATION.md): 사람2명 검토는 Owner 결정으로 현재 MVP 비차단 이월/NOT_RUN. 지원 환경·현행 폰트 유지 권고는 최종 채택 전이며 MVP 인수는 별도다.
- [W09 부서별 요청서](requests/PM-024_W09_DEPARTMENT_REQUESTS.md): DEV·Design·Planning·Convention·INF·HQ/Owner의 다음 입력/산출물·선행·권한 경계. 실제 세션 전달/수신은 문서 게시와 별도다.
- [Stage 3 최종 증거표](STAGE3_FINAL_EVIDENCE_MATRIX.md), [Stage 3 인수표](PM-020_STAGE3_EXECUTION_PLAN.md), [S3-12 상세 범위](STAGE3_S3_12_ACCEPTANCE_SCOPE.md). 기존 M01~19/N/C/E 판정·시험 SHA·자동/GUI 구분과 과거 한계를 보존한다.
- [#186](https://github.com/wisberry2022/MetroManager/issues/186#issuecomment-7250711796) 최종 인수, [#104](https://github.com/wisberry2022/MetroManager/issues/104#issuecomment-7250723250) 현재 공급 협의, [#139](https://github.com/wisberry2022/MetroManager/issues/139#issuecomment-7250731327) 현 단계 보관/범위 정리는 CLOSED다. #139 백업·복구 미실행 의무는 G05/W09-R10에 유지한다.
- [#92 최신 결정·취합](https://github.com/wisberry2022/MetroManager/issues/92#issuecomment-7254800267)은 OPEN. F03 제품 적용·한정 수용은 승인된 Stage3 이후~MVP 인수 전 창에서 완료됐다. F01 최종 지원 규격/폰트 처분은 W09 준비~MVP 인수 전의 남은 결정이다.
- 현 Design 후속 창구 AGT-DSG-0005, 전 Track B 원판정·저자와 전문 역할의 권한 경계를 보존한다. 담당/새 권한은 실제 승인 원문을 확인한다.
- [PM-025 작업·권한](tasks/PM-025_W09_REVIEW_CLOSEOUT.md) / [검증 결과](tasks/PM-025_RESULT.md). 이번 문서 Commit·Push·PR·main 병합과 #92 반영은 Owner 승인 범위다. 지원 규격·DEV-028 전체 DONE·MVP 인수를 자동 확정하지 않는다. [PM-024 결과](tasks/PM-024_RESULT.md)의 병합 대기는 PR #201 이전 작성 이력이다.
- POST-MVP 회사 설계·플레이어 역명 등록은 W09/MVP 신규 필수 구현으로 편입하지 않는다.

## 기존 부서 요청·승인 이력

- [PM-022 DI-03 요청](requests/PM-022_DI03_DEPARTMENT_REQUESTS.md)은 **완료된 착수 범위의 원문**이다. 같은 작업·수용·GUI를 반복할 지시가 아니다. [PM-022 티켓](tasks/PM-022_S3_12_DI03_TRANSITION.md) / [결과](tasks/PM-022_RESULT.md).
- 최초 Stage 3 부서 요청: [DEV](requests/PM-020_DEVELOPMENT_STAGE3.md), [Planning](requests/PM-020_PLANNING_STAGE3.md), [Design A](requests/PM-020_DESIGN_A_STAGE3.md), [Design B](requests/PM-020_DESIGN_B_STAGE3.md), [INF](requests/PM-020_INFRA_STAGE3.md), [Convention](requests/PM-020_CONVENTION_STAGE3.md). 당시 담당/상태·승인 원문을 보존하고 현재 상태는 위 진입점을 우선한다. DI-03 당시 디자인 판정은 AGT-DSG-0004, 과거 Track B 저자 이력은 원상태 보존.
- [PM-021 F-08 결정](tasks/PM-021_STAGE3_F08_DIRECTIONS.md), [PM-020 진입](tasks/PM-020_STAGE3_ENTRY_PLAN.md), [PM-019 Stage 2 최종](tasks/PM-019_STAGE2_FINAL_ACCEPTANCE.md). 과거 DRAFT/REVIEW·Git/수용 대기와 이후 Owner 결정을 구분한다.
- 게시/파일 작성이 타 채팅 전달·숙지나 새 Git/구현 권한을 뜻하지 않는다.
