# PM-020 — Stage 3 실행 계획·통합 인수표

- 최초 계획: HQ / AGT-PM-0002 / 2026-11-15. 최신 갱신: **PM-024 / 2026-11-29 (Asia/Seoul)**.
- 현재 F-08: **O01_O07_OWNER_DIRECTION_APPROVED / FINAL_SPEC_PENDING / OWNER_APPLICATION_TIMING_DECIDED / F08_OPEN**.
- 최신 확인 main: `6f23cb80b05fa10118d9644e1e58e0bf1d6ed144`. 과거 PM-020/021/022 계획·실행 기준은 Git 이력과 기존 티켓에 보존한다.
- [현재 문서 갱신 범위](tasks/PM-024_STAGE3_CLOSEOUT_W09_PLAN.md) / [검증 결과](tasks/PM-024_RESULT.md) / [최종 증거표](STAGE3_FINAL_EVIDENCE_MATRIX.md).

> **PM-024 현재 적용:** [Owner 최종 결정](https://github.com/wisberry2022/MetroManager/issues/185#issuecomment-7248753844)으로 DI-03 제품 수용·#185 종료, **DEV-027 전체 DONE / S3-12 최종 인수 완료**. 이전 비의존 한정 종료와 신규 DI-03 공급·기획/Design·필수 CI를 결합한다. [S3-12 상세 범위](STAGE3_S3_12_ACCEPTANCE_SCOPE.md)와 [최종 증거표](STAGE3_FINAL_EVIDENCE_MATRIX.md)를 따른다. **S3-11/Stage 3 최종 수용 완료**, [결정](https://github.com/wisberry2022/MetroManager/issues/186#issuecomment-7250711796)·[종료 기록](PM-024_STAGE3_CLOSEOUT.md). 전체 MVP는 [W09 계획](PM-024_W09_EXECUTION_PLAN.md) 후속이다. 과거 문서의 HOLD/미공급/Owner 결정 대기는 해당 시점의 이력이다.

PM-021 갱신은 [#92 Owner 결정](https://github.com/wisberry2022/MetroManager/issues/92#issuecomment-7057405335)을 실행 계획과 §6 인수표에 반영한다. **O-01~07 방향 선택은 완료**됐으며 같은 선택을 재승인 대기로 돌리지 않는다. 구체 규격·실제 제품 적용·검증은 후속이다. S3-10의 적용/이월 처분을 포함한 Stage 3 최종 인수는 이후 Owner 결정으로 완료됐다. O-02/O-07의 구체 수치 결정을 뒤로 두는 방향도 승인된 선택이다.

Stage 2 DONE과 DEV-026의 Stage 3 편입·현재 공급 한정 수용을 유지한다. W04B 비의존 및 DI-03 실제 공급·직접 영향 심사와 S3-12 Owner 최종 인수가 완료됐다. 원 PARTIAL·미관측·P07 일반 재진입/문맥 복귀 구분은 보존한다. §2.1은 최초 편입 판단 이력이며 현재 미구현/HOLD를 뜻하지 않는다.

**PM-023 후속 취합:** [OD-PM023-01~03](https://github.com/wisberry2022/MetroManager/issues/186#issuecomment-7249906985)과 [G01/F01 결과](https://github.com/wisberry2022/MetroManager/issues/186#issuecomment-7250190238), [MVP 역명 공급](https://github.com/wisberry2022/MetroManager/issues/92#issuecomment-7250256914)·[Design 공식 판정](https://github.com/wisberry2022/MetroManager/issues/97#issuecomment-7250273323)을 반영했다. G01-A 독립 국소 GUI와 G01-B 자동 비교는 각각 원범위 PASS, F01 지정 내부 PC OS200%, F03 콘텐츠12행 승인·공개 공급·정적 PASS이다. 제품 적용은 미완료이며 승인된 후속 시점을 유지한다. PM-023 당시 PR 생성·병합 승인은 별도였고 이후 Stage 3 최종 인수도 완료됐다. 이번 PM-024의 Commit/Push/PR 승인과 main 병합 대기는 작업 티켓을 따른다.

## 1. 현재 출발점과 우선 판단

| 대상 | 확인 사실 | 이번 적용 |
| --- | --- | --- |
| Stage 2 | Owner 최종 인수, PR #144 main 반영, #141 CLOSED(completed) [R01] | W04A→W05→W06·VS-01 및 기존 GUI 수용을 기반으로 사용. Stage 2를 다시 열지 않음. |
| DEV-025 | PR #143 공급과 [#97 기술 종료](https://github.com/wisberry2022/MetroManager/issues/97#issuecomment-7052796254), PR #157 Track B 심사 게시·병합 완료 [R10] | **기술 공급/심사 완료**. 동일 실험·첫 심사를 다시 요청하지 않음. 최종 제품 규격과 구별. |
| F-08 / #92 | [O-01~07 권고 방향 전부 Owner 승인](https://github.com/wisberry2022/MetroManager/issues/92#issuecomment-7057405335) [R10] | 방향 결정 대기 해소. **FINAL_SPEC_PENDING / #92 OPEN**. §2.2·§6.1의 실제 적용 전제와 잔여를 추적. |
| DEV-026 / #104 | 기존 Owner 한정 수용·P07 구분 [R11], W04B/DI-03 직접 영향·S3-12 최종 수용 [R13] | **S3_12_OWNER_ACCEPTED**, 원 PARTIAL/INCONCLUSIVE 보존. #104는 관측 한계·재개 조건 추적. 동일 승인/GUI 반복 없음. |
| W04B / VS-02 | P1/P3-A/P3-B·자연 VS-02·K/F 국소 수용·DI-03 PR189~191, Owner 전체 완료 [R13] | **DEV027_DONE / #185 CLOSED(completed)**. G01 승인 방식의 후속 증거 연결은 완료됐으며 원 관측 한계와 전체 MVP 최종 인수는 별도다. |
| INF-012 / #139 | Owner 정본·보관 담당 확정, 백업/복구 이월 승인 [R08] | Stage 3 진입의 공통 차단조건으로 올리지 않음. 이월 의무·NOT_RUN 유지. |

**현재 우선순위:** Stage 3 최종 취합·인수는 완료됐다. [W09 계획](PM-024_W09_EXECUTION_PLAN.md)에 따라 F-08 실제 제품 적용·지원 규격 및 Windows 실행 품질·MVP 최종 인수를 준비한다. 기존 수용을 미완료로 되돌리지 않는다.

## 2. Stage 3 목표와 포함·제외

**플레이 목표:** 독립 초기 상태에서 행정·수요를 확인하고 후보역/순서와 예측을 비교하여 회사 자체 사업을 제안한다. 시청과 정부 심사를 거쳐 사업을 확보하고 기존 표준 공사·시범운행·안전검증·개통·실제 영업을 수행한 뒤, 첫 유효 실적 보고와 다음 사업 후보 조회까지 제품 UI로 이어간다.

| 구분 | 포함하는 결과 |
| --- | --- |
| 기능 경로 A — 필수 | W04B 시청/정부 심사·보류 설득·사업 동일성/재접수·신규 사실·정상 RNG, 계약/사업비의 W05/W06 연결, 해당 실제 UI, VS-02 독립 초기 상태 완주와 실패/경계 증거 |
| UI 안정성 경로 C — 필수 | DEV-026의 자료/행동군별 안전한 제한, 실행 소속·같은/새 Session 생명주기, 현재/과거 보고 식별과 선택/포커스·스크롤 복귀. 최신 P06/P07·W04B 실제 공통 영향에 계약을 맞추고 구현·자동/실제 GUI·부서 수용까지 확보 |
| 기술·시각 경로 B — 병행 | DEV-025 T01~04·RD-01~08 심사 [R10]와 O-01~07 방향 승인, F08-01~04 최종 규격/적용 잔여표. RD-03/07 관측은 영향 행으로 검토. Stage 3의 산출물은 심사 결과·선택/이월의 명시이며 최종 제품 적용 완료를 선행 가정하지 않음 |
| 통합 | Stage 2 수용 재사용·실제 변경 영향 회귀, AC-01~10·VP-01/02의 기존/신규/미충족 대응, HQ 통합과 Owner Stage 3 인수 |

제외: POST-MVP 회사 상태/평판/협력업체 설계를 MVP로 편입, 새로운 경제·심사 확률·도시/난이도 정책, 저장/불러오기 SHOULD의 임의 MUST 승격, 대량 최종 에셋·전체 고충실도 UI 완성, W09 Windows export/최종 FPS 합격·배포, 외부 사용성 조사/예산 집행, 두 번째 실제 수주나 빠른 공사 전체 E2E의 일괄 추가. DEV-026은 제외 목록에서 제거한다. 기존 티켓의 경제/시간/원장/세이브 변경·가짜 비동기 대기·깊은 자식 guard 전체 개편 제외는 유지하며 실제 필요한 추가 경로만 확인한다.

**Stage 3 완료도 자동으로 전체 MVP DONE은 아니다.** MVP 8개 영역·11 MUST·AC-01~10·독립 VP-01/02와 실행 품질의 최종 인수 범위는 유지한다. Stage 3 말에는 잔여 대응표를 제시하고 실제 증거가 모두 갖춰진 범위만 Owner에게 수용 요청한다. 기존 VS-01 증거를 VP-02에 재사용하되 최종 VP-02 요구와의 차이만 확인한다. [R04, R05]

### 2.1 RFC-PM-020-01 — DEV-026 편입 판단과 범위 결정

아래는 2026-11-15 최초 편입 당시 판단 기록이다. 현재 구현·한정 수용은 §1·S3-12·R11을 따른다.

- 상태: **ANSWERED / DEV026_STAGE3_SCOPE_CONFIRMED**. 요청: Owner → HQ, 응답·조정: HQ / AGT-PM-0002. 관련: PM-020, DEV-026, RFC-DEV-026-01, #104.
- 근거: [Owner 후속 요청 원문](tasks/PM-020_STAGE3_ENTRY_PLAN.md#owner-후속-요청--dev-026-편입), [기존 DEV-026 순서·후보 범위](../engineering/tasks/DEV-026_S01_EXCEPTION_SCOPE.md), [계약안](../engineering/gate3/DEV-026_S01_EXCEPTION_CONTRACT.md), [검증안](../engineering/gate3/DEV-026_S01_EXCEPTION_VALIDATION_PLAN.md), [RP-01~08](../design/tasks/DSG-008_DEV026_RESPONSE_AND_P06_P07_RECOMPARE.md). 당시 조사 main은 `96c51ae6c3352195b9a8e8b89f92dd51c13be81c`, 이전 PR head는 `fcff80bcce6c2fe22921c1722d04b9f5ffebc7c2`.
- **HQ 판단: 편입 적절.** DEV-022~024와 Stage 2가 종료되고 DEV-025 실험 공급도 완료돼 최초 보류의 선행 개발 순서가 진전됐다. W04B가 공통 Session/호스트·보고/복귀를 사용하므로 해당 경계를 지금 정리하면 화면 확장 후 중복 수정·재검수를 줄일 수 있다. 이는 정적 의존성 판단이며 기존 수용 제품 전체의 결함 확정이 아니다.
- **Owner 조건부 지시 적용:** 적절하면 반영하라는 요청에 따라 DEV-026을 Stage 3의 공식 개발·검증 범위로 편입한다. 같은 편입 결정을 다시 승인 대기로 만들지 않는다. 기존 문서의 HOLD는 당시 결정으로 보존하고 현재는 **범위 확정 / 착수 준비 대기 / 제품 NOT_RUN**으로 구별한다. 상세 기술 계약 채택·정확한 변경 경로·개별 실행/Git 권한은 담당자가 기존 유효 원문과 대조하고 부족한 부분만 상정한다.
- **부서 소유:** DEV0004는 계약·구현·시험, Track B는 L2-A/B/C·RP/EX·문구 의미와 해당 독립 증거 심사, Track A는 실제 기능 흐름과 기존 수용의 영향 행을 맡는다. 한 패킷/합의 검수표에서 주관 행을 나눠 중복 독립 GUI를 요구하지 않는다. Planning은 실제 의미 차이만, HQ는 일정·통합, Owner는 필요한 정책·추가 권한과 최종 인수를 담당한다.
- **순서·영향:** W04B 순수 모델/의미 준비는 병행 가능. DEV-026의 공통 공급·생명주기 계약을 먼저 대조하고 같은 파일 변경은 순차 통합한다. 적용할 새 UI의 최종 L2/GUI 및 VS-02 시험본은 해당 공통 변경 반영 후 고정한다. DEV-025의 관련 판정/결함만 연결하며 F-08 전체 확정은 일괄 선행조건이 아니다. 추가 공수는 NOT_ESTIMATED, DEV 분해 후 기존 계획과 차이를 보고한다.
- **완료 영향:** S3-12를 필수 추가하고 S3-11 최종 인수에 연결한다. DEV-026 미완료를 단순 문서 이월로 완료 처리하지 않는다. 실제 일정상 이월이 필요해지면 영향·잔여·대안을 제시해 Owner의 명시적 범위 변경 결정을 받는다. Stage 2 종료는 재개방하지 않는다. 제품 변경/검증은 이번 HQ 문서 작업에서 NOT_RUN이다.
- 반영: 본 계획·6개 부서 요청서·HQ README·S2 이월 연결·PM-020 티켓/결과/출처. DEV/Design 원본의 기술 계약·RFC 종결은 소관 부서가 후속 반영하며 HQ가 대신 수정하지 않는다. 게임/경제/시간/세이브 명세 변경 필요 NONE.

### 2.2 O-01~07 Owner 승인 방향과 최종 규격 잔여 — PM-021

정본: [Owner 결정](https://github.com/wisberry2022/MetroManager/issues/92#issuecomment-7057405335), [Track B 선택안](../design/tasks/DSG-008_F08_OWNER_OPTIONS.md), [RD 심사·M 조건](../design/tasks/DSG-008_DEV025_DESIGN_REVIEW.md). Design 원문의 `OPTIONS_NOT_APPROVED`·미선택·LOCAL_REVIEW는 결정 전 작성 이력으로 읽는다. 이 HQ 변경은 타 부서 원문을 대신 개정하지 않는다.

| ID | 승인 완료한 권고 방향 | 별도로 남는 최종 규격·적용 전 조건 |
| --- | --- | --- |
| O-01 | 현행 기본/fallback 임시 유지, 배포용 한글 후보 권리·구성 확인 준비 | 폰트명/버전·권리·번들 채택·fallback·목표환경/export. 설치 성공으로 재배포 권리나 최종 채택을 확정하지 않음 |
| O-02 | **1280×720·root 1배는 비교 기준만 유지**, 최소창·지원 배율 결정 보류 | 실제 클라이언트/논리영역·OS 배율/DPI 지원 수치. root 변환을 OS/물리 배율로 전용하지 않음 |
| O-03 | 픽셀 도형 정수·nearest 우선 비교, 동적 문자 별도 유지 | 실제 아트 크기·노드 위상·역할별 필터/배율. 전 아트 일괄 강제 아님 |
| O-04 | **A 잠정 우선 / B 비교 유지** | 최종 배치·치수·브레이크포인트. B/관련 반응형 변경을 채택할 때 M-01; A 유지 중 B 수정을 공통 차단으로 만들지 않음 |
| O-05 | 안정 ID 후보/목록·전체 이름 경로를 기본 대안으로 검토·유지 | 실제 순서·키보드·선택 가시성·정보/편집 구분. 클러스터/팬/확대/자동배치 등 새 지도 기능은 추가 범위 아님 |
| O-06 | Theme/시각 자원·텍스트·상태/행동 소비 분리의 인계 원칙 | 실제 공급계약·재사용 단위·수정 경로는 DEV가 구체화. 클래스 구조 지정·전면 리팩터링 아님 |
| O-07 | 원시 Debug 자료 보존, **목표환경·성능 인수 시점에 목표 결정** | 최종 FPS·표현 상한·장면/기간/환경. 짧은 Debug를 제품 합격·A/B 우열로 전용하지 않음 |

7행 모두 **OWNER_DIRECTION_APPROVED**다. 최종 규격·제품 적용은 **FINAL_SPEC_PENDING / OWNER_APPLICATION_TIMING_DECIDED**이며 추가 구현·실험·Git은 기존 유효한 자기 티켓/권한을 재사용하고 부족한 범위만 제시한다. 이번 HQ 문서 PR 승인을 타 부서 포괄 권한으로 사용하지 않는다.

## 3. 진입 조건과 차단 시점

| 시점 | 필요한 조건 | 현재 판정·다음 조치 |
| --- | --- | --- |
| 계획·분해·정적 협의 | Stage 2 최종 인수, 최신 승인 C/D/DATA·기존 증거 접근 | 충족. 본 요청서의 읽기·담당/범위 확인·준비 회신을 시작할 수 있음. 새 코드 제작 승인은 별개. |
| 기존 계획·후속 결정 적용 | PM-020/PR #145와 각 Owner 승인 원문을 구분해 사용 | 이번 O-01~07 결정은 승인 완료. 다른 세부 계획의 승인 범위를 이번에 일괄 재판정하지 않으며 동일 결정 재승인·새 전체 계획 승인 회차를 추가하지 않음. |
| 각 모델/화면/검증 작업 착수 | 자기 티켓·정확한 포함/제외 경로·기준 SHA·실행 범위·개별 Git 권한 | 각 담당이 현재 유효한 원문을 연결. 미확인/부족한 범위만 Owner 결정 대상으로 제출. HQ가 DEV/DSG/PLN 번호를 선점하지 않음. |
| 새 UI 통합 | DEV 실제 payload/명령/허용 행동·사유·revision과 Track A L2 대조 | 해당 행에 계약 차이가 있으면 먼저 해결. 문서 의견·표시 fixture·실제 제품 공급을 구별. |
| F-08 규격 종속 적용 | O-01~07 승인 방향과 Track B 심사 [R10], 실제 적용할 규격·계약 | **방향 승인 완료 / FINAL_SPEC_PENDING**. §6.1에서 해당 제품 변경의 적용 전 조건만 확인. 최종 수치 미정 때문에 W04B 준비 전체를 차단하지 않음. |
| DEV-026 후속 적용 | 기존 한정 수용·P07 구분 + 실제 W04B/DI-03 직접 영향 수용 | **S3-12 최종 인수 완료**. 관련 변경·반대 증거·더 넓은 주장 때 영향 행만 검토. |
| Stage 3 최종 인수 | S3-01~10/12·CI·AC/VP 차이·미해결/이월 및 Owner 결정 | **S3_11_OWNER_ACCEPTED / STAGE3_DONE**. [#186 최종 결정](https://github.com/wisberry2022/MetroManager/issues/186#issuecomment-7250711796), PR #199·필수 CI·G01/G02·G03~05 처분 완료. HQ NOT_RUN과 원 실행 결과 구분. |

## 4. 기존 승인 의미를 사용하는 구현·검증 범위

게임 규칙은 **C v0.7 / D v0.9 / DATA v1.4**의 기존 승인 및 Gate 2·PAR·SEM/CLOSE·R01~03·**PLN-016 A1+B1** 후속 결정을 따른다. 최신 C/DATA E01 개정 문안의 작성 당시 review 표기를 새 정책 미결이나 추가 승인으로 해석하지 않는다. 과거 본문의 DRAFT/제안 표현은 최신 승인 절과 함께 읽는다. 아래는 작업 추적 요약이며 정본 수치·정책을 새로 정의하지 않는다. [R04]

| W04B 영역 | 기존 승인 의미와 확인할 경계 | 주 담당·인계 |
| --- | --- | --- |
| 계획·예측·동일성 | 12후보/6~8역·관할/연결·중복/순서·예측 revision·심사 중 잠금. 슬롯/이름/역순/역 교체로 정부 재접수 제한 우회 금지 | DEV가 기존 W03 재사용과 공백 확인, Planning 의미/반례, Track A 사용자 상태·사유 |
| 시청 | 쉬움·시철의 비음수 사업성 승인/음수 거부, 수정 후 재제출. 정부 실패 후 제한과 구별. 업무시간·요청/효력·대기기간은 DATA 정본 적용 | DEV 상태 전이/경계, Planning 계산/행동 의미, Track A 표시 |
| 정부·설득 | 적합/보류/부적합, 보류 설득1회·성공 감액, 실패/부적합 후 재접수 제한. 기존 확률/감액/반올림·기간 유지 | DEV 단위/경계 및 실제 입력, Planning 정답 대조. 강제 분기 fixture는 별도 증거 |
| RNG·신규 사실 | 정상 RNG의 seed/추출 순서 기록, 조회·재클릭·실패 접수의 추가 추출/부작용 차단. 승인 E01의 발생 조건·관련 슬롯·판정 이후 여부·미사용/접수 성공 시 소비·실패 미소비 | DEV 구현/재현, Planning 경계. 성공 seed는 정상 엔진 탐색·기록; 값 주입/강제 성공으로 VS-02 대체 금지 |
| 공통 사업 효과 | 허가·사업 계약·정부 지급·공사 계약/착공은 구분. 중복 계약/지급 방지, R/K/B 및 시점별 실제 자금·기성·보고 의미 유지 | DEV W02/W05/W06 연결. 실제 공통 변경이 있을 때만 VS-01 영향 회귀 |

계약·난수·입력 의미가 모호하거나 구현과 승인 명세가 충돌할 때만 [RFC 절차](../templates/RFC_AND_DECISION.md)로 해당 쟁점·영향·대안을 상정한다. 기존 Owner 결정 전체를 다시 승인 대기로 돌리지 않는다.

## 5. 현재 작업 순서 — PM-024

**S3-11·Stage 3 DONE**, #186 CLOSED. [종료 기록](PM-024_STAGE3_CLOSEOUT.md)과 [W09 실행 계획](PM-024_W09_EXECUTION_PLAN.md), [부서 요청](requests/PM-024_W09_DEPARTMENT_REQUESTS.md)을 현재 후속 진입점으로 사용한다.

1. DEV F03 실제 계약/경로·유효 권한과 F01 환경·W09 빌드/측정안, Design 영향 행을 준비한다.
2. 승인된 시점에 이름 제품 연결·L2/국소 수용과 최종 지원 규격/폰트 채택을 진행한다.
3. 합의 조건의 Windows export·실행·성능·사용성, 변경 영향 회귀와 MVP 최종 인수 자료를 취합한다.
4. #104의 과거 한계와 #139의 백업/복구 이월은 종료 후에도 보존한다. 현재 열린 실제 후속 창구는 #92다.

[PM-022 요청](requests/PM-022_DI03_DEPARTMENT_REQUESTS.md)은 완료된 실행 이력이다. 이 계획으로 새 제품/타 부서 Git·배포 포괄 권한을 만들지 않는다.

## 6. Stage 3 종료 기준과 최종 인수

현재 **DEV-027 DONE / S3-12 OWNER_ACCEPTED / S3_11_OWNER_ACCEPTED / STAGE3_DONE**이다. 아래 M-ID는 [최종 증거표](STAGE3_FINAL_EVIDENCE_MATRIX.md)의 실행별 근거다. 기존 수용을 새 실행 PASS로 합산하지 않는다.

| ID | 수용 기준 | 현재 증거·상태·잔여 |
| --- | --- | --- |
| S3-01 | 승인 기준·기존 기반·담당/권한 연결 | M01~19·Owner 결정 및 PM-023 후속 Commit/Push/PR·병합 승인 연결. 실제 제출/병합 확인 G06 |
| S3-02 | 자체 제안 편집·예측·동일성·잠금 | AC-04 / M01/M05~09 수용 근거 연결; DEV-027 DONE. 이름 실제 공급 확장은 G02 |
| S3-03 | 시청 승인/거부·수정 재제출 | AC-05 / M05/M06의 −1/0/+1·접수/효력·기간 경계와 M08 실제 UI. fixture/자연 구분 |
| S3-04 | 정부3분기·설득·감액 | AC-05 / M05~08 정상 RNG·단회 설득/사본·800000/640000. 각 별도 실행 원범위 수용 |
| S3-05 | RNG 재현·E01 발생/소비 | M10~13 실제 D01-01~05·Planning·GUI/직접 영향 연결, DI-03 제품 수용 완료. 기존 내부 OS 한계 G03 |
| S3-06 | 허가·계약·지급→W05/W06 | AC-06~10 / M04/M06~08 같은 사업 원장·표준 공사·안전·실제 영업 수용 연결 |
| S3-07 | 신규 실제 UI 독립 수용 | M08/M09 + PR190 기능4행·PR191 표시3행·RP/EX M11~13. 합의 범위 수용 완료, 전 조합 보장 아님 |
| S3-08 | VS-02 독립 초기 실제 완주 | M08 자연 수용·DEV-027 DONE 유지. M19의 승인 방식으로 기존 자동/자연 근거 재사용, 같은 GUI 반복 없음 |
| S3-09 | 기존 영향 회귀·MVP 증거 대응 | AC10/MUST11·M01~19 연결. **G01-A Design 한정 PASS / G01-B 자동 재현 PASS / 승인 방식 대응 완료**. 자연 GUI의 과거 정확 명령열 재생 NOT_VERIFIED 보존 |
| S3-10 | F-08 심사·규격/적용 시점 | **OWNER_DISPOSITION_LINKED**. OD-PM023-02/03에 따른 F01/F03 담당·시점과 실제 관측/콘텐츠 공급·정적 PASS. 최종 규격/제품 적용은 후속, #92 OPEN 유지 |
| S3-11 | 통합·CI·Owner 최종 수용 | **OWNER_ACCEPTED / STAGE3_DONE**. [#186 최종 결정](https://github.com/wisberry2022/MetroManager/issues/186#issuecomment-7250711796), PR #199 병합·필수 CI와 G01/G02·G03~05 처분 연결. 전체 MVP는 W09 후속 |
| S3-12 | DEV-026 예외·소속·복귀 통합 | **OWNER_ACCEPTED**. N01~15/E01~11/D01 + C01~05 처분, P07 의미 경계 보존. #185 종료; #104 원 관측 한계 유지 |

S3-12의 최종 인수 선행조건은 충족됐다. 승인된 기능·자연 경로 종료와 MVP 최종 증거의 적용 시점 판단을 구분한다. G01의 최소 보완은 완료됐으며 새 전체 GUI/runner 발주나 완료된 DEV-027의 재개방 명령이 아니다.

### 6.1 S3-10 하위 인수·적용 시점표

기존 Track B 심사·작성 이력은 보존한다. 현재 신규 Design 후속은 PR #194로 ACTIVE 등록된 AGT-DSG-0005에게 연결한다. AGT-DSG-0004의 기존 판정·저자 이력은 보존한다. 최종 증거표 G02와 아래 실제 적용 시점을 함께 관리한다.

아래 식별자는 HQ 추적 행이며 신규 부서 티켓이나 추가 검수 횟수가 아니다. 각 실행의 자동검사·실제 GUI·Design 심사·성능/빌드를 구분한다. 일정/공수 **NOT_ESTIMATED**; 시점은 제품 적용 조건으로 명시하고 없는 날짜를 생성하지 않는다.

| 하위 행 | 현재 판정·기존 근거 | 잔여·실제 차단 시점 | 담당·완료 신호 |
| --- | --- | --- | --- |
| S3-10-D | **방향 승인 완료**: O-01~07 [R10] | 같은 방향 선택 재승인 불필요. 최종 규격과 분리 | HQ, §2.2·#92 결정 연결 완료 |
| S3-10-R | **기존 RD 심사 게시·병합 완료**: PR #157 [R10] | 관측 한정 NO_ISSUE/ISSUE/INCONCLUSIVE와 M 조건 보존. 새 독립 GUI 실행으로 합산하지 않음 | Track B, 최초 심사 반복 없음 |
| S3-10-A | **OWNER_APPLICATION_TIMING_DECIDED / PRODUCT_NOT_APPLIED** | F01 최종 지원 규격/폰트 W09 준비~MVP 인수 전, F03 실제 이름 적용 Stage 3 이후~MVP 인수 전. 현재 승인 콘텐츠 공급·정적 PASS 유지 | DEV 계약/경로→Design 해당 L2→제품·국소 검증; HQ 추적 |
| S3-10-M01 | **CONDITIONAL / 적용 전 대기**: RD-03/07·M-01 | B 또는 관련 배치/반응형 채택 시 전환 직후 유효 포커스 가시성·사용자 이동 존중·선택/스크롤·명령 무효과. A 유지 시 B 전면 수정 비요구 | DEV·Track B, 해당 전환/입력의 최소 증거 |
| S3-10-M02 | **이름12행 콘텐츠 승인·공급 / Design 정적 PASS**: M18 | 실제 payload/loader·화면 연결은 후속. 동일 ID·순서·전체 이름/키보드·정보/편집·오류/fallback·Session 계약과 해당 영향만 확인 | DEV·Design AGT-DSG-0005, Stage 3 이후·MVP 최종 인수 전 |
| S3-10-M03 | **지정 내부 PC·OS200% 확인 / FINAL_SPEC_PENDING**: M17 | 현행 기본/fallback 유지. 최종 지원 수치·새 폰트 권리/버전/해시/환경·영향검증은 W09 품질·배포 준비부터 MVP 최종 인수 전 | DEV 실제 공급·Design 영향 확인·HQ/Owner 채택. OS 배율을 물리 DPI/지원 인증으로 전용하지 않음 |
| S3-10-M04 | **FINAL_SPEC_PENDING**: O-03·M-04, T02 재사용 | 규격 종속 아트/필터 적용 전 실제 크기·위상·역할별 필터·문자/포커스 선. 선택 조건의 직접 영향만 대조 | Track B·DEV, 전 에셋/전 배율 반복 비요구 |
| S3-10-O06 | **원칙 승인 / 적용 단위 미확정** | 실제 변경 시 최소 역할 분리·공급 의미 유지·정보/권위/입력 회귀. 전면 리팩터링·새 추상화 의무 없음 | DEV가 경로·계약 제시, Design 영향 확인 |
| S3-10-M05 | **목표 결정 시점 이월 승인**: O-07·M-05 | 목표환경·성능 인수 시 장면/표현량/기간/실행 형태와 목표를 구체화하고 필요한 프로파일/export. 현재 FPS/상한 확정·새 벤치마크 비요구 | DEV 측정안·HQ/Owner 목표, 현재 성능 완료 아님 |
| S3-10-C | **적용·이월 처분 취합 완료 / Stage 3 상위 인수 완료** | M17~19·S3-12 F01~04·최종 증거표 §8로 담당/시점 연결. 실제 제품 적용·최종 규격 완료로 바꾸지 않음 | S3-11 Owner 결정 완료; 실제 후속은 W09 |

F08-01~04와 #92는 **OPEN / FINAL_SPEC_PENDING**이다. 위 조건부 행 전체를 즉시 실행하거나 모두 CLOSED로 만들어야 Stage 3에 진입한다는 뜻이 아니다. 반대로 방향 승인만으로 제품 적용/검증을 PASS로 표시하지 않는다. 기존 Stage 2·DEV-026 수용은 유지하며 실제 변경·새 결함·증거 신뢰성 문제의 영향 행만 다시 확인한다.

## 7. 현재 담당과 후속 자료

DEV-027·DI-03의 부서 실행과 검수는 종료됐다. 아래는 최종 증거 연결·잔여 관리의 담당이며 새 구현·Git·전체 GUI 실행 승인이 아니다. 기존 요청서의 당시 담당과 승인 원문은 보존한다. 과거 Track A/B 판정을 동일 작성자의 새 판정으로 변경하지 않는다.

| 현재 담당 | 필요한 후속 | 기존 요청·처리 범위 |
| --- | --- | --- |
| HQ / AGT-PM-0002 | Stage 3 종료 반영 및 W09/MVP 계획·부서 의존성·실제 미결 결정 취합 | 최종 증거표 G01~07·§8, #186 |
| Development / AGT-DEV-0004 | G01 자동 비교·F01 배율 확인 완료 근거 재사용. F03 실제 공급 계약/경로·국소 검증 준비, F01 후속 환경/폰트 입력 | 승인된 제품 적용 시점과 기존 유효 실행/Git 권한을 구분. 완료된 DEV-027 반복 지시 아님 |
| Planning / AGT-PLN-0003 | 이름 콘텐츠 승인·PR #196 정본·#92 공급 완료. 실제 새 의미 충돌이 생긴 행만 확인 | 완료된 이름 콘텐츠 승인 재요청 없음. POST-MVP 설계·플레이어 작명은 별도 |
| Design / AGT-DSG-0005 | G01-A 독립 GUI·F03 정적 PASS 완료 유지. F03 DEV 계약의 L2와 실제 제품 연결 후 전체 이름/키보드 접근 등 영향 행 심사 | PR #194 승계, #97 공식 판정. 전임/Track B 저자·원판정 보존; 후속 GUI는 승인 범위·시점 확인 |
| INF / AGT-INF-0002 | #139 승인된 보관/복구 이월과 다음 인계 연결 | [최초 INF 요청](requests/PM-020_INFRA_STAGE3.md). 통상 인계 반복 시험·새 Stage 차단 비요구 |
| Convention / AGT-DEV-0002 | 실제 CI/도구 차이가 특정된 경우 소관 지원 | [최초 Convention 요청](requests/PM-020_CONVENTION_STAGE3.md). 게임 의미·검수 대행 아님 |

후속 자료는 고정 SHA·기존 증거 위치·남은 필드/시점·담당·적용 조건을 짧게 연결한다. 제품 수정이나 신규 실행이 필요해지면 실제 범위와 유효 승인부터 확인한다. 문서 작성은 타 채팅 전달·숙지나 새 권한 부여를 뜻하지 않는다.

## 8. 증거 재사용·이월·Owner 결정

- [GUI 검수 지침](GUI_REVIEW_PROTOCOL.md) 준수: 고정 SHA·조건·입력→기대→실제·authority/원장·종료/로그·해시를 한 패킷으로 연결한다. 합의된 범위를 한 번에 심사하고 필수 누락·결함·권고를 분리한다. SHA 진전/기록 정정만으로 이미 수용한 GUI를 반복하지 않는다.
- #97 기술 종료·PR #157 심사와 O-01~07 방향 승인은 완료 [R10]. #92는 최종 규격/제품 적용 잔여로 OPEN 유지한다. 기존 심사·방향 선택을 재요청하지 않으며 이번 PR에서 Issue를 닫지 않는다.
- #104 DEV-026은 Stage 3 필수 범위이며 현재 공급 한정 수용·P07 구분 승인과 PR #158을 연결한다 [R11]. 원본 PARTIAL·미관측은 보존하고 W04B/DI-03 실제 공급과 소관 수용을 연결했다. #185 종료·S3-12 최종 인수 완료, #186도 S3-11/Stage 3 최종 인수로 종료됐다. F-08 승인이나 문서 SHA 진전만으로 동일 GUI를 다시 요구하지 않는다.
- #139는 현재 정본/Owner 보관·백업 이월 상태를 유지한다. 백업 없음·복구 NOT_RUN·일정 NOT_SCHEDULED; 다음 재사용/인계 시 이월 전달·재확인, 대상/접근/일정 마련 후 수행. 일반 통상 인계는 INF-009 간소화 절차를 사용한다. [R08, R09]
- 과거 DPI/물리 신원·보조 도구 바이트 NOT_VERIFIED, Q12/EXIT 등 NOT_CAPTURED, requested_exit NOT_PROVIDED와 실패 이력은 사실대로 유지한다. 실제 새 신뢰성 문제의 영향 행만 검토한다.

**현재 PM-024 갱신 범위**는 [Stage 3 최종 인수](https://github.com/wisberry2022/MetroManager/issues/186#issuecomment-7250711796)의 문서 반영과 W09 계획·부서 요청이다. PM-021/022/023의 과거 결정·권한은 당시 범위로 보존한다. 이번 Commit/Push/PR 승인 및 별도 main 병합 대기는 [PM-024 티켓](tasks/PM-024_STAGE3_CLOSEOUT_W09_PLAN.md)을 따른다. F-08 실제 적용·최종 규격과 전체 MVP는 후속이다.

## 9. 공식 근거

- **R01 — Stage 2 최종 인수:** [Owner 결정·#141 종료](https://github.com/wisberry2022/MetroManager/issues/141#issuecomment-6892772104), [PR #144](https://github.com/wisberry2022/MetroManager/pull/144), [S2 인수표](STAGE2_ACCEPTANCE_MATRIX.md). merge `96c51ae6c3352195b9a8e8b89f92dd51c13be81c`; PM-019의 승인 대기 문구는 작성 당시 이력.
- **R02 — DEV-025 공급:** [PR #143](https://github.com/wisberry2022/MetroManager/pull/143), [결과](../engineering/tasks/DEV-025_RESULT.md), [상세 보고](../engineering/evidence/DEV-025_F08_REPORT.md), [실행 JSON](../engineering/evidence/DEV-025_F08_VALIDATION.json), [Design 입력/RD 기준](../design/tasks/DSG-008_DEV025_SAMPLES.md). head `8bd236957f5adcf50aeb418cbaa617779eb8241a`, merge `dc3c049134fb45764560e47116b3332bc2f5624d`. 정상자동497, 스크립트 렌더53조건과 실제 GUI M01~M06/7캡처, 짧은 Debug22조건/2639프레임은 각각 별개. [policy](https://github.com/wisberry2022/MetroManager/actions/runs/43697720036)·[department-policy](https://github.com/wisberry2022/MetroManager/actions/runs/43697720029) SUCCESS. 최종 FPS/다른PC/export/Design 수용을 뜻하지 않음.
- **R03 — Track B/DEV-026:** [#92](https://github.com/wisberry2022/MetroManager/issues/92), [#97](https://github.com/wisberry2022/MetroManager/issues/97), [#104 HOLD 후속](https://github.com/wisberry2022/MetroManager/issues/104#issuecomment-6891486517), [RP 대조표](../design/tasks/DSG-008_DEV026_RESPONSE_AND_P06_P07_RECOMPARE.md). 과거 실험 NOT_RUN은 R02로 갱신한다. DEV-026의 과거 HOLD와 이번 Stage 3 편입/착수 준비는 §2.1로 구별하며 최종 F-08 규격 미확정은 유지.
- **R04 — MVP 승인 원본:** [Gate 2](../planning/PLN-001_GATE2_FINAL_APPROVAL.md), [C v0.7](../planning/PLN-001-C.md), [D v0.9](../planning/PLN-001-D.md), [DATA v1.4](../planning/PLN-001_GATE2_DATA_v1_DRAFT.md), [PLN-005 결과](../planning/tasks/PLN-005_RESULT.md). 파일명의 DRAFT만으로 최신 승인 절을 미결로 되돌리지 않음.
- **R05 — 후속 경로:** [PM-014](PM-014_STAGE2_VS01_EXECUTION_PLAN.md) §1.3/§6/§7, [DEV-006 W04B·VS-02 계획](../engineering/gate3/DEV-006_DEVELOPMENT_PLAN.md). DEV 계획은 기술 입력이며 새 실행 권한은 아님.
- **R06 — 검수 운영:** [PM-015](GUI_REVIEW_PROTOCOL.md), [부서 협업](../engineering/DEPARTMENT_WORKFLOW.md), [HQ 운영 규정](../governance/HQ_OPERATING_RULES.md). 운영 규정 서식 DRAFT와 승인된 Owner 정책을 구별.
- **R07 — 담당:** [등록부](../infra/agents/registry.json). 현재 ACTIVE ID를 확인하되 물리 신원·개별 권한 인증이나 새 역할 등록으로 사용하지 않음.
- **R08 — 원본/백업:** [#138 수용](https://github.com/wisberry2022/MetroManager/issues/138#issuecomment-6891410426), [#139 Owner 결정](https://github.com/wisberry2022/MetroManager/issues/139#issuecomment-6891629210), [#141 최종 이월 기록](https://github.com/wisberry2022/MetroManager/issues/141#issuecomment-6892772104).
- **R09 — 간소화 인계:** [INF-009](../infra/tasks/INF-009_LIGHTWEIGHT_SUCCESSION.md), [전환 규정](../infra/agents/REGISTRY_TRANSITION_RULES.md). 통상 Owner 전환 지시+후임 인수 확인, 불필요한 반복 시험/PM 확인/Owner 재승인 생략. 정확한 효력 시각·실제 기록·Git 권한 경계 유지.

본 HQ 작업의 게임 자동검사·Godot 로드·GUI/플레이·프로파일·빌드/export·백업 복구는 **NOT_RUN**. 이번 비공개 원본 전체 재해시·물리환경 인증은 **NOT_VERIFIED**. 부서의 G01-A 및 이름 정적 PASS는 공식 결과를 재사용하며 HQ의 새 Design 심사가 아니다. 게임 명세 변경 필요 없음. 이번 PM-023은 Owner가 이미 확정한 수용 결정과 기존 증거의 문서 반영이며 HQ의 새 게임/GUI 실행 판정이 아니다.

- **R10 — F-08 최신 결정 계보:** [#97 기술 종료](https://github.com/wisberry2022/MetroManager/issues/97#issuecomment-7052796254), [PR #157](https://github.com/wisberry2022/MetroManager/pull/157) merge `c5000c7094f987a84beb10b2ac2b9219117ceee9`, [Track B 전달](https://github.com/wisberry2022/MetroManager/issues/92#issuecomment-7057347487), [Owner O-01~07 결정](https://github.com/wisberry2022/MetroManager/issues/92#issuecomment-7057405335). 심사·선택안 원본은 위 merge SHA에 고정. 기존 `OPTIONS_NOT_APPROVED`는 승인 전 이력. 출처 보고 REPORT_ONLY/MANIFEST_NOT_FOUND를 인증 PASS로 바꾸지 않음.
- **R11 — DEV-026 최신 한정 수용:** [Owner 승인](https://github.com/wisberry2022/MetroManager/issues/104#issuecomment-7057161624), [PR #158](https://github.com/wisberry2022/MetroManager/pull/158) merge `74cd75045feb1369aa429feaec64fd3558c14813`, [DEV 결과](../engineering/tasks/DEV-026_RESULT.md). 문서 병합 SHA이며 새 제품 시험 SHA가 아님. 기존 시험본 `ae614d922c837eddf4e615fda985bd978e217461`의 관측 한계·원본 PARTIAL 보존.

- **R12 — PM-022 현재 결정:** [Owner/HQ 기록](https://github.com/wisberry2022/MetroManager/issues/146#issuecomment-7236141995), [상세 인수표](STAGE3_S3_12_ACCEPTANCE_SCOPE.md), [DI-03 실행 요청](requests/PM-022_DI03_DEPARTMENT_REQUESTS.md), [티켓](tasks/PM-022_S3_12_DI03_TRANSITION.md). 과거 계획의 HOLD/미공급 표현보다 최신 결정·행별 증거를 우선한다.

- **R13 — PM-023 현재 수용:** [Owner 결정](https://github.com/wisberry2022/MetroManager/issues/185#issuecomment-7248753844), [HQ 잔여](https://github.com/wisberry2022/MetroManager/issues/186#issuecomment-7248776940), [#104 공급/상위 수용 갱신](https://github.com/wisberry2022/MetroManager/issues/104#issuecomment-7248785290), [최종 증거표](STAGE3_FINAL_EVIDENCE_MATRIX.md). 이전 DI-03/S3-12 대기는 해소; F-08·S3-11/전체 MVP는 별도.

- **R14 — PM-023 후속 결정·실행:** [OD-PM023-01~03](https://github.com/wisberry2022/MetroManager/issues/186#issuecomment-7249906985), [실제 G01/F01 결과](https://github.com/wisberry2022/MetroManager/issues/186#issuecomment-7250190238), [#186 최신 취합](https://github.com/wisberry2022/MetroManager/issues/186). 상세 실행/해시는 최종 증거표 M15~19·§2.1을 따른다.
- **R15 — 이름 승인·공급·Design:** [PR #196](https://github.com/wisberry2022/MetroManager/pull/196), [12행 정본](https://github.com/wisberry2022/MetroManager/blob/4ba23f58e99073b8fa3f07ce93f01fef457ca3f4/docs/planning/PLN-024_MVP_STATION_NAMES_APPROVED.md), [#92 공급](https://github.com/wisberry2022/MetroManager/issues/92#issuecomment-7250256914), [#97 정적 PASS](https://github.com/wisberry2022/MetroManager/issues/97#issuecomment-7250273323). 제품 적용 Stage 3 이후·MVP 최종 인수 전.
- **R16 — 최신 범위 분리:** [PR #197](https://github.com/wisberry2022/MetroManager/pull/197)은 POST-MVP 기획 3문서 변경, 현재 구현/부서 검토 착수 아님. [PR #194](https://github.com/wisberry2022/MetroManager/pull/194)의 Design 현 담당 AGT-DSG-0005와 과거 담당 판정을 구분한다.

### PM-024 후속 상태

[#186](https://github.com/wisberry2022/MetroManager/issues/186#issuecomment-7250711796)·[#104](https://github.com/wisberry2022/MetroManager/issues/104#issuecomment-7250723250)·[#139](https://github.com/wisberry2022/MetroManager/issues/139#issuecomment-7250731327)은 해당 범위 CLOSED다. 원 PARTIAL/미관측과 백업·복구 의무, #92의 F01/F03 적용 시점을 유지한다. 문서 작성/제출 승인과 후속 제품 실행·전체 MVP/배포 승인은 구분한다.
