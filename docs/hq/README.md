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

## 현재 인수·증거 진입점 — PM-023 / 2026-11-29

- **Stage 2 DONE / DEV-027 DONE / S3-12 OWNER_ACCEPTED**. [Owner DI-03·전체 DEV-027·S3-12 결정](https://github.com/wisberry2022/MetroManager/issues/185#issuecomment-7248753844), #185 CLOSED/completed. [S2 인수표](STAGE2_ACCEPTANCE_MATRIX.md)의 기존 수용·과거 한계는 보존한다.
- [Stage 3 최종 증거표](STAGE3_FINAL_EVIDENCE_MATRIX.md): AC-01~10·VP-01/02·11 MUST, 실행별 SHA·자동/GUI·부서 판정, G01~07 실제 잔여/이월. **Stage 3·전체 MVP 최종 수용은 별도**다.
- [Stage 3 실행 계획·인수표](PM-020_STAGE3_EXECUTION_PLAN.md): 현재 S3-01~12 상태와 우선순위. [S3-12 상세 인수 범위](STAGE3_S3_12_ACCEPTANCE_SCOPE.md): 기존 N/C/E 및 DI-03 실제 수용을 결합한다.
- [#186](https://github.com/wisberry2022/MetroManager/issues/186): S3-11/Stage 3 최종 취합. [#92](https://github.com/wisberry2022/MetroManager/issues/92): F-08 실제 공급·규격/적용 시점. [#104](https://github.com/wisberry2022/MetroManager/issues/104): 보존할 RP/EX 관측 한계. [#139](https://github.com/wisberry2022/MetroManager/issues/139): Owner 승인된 백업/복구 후속 이월.
- [PM-023 작업·제출 승인](tasks/PM-023_STAGE3_EVIDENCE_UPDATE.md) / [검증 결과](tasks/PM-023_RESULT.md). Owner가 HQ 8파일의 최초 제출과 PR #192 병합을 승인했으며 이번 후속 동기화의 Commit/Push/PR·병합도 추가 승인했다. 실제 제출 SHA·필수 CI는 PM-023 PR에 연결한다. 제품 결정 자체는 이미 효력이 있다.

### PM-023 최종 인수용 후속 동기화

- [#186 최신 취합](https://github.com/wisberry2022/MetroManager/issues/186): G01-A 독립 국소 GUI PASS·G01-B 자동 재현 PASS, F01 Owner 지정 내부 PC OS200%, F03 MVP 역명12행 콘텐츠 승인·공급·Design 정적 PASS를 최종 증거표 M15~19와 S3-09/10/11에 연결했다.
- [#97 Design 공식 판정](https://github.com/wisberry2022/MetroManager/issues/97#issuecomment-7250273323), [#92 승인 이름 공급](https://github.com/wisberry2022/MetroManager/issues/92#issuecomment-7250256914). 실제 이름 제품 적용은 **Stage 3 이후·MVP 최종 인수 전**이며 F01 최종 지원 규격/새 폰트는 **W09 품질·배포 준비부터 MVP 최종 인수 전**이다.
- 현 Design 후속 담당은 PR #194의 **AGT-DSG-0005**. 전임 AGT-DSG-0004의 DI-03 판정 및 기존 Track A/B 저자 이력은 유지한다.
- Owner는 이번 후속 HQ 문서의 Commit/Push/PR·main squash 병합을 승인했다. 문서 CI·병합 확인 뒤 **S3-11/Stage 3 Owner 최종 결정**을 받는다. 기존 제품 수용은 유지하고 전체 MVP DONE은 별도다.
- #92·#104·#139의 실제 후속/관측 한계/승인 이월과 담당·시점은 [최종 증거표 §8](STAGE3_FINAL_EVIDENCE_MATRIX.md#8-stage-3-최종-인수-제출안과-이월)에 취합했다. PR #197의 PLN-025는 POST-MVP 기획이며 현재 Stage 3의 새 구현 의무가 아니다.

## 기존 부서 요청·승인 이력

- [PM-022 DI-03 요청](requests/PM-022_DI03_DEPARTMENT_REQUESTS.md)은 **완료된 착수 범위의 원문**이다. 같은 작업·수용·GUI를 반복할 지시가 아니다. [PM-022 티켓](tasks/PM-022_S3_12_DI03_TRANSITION.md) / [결과](tasks/PM-022_RESULT.md).
- 최초 Stage 3 부서 요청: [DEV](requests/PM-020_DEVELOPMENT_STAGE3.md), [Planning](requests/PM-020_PLANNING_STAGE3.md), [Design A](requests/PM-020_DESIGN_A_STAGE3.md), [Design B](requests/PM-020_DESIGN_B_STAGE3.md), [INF](requests/PM-020_INFRA_STAGE3.md), [Convention](requests/PM-020_CONVENTION_STAGE3.md). 당시 담당/상태·승인 원문을 보존하고 현재 상태는 위 진입점을 우선한다. DI-03 당시 디자인 판정은 AGT-DSG-0004, 과거 Track B 저자 이력은 원상태 보존.
- [PM-021 F-08 결정](tasks/PM-021_STAGE3_F08_DIRECTIONS.md), [PM-020 진입](tasks/PM-020_STAGE3_ENTRY_PLAN.md), [PM-019 Stage 2 최종](tasks/PM-019_STAGE2_FINAL_ACCEPTANCE.md). 과거 DRAFT/REVIEW·Git/수용 대기와 이후 Owner 결정을 구분한다.
- 게시/파일 작성이 타 채팅 전달·숙지나 새 Git/구현 권한을 뜻하지 않는다.
