# PM-022 / PM-023 — S3-12 최종 수용·증거 및 후속 범위

- 작성: HQ / AGT-PM-0002. PM-022 최초 2026-11-28; PM-023·PM-024 갱신 2026-11-29 KST.
- 상태: **DI03_PRODUCT_OWNER_ACCEPTED / DEV027_DONE / S3_12_OWNER_ACCEPTED / S3_11_OWNER_ACCEPTED / STAGE3_DONE**.
- 확인 main: `6f23cb80b05fa10118d9644e1e58e0bf1d6ed144`. [Owner 최종 결정](https://github.com/wisberry2022/MetroManager/issues/185#issuecomment-7248753844), [최종 증거표](STAGE3_FINAL_EVIDENCE_MATRIX.md), [PM-023 갱신 범위](tasks/PM-023_STAGE3_EVIDENCE_UPDATE.md). 과거 시험 SHA는 원 실행으로 보존한다.
- [Owner 결정 기록](https://github.com/wisberry2022/MetroManager/issues/146#issuecomment-7236141995), [PM-022 승인·범위](tasks/PM-022_S3_12_DI03_TRANSITION.md), [부서별 실행 요청](requests/PM-022_DI03_DEPARTMENT_REQUESTS.md).
- 후속: [DI-03 #185](https://github.com/wisberry2022/MetroManager/issues/185), [HQ 최종 인수 #186](https://github.com/wisberry2022/MetroManager/issues/186), 기존 [RP/EX #104](https://github.com/wisberry2022/MetroManager/issues/104), [F-08 #92](https://github.com/wisberry2022/MetroManager/issues/92). #146은 원 협의/비의존 검수 기록으로 종료하고 이 링크에서 잔여를 관리한다.

## 1. 적용 결론

**Owner가 DI-03 제품 수용·#185 종료, 기존 비의존 한정 종료를 합친 DEV-027 전체 DONE과 S3-12 최종 인수를 확정했다.** [2026-11-29 결정](https://github.com/wisberry2022/MetroManager/issues/185#issuecomment-7248753844)에 D1~D5·PR189~191·기획/Design·필수 CI를 연결했다. #185는 CLOSED/completed이며 DI-03/HOLD·S3-12 승인 대기를 다시 적용하지 않는다.

N01~14/E01~08의 기존 비의존 수용과 아래 E09~11/D01의 DI-03 실제 공급·기능/표시/직접 영향 수용을 합친다. **S3-11/Stage 3도 최종 수용 완료**다. [Owner 결정](https://github.com/wisberry2022/MetroManager/issues/186#issuecomment-7250711796)·[PM-024 종료 기록](PM-024_STAGE3_CLOSEOUT.md)에 AC/VP·G01~07과 이월을 연결했다. 전체 MVP는 [W09 실행 계획](PM-024_W09_EXECUTION_PLAN.md)으로 추적한다.

- 원 Track B B06-02/OVERALL_PARTIAL·C01~05·OS RACE INCONCLUSIVE와 P07 일반 재진입/저장 문맥 구분은 보존한다. Owner의 상위 수용은 과거 미관측을 PASS로 소급하는 행위가 아니다.
- 신규 DI-03 직접 영향 RP/EX·소속·표현 판정은 AGT-DSG-0004가 수행했다. 기존 A/B 저자·판정을 변경하지 않으며 현재 추가 독립 GUI·제품 수정 요청은 없다.
- F-08은 #92/F01~04에 별도 유지한다. O01~07 및 S1/E1/F1/N1/A1/P1 선택은 완료; 실제 공급·규격·적용/이월 시점은 별도다.
- EX-05 소비 fixture·EX-16 일반 S01 가짜 대기 제외·EX-18 격리 외부역, 기존 자연 VS-02 및 국소 입력 수용 범위를 유지한다.

## 2. 증거 식별과 SHA 계보

표의 E번호는 다음 고정 근거를 뜻한다. 문서 게시 SHA, 제품 시험 SHA, 미커밋 실행의 base+파일 해시는 서로 바꾸어 쓰지 않는다. 각 실행·자동 단언·캡처·해시 대조 건수를 합산하지 않는다.

| 증거 ID | 시험본·수행 식별 | 근거와 수용 범위 |
| --- | --- | --- |
| E01 | DEV-026 독립 검수 제품 `ae614d922c837eddf4e615fda985bd978e217461` | [Owner 한정 수용·P07 구분][O26], [Track B 원 판정][B26], [DEV 행별 EX/RP 증거][EV26]. 기존 DEV 자동 334/158/322/266과 독립 GUI·심사를 각각 원 수행으로 재사용 |
| E02 | P3-A 검토 고정본 `cc8814097634013be8df8b27f166bdee09c7bac6`; DEV 자동 실행은 base `97cc5472f11a97d5f7d7c1b89dc12edeace36e1f` + JSON의 source_sha256 | [Track A P3-A L2 한정 수용][A3A], [Track B P3-A 정적 의견][B3A], [L2 실행 JSON][J3A]. 실제 Session/Pipeline의 비의존 공급 수용이며 제품 화면·자연 GUI 수용과 구분 |
| E03 | P3-B/자연 VS-02 독립 시험 `37596bd6d646f9d0454280477e60a2e652f06613` | [Track A 자연 VS-02][AN], [Track B 18행 한정 수용][BN]. A seed2의 동일 P-A 사업: 정상 RNG sample50/draw1 → 표준 공사 → 시범/안전 → 개통 → 일4 실제 완료통행4852/운임485200/운영비108000/서비스1080분 → 후보 조회·보고 복귀. B의 별도 실행 수치와 섞지 않음 |
| E04 | P3-B DEV 자동 실행 base `1a24e3346d0ec46ca692fe54d5de5656913c3450` + [JSON][JSCREEN]의 실행 소스 해시 | [화면 통합 증거][SCREEN], [공동 GUI 매핑][GUI]. View225/영향회귀3120 및 정상 RNG·무효과·guard·표시 fixture. 자연 GUI나 새 HQ 실행이 아님 |
| E05 | PR #177 독립 시험 `b0447defe57abe173d10dcc05784f79313ff69ca` | [Track A K01][A177], [Track B K01][B177]. K01-12/13/14 지정 키보드 경로·계약/설득 입력, K01-04 마지막 행 전체 가시성과 안정 읽기 한정 수용 |
| E06 | PR #178 독립 시험 `03c7d9346f49eb04347343e6e7f510cf9f549d47`; DEV 전후 실행 base `b0447defe57abe173d10dcc05784f79313ff69ca` + [JSON][JKEY] 해시 | [Track A][A178], [Track B][B178]. 키5행+End→Home. DEV 집중209/6→209/0; A 독립 stdout209/0과 JSON208/0은 저장 성공 단언 전후 차이. B는 기존 자동 근거 심사로 신규 자동0 |
| E07 | PR #182 독립 시험 `d0f49eb33ec6bd0efebf5352de315b4b16a3ae07`; DEV 전후 실행 base `b4010d4169b7c66a833820ee03905ffd242ff84a` + [JSON][JWHEEL] 해시 | [Track A][A182], [Track B][B182]. 휠6행+세로 바 위 휠1행, P05 무입력 복귀, 키보드 재무→제안 가시 복귀. DEV 집중253/7→253/0, 전체890/0·운영271/0·공사898/0·S01334/0·로드. A 독립 stdout253/0과 JSON252/0은 같은 실행의 저장 성공 단언 차이 |
| E08 | DEV 재무 클릭·키보드 왕복 시험 base `556d04e7cf420c883838ea2bf0416fab42bc36c0` + 계측 Host; 공개 기록은 PR #184 | [공동 잔여표 §9][RES], [A 문서 검토][A184], [B 원 로그·diff·해시 대조][B184]. 하나의 GUI 프로세스에서 왕복2개. 원 Host `33e13c7feb0746309b27dbefea18f07c9cc5318862ce7eec32a086198cde033f`, 계측 Host `b73beaec2edd5fdeedca3656a7d69b65f449d55caa09c694df66e518f0ca26a1`, 로그 `776250fa5fccbbbe6b959353e2db1534f3f7dce94af99d0a0d7958215d8adf01` |
| E09 | PR189 모델 실행 base `a1e2534232e4cc71425a47c530240625784c0ae9` + 소스 해시; merge `0c5dc3935261a70661ca98c7889a953a9d7b64ad` | [DEV 실제 공급](https://github.com/wisberry2022/MetroManager/issues/185#issuecomment-7237733946)·[Planning 의미 대조](https://github.com/wisberry2022/MetroManager/issues/185#issuecomment-7237834861): D01-01~05, 1930/0·로드0. M10의 고정 source/실행 범위 재사용 |
| E10 | PR190 기능 GUI 시험 `a80ed537491ac88108c566fb17794965f6765e87` | [기능4행 한정 수용](https://github.com/wisberry2022/MetroManager/issues/185#issuecomment-7247861183). DEV Control243/View888은 독립 GUI와 별개. 같은 슬롯 하단 표시 잔여는 E11에서 해소 |
| E11 | PR191 표시 GUI 시험 `7ca1f3c5beb40cddcd43b0e9b9596667737d7a20` | [표시3행 한정 수용](https://github.com/wisberry2022/MetroManager/issues/185#issuecomment-7248631766)·[직접 영향 RP/EX 충분성](https://github.com/wisberry2022/MetroManager/issues/185#issuecomment-7248656058). 새 명령 전 실제 접수/실패 표시. 과거 내부/정확 분 미관측 유지 |

E08은 원 제품과 바이트 동일한 무계측 실행이 아니다. Track B는 입력/복원 분기·scroll 대입·대기 frame·모델 명령의 변경이 없음을 대조했지만, 계측의 미세 타이밍 영향은 NOT_VERIFIED다. Track A는 원 로그를 직접 읽지 않은 사실을 유지한다. HQ도 이 로컬 원 로그를 새로 재검증한 것으로 기록하지 않는다.

PR #182 시험본에서 PM-022 작성 당시 main `1c4481187980fe6b37de0fec8e0019f2736ce1f2`까지 [비교][CMP]는 Planning 문서3개와 DEV 공동 잔여표1개뿐이다. 제품·씬·데이터·검사 변경이 없으므로 E07을 최신 main에서 새로 실행했다고 바꾸거나 SHA 진전만으로 반복하지 않는다. 이전 시험본에서 #177/#178/#182로 이어지는 Host 변경은 해당 후속 검증·회귀에 한정하여 연결한다.

## 3. S3-12 필수 행과 현재 충족 범위

N행은 **현재 비의존 인수 범위의 필수 기능·통합 기록**이다. `REUSE_READY`는 기존 부서 증거의 대응 상태다. OD-S312-01의 비의존 한정 종료에 이어 2026-11-29 S3-12 Owner 최종 수용이 확정됐다. N행의 원 부서 판정을 새 개별 GUI PASS로 바꾸지는 않는다. 조건별 OS 직접 관측 한계는 §4에 별도 보존한다. 아래 E번호 링크의 시험 SHA를 각 행에 적용한다.

| 행 ID·DEV-026 대응 | 필수 여부·범위 | 시험 SHA·증거 | 담당 Track의 기존 판정 | 남은 공백 | HQ 처분안 | 담당·적용 시점 |
| --- | --- | --- | --- | --- | --- | --- |
| S3-12-N01 · EX-01/02/09/10/17/20 · RP-01/02/08 · X-01/03/06/07 | 필수: root/지역 오류 분리, 독립 유효값·행동 유지, 누락0치환 금지 | E01 [EX/RP 증거][EV26] + E04 [B04 자동][JSCREEN] | B: DEV-026 Owner 한정 수용 유지. A/B: W04B 관측 범위 수용; L08의 신규 OS 주입은 별도 | W04B 모든 오류의 OS 직접 관측은 NOT_RUN | REUSE_READY. 자동 guard/복구와 기존 가시 수용 재사용, 새 전수 주입 없음 | DEV 근거 / B 예외·A 기능 / 현재 범위 취합 |
| S3-12-N02 · EX-03/18 · RP-07/08 · X-06 | 필수: 빈 계획·명시 선택·정보 열람/편집 분리·기존 후보 유지 | E01 + E03 B01-01~05 + E04 map_list_read_effect0/locked_read_effect0 | A 기능·B 정보/표현의 한정 수용 | 실제 전체 역명은 별도 F-08 공급. 외부역은 격리 fixture | REUSE_READY. EX-18을 자연 제품 사례로 확대하지 않음 | DEV/A/B / 현재 범위; 이름은 F03 |
| S3-12-N03 · EX-04~08 · RP-01/02/08 · X-02 | 필수: 미계산/0/실패/이전 값 구분, 낡은 결과 차단 | E01 + E02 L2 + E04 zero_fixture_valid/zero_is_number/failed_fixture_valid/failed_is_not_zero | A: 공급·현재/이전 기능 한정 수용. B: 기존 자동/표시 fixture 재사용 | 자연 유효0·예측 실패의 새 OS 관측 NOT_RUN | REUSE_READY. EX-05 CALCULATING은 소비 fixture만; 동기 제품에 가짜 대기 추가0 | DEV/B·A / 현재 범위; 표현 변경 시 해당 행 |
| S3-12-N04 · EX-11/12/19 · RP-05/06 · X-04/05 | 필수: 보고 없음/실패/유효0, 선택일·보고키·확인 사본, 조회 무효과 | E01 fixed_day_after_midnight/old_confirmation_no_effect + E03 일4 보고·왕복 | B: Owner 승인된 P07 구분, 일4 저장 문맥 수용. A: 같은 사업 실제 보고·후보 흐름 | 고정일1 비영점 중첩 OS는 C02. 재무→제안은 P07 내부 보고 복귀 증거가 아님 | REUSE_READY. 일반 재진입의 상시 스크롤 기억을 새 요건으로 추가하지 않음 | DEV/B·A / 현재 범위; C02 별도 |
| S3-12-N05 · EX-13/14/15/19 · RP-03/04/08 · X-05/07 | 필수: 실행 귀속·현재/과거·미상 사유·옛 callback/판 거부 | E01 + E04 old_scope_discard/retired_callback_no_effect + E06/E07 old_scope/replace 회귀 | B: 자동·소스 기술 근거 재사용, OS 내부 가시성 한계 유지. A: 기능 무효과 연결 | 내부 callback/재binding 전 과정을 독립 OS에서 직접 보는 것은 NOT_VERIFIED | REUSE_READY. 기능 차단 계약은 필수, 모든 내부값의 OS 재관측은 현재 필수 아님 | DEV/B / 현재 범위 및 수명 변경 영향 시 |
| S3-12-N06 · EX-16 · RP-08 · X-07 | 필수: 실제 W04B 요청/등록/접수·효력 구분; 일반 S01 가짜 pending 제외 | E02 UI04~07 + E03 B02/B03 + E04 office·pending 표본 | A/B: 자연 도달 상태의 현재/당시·허용 행동 한정 수용 | 모든 대기 분기를 자연 전체 E2E로 반복한 것은 아님 | REUSE_READY. EX-16 일반 S01 제외를 W04B 실제 대기 면제로 전용하지 않음 | DEV/A·B / 현재 범위 |
| S3-12-N07 · RP-08 · X-01/05/07 · UI01~14 | 필수: 실제 W04B 공급과 화면 소비 연결 | E02~04 + E09~11 | 기존 A/B 비의존 수용 + AGT-DSG-0004 DI-03 기능/직접 영향 수용 | 과거 UI11 종속/UI12 미공급은 D01로 해소 | **OWNER_ACCEPTED_IN_S3_12**. 원 실행별 수용 범위 보존 | DEV·Planning·Design / 2026-11-29 Owner 최종 수용 |
| S3-12-N08 · RP-04/05/06/07/08 · X-05/06/07 · UI13~14 | 필수: 동일 사업 계약·지급→P05→운영·유효 보고→후보·보고 복귀 | E03의 동일 P-A 자연 VS-02; E04 자동 체인은 보조 | A: 자연 관측 PASS. B: B05-01~04 실제 읽기/복귀 한정 수용 | 마지막 OS 내부 카운터 C01, 일1 C02. 실제 두 번째 수주 요구 없음 | REUSE_READY. S3-06/08에도 같은 증거를 관측 범위로 공동 연결 | DEV/A·B / 현재 인수; 전체 재완주0 |
| S3-12-N09 · RP-07 · X-06/07 · K01 | 필수: 지정 접근 경로·가시 포커스·마지막 행 | E05 K01-12/13/14·K01-04 | A/B 지정 경로 수용 완료. 원 FAIL/PARTIAL은 당시 기록 보존 | 모든 Control×상태×키 인증은 아님 | REUSE_READY. 지정 수용 경로 재검수 없음 | DEV/B 접근·A 행동 / 현재 인수 |
| S3-12-N10 · RP-04/07 · X-06/07 · F04 키 | 필수: 유효 새 읽기를 옛 복원이 덮지 않음 | E06 키5행·End→Home + E07 회귀 | A/B 결정적 순서 계약 한정 수용 | OS1~2frame 경쟁은 C01 | REUSE_READY. 0/215/430은 fixture 값; 키5행을 미수정으로 되돌리지 않음 | DEV/B 읽기·A 효과 / 현재 인수 |
| S3-12-N11 · RP-04/07 · X-06/07 · F03/F04 휠 | 필수: 유효 바깥 휠6행과 바 위 휠1행 보호, 내부/clamp 분리 | E07 휠7경로·253/0 및 W-G01/02 | A/B 읽기 보호·실제 관측 한정 수용 | 바 드래그 전부·모든 OS 타이밍 인증은 아님 | REUSE_READY. null-owner라도 유효 휠 이동2행은 보호 대상. End 미소비2행의 정확한 시점 비적용과 구분 | DEV/B·A / 현재 인수 |
| S3-12-N12 · RP-04/07 · X-06/07 · P05/재무 키보드 복귀 | 필수: 저장된 유효 문맥·위치·가시 포커스 복귀 | E07 P05 A062→064/065, B055→057/058; B067→070/071 키보드 재무 복귀 | A: P05 반환 포커스 한정 해소. B: P05/키보드 재무 가시 복귀 수용 | P05 반환 별도 수치·엔진 첫 frame 미측정. 출발1055를 반환 실측값으로 쓰지 않음 | REUSE_READY. 새 입력 전 무입력 가시 복귀와 자동 수치 근거를 조합 | DEV/A·B / 현재 인수 |
| S3-12-N13 · RP-04/07 · X-06/07 · 재무 클릭 보충 | 필수 계약의 보충: 실제 저장 시점의 값 복원 | E08 클릭 전79→focus획득62→저장62→복원62, owner open_finance; 키보드62→62 | A: 문서/diff 검토. B: 원 로그·계측 diff/해시 직접 대조. **DEV_SUPPLEMENT_REVIEWED** | 과거 계약·지급 후 B 실행과 다른 초안/revision 상태; 계측 타이밍 한계 | REUSE_READY_SUPPLEMENT. DEV 경로만 인정, 과거 B 클릭은 C03. 현재 추가 독립 GUI0 | DEV 공급/B 정합·A 문맥 / 현재 인수 보충 |
| S3-12-N14 · EX-15 · RP-05/06/08 · X-05/07 · 무효과/RNG | 필수: 조회·읽기·중복 입력에 추가 추첨·계약·지급 없음 | E02 pending_duplicate_same/persuasion_duplicate_no_draw/no_duplicate_payment/next_no_effect; E04 candidate_query_no_rng/no_payment/reading_roundtrip_effect0; E03 QUERY·화면 | A: 내부 OS 한계 보존하며 기존 자동·QUERY 재사용. B: 관측/자동 경계 유지 | 마지막 왕복 뒤 raw counter·일부 seed OS RNG 미수집 | REUSE_READY. 마지막 과거 수치의 복원이 현재 기능 계약의 필수 증거는 아님. C01에 보존 | DEV/A / 현재 인수 및 RNG·명령 변경 영향 시 |
| S3-12-N15 · S3-11 연결 | 필수: 증거·CI·부서 판정·잔여 처분 | E01~11, Owner 최종 결정, 최종 증거표 | 기존 부서 한정 판정 보존·상위 S3-12 Owner 수용 | S3-11/Stage 3·G01/G02/G07 최종 수용 완료; 전체 MVP 후속 | **S3_12_OWNER_ACCEPTED / S3_11_OWNER_ACCEPTED** | HQ/Owner / #186 최종 인수 완료 |

검증 묶음 X-01~07은 반복 횟수가 아니다. EX-01~20·RP-01~08 모두 위 행으로 연결되지만, 전체 조합·전체 제품의 GUI PASS를 뜻하지 않는다. 현재 새로운 비의존 필수 구현/GUI 보완 행은 **특정되지 않음**이며, 미관측 행의 공식 처분은 승인된 다음 절과 §6을 따른다.

## 4. 관측 한계의 필수 여부·보완 조건

다음 처분은 OD-S312-02로 승인됐다. `비필수`는 과거 관측을 PASS로 바꾸거나 기능 계약을 없앤다는 뜻이 아니다. 특정 OS 상태까지 포함하는 더 넓은 인수 범위를 결정하면 그 상태에만 증거를 추가한다.

| 행 ID | 현재 상태·근거 | 이번 인수의 승인된 필수성 | 처분·담당·재개 조건 |
| --- | --- | --- | --- |
| S3-12-C01 | OS RACE **INCONCLUSIVE**. 마지막 후보 왕복 raw counter·seed0/8/1 OS RNG **NOT_VERIFIED**. E03/E04/E06/E07 | 읽기/명령/RNG 기능 계약은 필수이며 N05/N10/N11/N14의 자동·QUERY·GUI 조합으로 원범위 충족 근거 확보. 정확한 OS1~2frame 동기화·이미 끝난 실행의 raw 수치 회수는 별도 필수로 추가하지 않음 | 한계 보존·신규 실행 없음. DEV 원자료/A 기능·B 순서 계약. 실제 반대 증거 또는 해당 입력/RNG/지연 경로 변경 시 영향 필드·시점만 재개방. OD-S312-02 승인 완료; #104 추적 |
| S3-12-C02 | B05-05 고정일1·비영점 중첩 문맥 복귀 **PARTIAL / NOT_RUN**. E01/E03의 일4로 대체 불가 | 현재 비의존 한정 인수에는 이 정확한 OS 조합을 새 필수로 추가하지 않음. FIXED_DAY 의미·사본 검사·공통 복귀 계약은 N04/N05/N12에서 필수 유지 | OD-S312-02 **비차단 처분 승인 / 원 상태 보존**; #104 추적. DEV/B가 관리. 이 조합을 포함한 P07 포괄 수용 또는 해당 날짜/중첩 복귀 코드 변경 전, day/key·비영점 저장/반환·owner·무입력 상태만 국소 대조. 일4 재완주0 |
| S3-12-C03 | 과거 B 계약·지급 후 클릭의 정확 저장/반환값·순서 **PARTIAL / NOT_VERIFIED**. E07 원본 유지, E08은 초안 상태 보충 | 공통 저장 기전·관측 문맥 수용은 충분한 근거가 있음. 과거 계약 후 클릭의 정확한 수치를 직접 입증하는 별도 조건은 이번 한정 인수에 추가하지 않음 | OD-S312-02 **비차단 처분 승인 / 원 상태 보존**; #104 추적. 현재 추가 독립 GUI 요청 없음. 향후 해당 계약 후 상태까지 정확 수치 인수를 요구하면 DEV/B가 클릭 직전→focus→저장→복원4시점의 scroll/owner·사업/계약/지급 문맥만 특정. E08의62로 과거 수치를 채우지 않음 |
| S3-12-C04 | L08/L10 신규 OS 오류 주입 **NOT_RUN**; 내부 callback/옛 scope 독립 OS 가시성 **PARTIAL/NOT_VERIFIED** | N01/N03/N05의 실제 자동·표시 fixture·변경 영향 회귀로 기능 계약을 대조. 모든 내부값의 OS 노출/신규 runner는 현재 필수 아님 | DEV/B 기존 증거 재사용. 표현·guard·수명에 반대 증거/직접 변경이 있을 때 해당 필드만 보완. 소비 fixture를 자연 발생 PASS로 확대0 |
| S3-12-C05 | 과거 helper/UID 실행 시점 동시 해시 **NOT_PROVIDED**; A 패킷 cache66개 후속 부재의 원인/시점 **NOT_VERIFIED**; 기존 오류·DPI 한계 | E07의 A 고정본 재실행·B 원증거 심사 등 현재 사용 가능한 근거와 구분한 출처 한계. 현재 수용을 막는 증거 훼손으로 판정한 부서 근거 없음 | 원본/정정·시점별 검증 주체 보존. 과거 해시를 생성했다고 하지 않음. 실제 사용하는 증거가 접근 불가/불일치하면 그 의존 행만 재검토. 원 보관 담당/DEV·Design |

**비의존 수용 범위에는 추가 구현·새 GUI·새 runner를 요구하지 않는다.** DI-03의 신규 구현·검증은 E09~11로 수용됐고 #185가 종료됐다. 부서 착수 요청은 이력으로 보존한다. 아래 기존 근거 연결로 부족분을 확인했으며, 새로운 필수 공백이 특정되는 경우에만 다음 형식의 한 행으로 후속 요청한다: `인수행 / 부족 필드 / 필요한 상태·시점 / 기존 증거로 부족한 이유 / 최소 관측 / 실행·Git 권한 / 완료 조건`. 과거 raw 미수집 자체를 전면 재검수 요청으로 바꾸지 않는다.

## 5. DI-03 수용 완료와 F-08 적용 시점

| 행 ID·연결 | 필수 여부·현재 상태 | 영향·담당 | 적용 시점·처분안 |
| --- | --- | --- | --- |
| S3-12-D01 · UI11 종속/UI12·W4B-15~17·RP-08·S3-05/07/09 | **PRODUCT_OWNER_ACCEPTED / DEV027_DONE**. 실제 공급·기획/기능 L2·RP/EX·독립 GUI 완료 근거 E09~11 | DEV 실제 구현/영향 회귀; Planning 의미 차이 없음; Design AGT-DSG-0004 기능·표시·소속/직접 영향 한정 수용 | 2026-11-29 Owner 제품 수용 및 S3-12 최종 인수. #185 CLOSED/completed. 추가 동일 GUI·정책 재승인 없음; 관측 한계와 F-08은 별도 |
| S3-12-F01 · F08-01·S3-10-M03 | O01/02·S1/E1/F1 유지. **Owner 현용 Windows PC·내부 검토용 지정 / OS200% 확인 / FINAL_SPEC_PENDING** | [OD-PM023-02](https://github.com/wisberry2022/MetroManager/issues/186#issuecomment-7249906985)·[배율 결과](https://github.com/wisberry2022/MetroManager/issues/186#issuecomment-7250190238). DEV 실제 환경/폰트·권리·해시/fallback 공급, Design 영향 확인, HQ/Owner 최종 채택 | 현행 기본/fallback 유지. 최종 지원 규격·새 폰트 채택/반입·검증은 **W09 품질·배포 준비부터 MVP 최종 인수 전**. 배율 관측을 물리 DPI/최종 지원 인증으로 확장하지 않음 |
| S3-12-F02 · F08-02·S3-10-M04 | O03/A1 승인, 기존 draw/Control 유지·아트 준비 완료. 실제 아트/필터 적용은 조건부 | Track B/DEV: 실제 교체 역할 선택 시 원본/export·권리·치수/위상·필터·동적 문자/포커스 영향 | 현행 유지 시 새 이미지·Theme 전면 추출 요구0. 실제 자원 교체/필터 적용 전 검증. 격리 T02 결과를 제품 아트 완료로 쓰지 않음 |
| S3-12-F03 · F08-03·S3-10-M01/M02 | **OWNER_CONTENT_APPROVED / MVP_ONLY / CONTENT_DOCUMENT_SUPPLIED / DESIGN_STATIC_REVIEW_PASS / PRODUCT_NOT_APPLIED** | Planning/Owner 승인12행·[정본](https://github.com/wisberry2022/MetroManager/blob/4ba23f58e99073b8fa3f07ce93f01fef457ca3f4/docs/planning/PLN-024_MVP_STATION_NAMES_APPROVED.md)·[#92 공급](https://github.com/wisberry2022/MetroManager/issues/92#issuecomment-7250256914)·[Design AGT-DSG-0005 공식 판정](https://github.com/wisberry2022/MetroManager/issues/97#issuecomment-7250273323). DEV payload/필드·버전/locale·승인 참조·ID/순서·오류/fallback·읽기/편집·이름판/Session 계약→Design 해당 L2 | **Stage 3 이후·MVP 최종 인수 전** 실제 제품 연결·국소 자동/GUI. S01 지도·후보/계획 목록·읽기 기본, 제안 화면 확장은 경로 특정 후 승인. 콘텐츠판 2026.11.29-approved.1, 기존 DRAFT schema 문자열은 승인 대기 아님. 콘텐츠 승인 재요청 없음 |
| S3-12-F04 · F08-04·S3-10-O06/M05 | O06/07·P1 원칙 승인. 성능 목표 결정 시점 이월은 이미 승인됨 | DEV: 현재 구조 재사용/실제 변화 경로·측정안. HQ/Owner: 목적/목표환경·부하/기간·목표. B: 표현 영향 | 전면 리팩터링·신규 벤치마크 의무0. 실제 구조 변경 시 영향 검증, 성능/배포 인수 때 목표·프로파일/export 구체화. 현재 FPS/상한 보장 없음 |

F-08의 [최신 공급 인계][FNAME]와 [MVP 선택 완료 기록][FMVP]을 우선 적용한다. 초기 공통표의 NOT_SENT·DEV_CONFIRMATION_PENDING은 당시 이력이다. **O01~07 및 S1/E1/F1/N1/A1/P1 재선택은 요청하지 않는다.** F01 지정 PC/배율과 F03 콘텐츠 승인·공급·정적 검토는 완료다. 실제 자원/환경의 잔여·지원 수치·제품 적용은 승인된 후속 시점에 추적한다. #92/F08-01~04는 OPEN, S3-10-C의 적용/이월 취합은 완료됐으며 S3-11 상위 결정도 완료됐다.

DI-03의 정책·착수 경과는 §6에 보존한다. E09의 실제 Planning 대조는 의미 차이/명세 변경 필요 NONE이며 E10/E11 제품 수용과 Owner 최종 결정으로 현재 구현·수용 대기가 해소됐다. F01~04의 신규 실행/채택 승인은 이 완료 결정으로 확장하지 않는다. 현재 Design 후속은 PR #194로 ACTIVE 등록된 AGT-DSG-0005에게 연결하고 과거 Track B 판정은 원 작성 이력으로 보존한다.

## 6. Owner 결정과 종료/후속 추적

| 결정 | 현재 효력 | 연결 |
| --- | --- | --- |
| OD-S312-01 | 승인된 비의존 구현·관측 국소 검수 한정 종료 | 2026-11-28 결정, #146 CLOSED/completed; 원 협의/검수 보존 |
| OD-S312-02 | C01~05 원 상태 보존·현재 범위의 추가 GUI 비차단 | #104, 직접 영향/반대 증거/더 넓은 주장 때만 국소 검토 |
| OD-S312-03 | DI-03 Stage 3 유지·로컬 착수 허용의 당시 결정 | 실제 실행/수용은 E09~11로 후속 완료; HOLD 해제 재요청 없음 |
| OD-S312-04 | F-08 미결 별도 유지 | #92/F01~04, 기존 방향 선택 완료. 새 규격/이월 포괄 승인 아님 |
| 2026-11-29 최종 수용 | **DI-03 제품 수용 / DEV-027 전체 DONE / S3-12 최종 인수** | [Owner 결정](https://github.com/wisberry2022/MetroManager/issues/185#issuecomment-7248753844), #185 CLOSED/completed. 이후 #186에서 S3-11/Stage 3도 수용 |

| 관리 항목 | 현재 추적·담당 | 후속 |
| --- | --- | --- |
| DI-03·DEV-027 | #185 CLOSED, DEV·Planning·Design 판정 보존 | 더 넓은 제품 주장/실제 변경·결함 때만 영향 검토 |
| S3-11/Stage 3 통합 | #186 CLOSED, HQ/Owner | [최종 결정](https://github.com/wisberry2022/MetroManager/issues/186#issuecomment-7250711796). G01/G02·CI/문서 반영·G03~05 처분 수용 완료 |
| RP/EX 관측 한계 | #104 현재 범위 CLOSED, DEV·Design | 기존 PARTIAL/NOT_VERIFIED·P07 의미 경계 보존 |
| F-08 | #92 OPEN, HQ/Owner·DEV·Design | 실제 공급·최종 규격·적용 시점/조건 정리 |
| 원본/백업 | #139 현 단계 CLOSED·기존 이월 유지 | Owner 보관·INF 지원. 새 Stage 차단 아님 |

원 Issue·댓글·저자·실행 SHA를 보존한다. 링크 기반 이관과 GitHub 네이티브 sub-issue 관계는 다르다.

## 7. S3-12·S3-11 수용과 후속

1. **완료:** N01~14/E01~08/C01~05와 E09~11/D01을 연결해 Owner가 S3-12를 수용했다. #185/DEV-027 종료를 다시 대기로 두지 않는다.
2. **증거표:** [AC-01~10·VP-01/02·11 MUST 대응](STAGE3_FINAL_EVIDENCE_MATRIX.md)을 사용한다. G01은 OD-PM023-01의 승인 방식과 M15/M16 실제 국소 GUI·자동 비교로 연결 완료됐다. 기존 자연·자동·fixture와 과거 정확 명령열 NOT_VERIFIED를 보존하며 DEV-027 재개방/전면 재검수는 없다.
3. **F-08:** G02/F01~04의 OD-PM023-02/03 결정·F01 관측·F03 공급/정적 PASS와 승인된 후속 시점을 반영했다. 기존 7개 방향/선택 재요청 없음.
4. **최종 결정 완료:** [#186](https://github.com/wisberry2022/MetroManager/issues/186#issuecomment-7250711796)에서 S3-01~12·CI·잔여 처분을 취합해 Owner가 Stage 3를 수용했다. 반복 승인은 필요 없다. 후속은 W09 계획의 실제 제품/품질 인수다.

DI-03 당시 Design 심사는 AGT-DSG-0004가 맡았으며 기존 Track A/B 판정은 원범위로 각각 보존한다. 관련 변경/새 결함/증거 신뢰성 문제가 확인될 때만 부족한 행·필드·시점을 특정한다.

### 필수 CI의 정확한 적용 범위

2026-11-28 GitHub check-runs를 조회하여 아래 제출 head의 `policy`·`department-policy` SUCCESS를 확인했다. 병합은 네 PR 모두 완료다. 동일 head의 재실행은 별도 제품 검증 수로 더하지 않는다. 비필수 출처 보고의 job success는 신원/승인 인증이나 진단 없음의 의미가 아니다.

| PR | 제출 head | policy | department-policy |
| --- | --- | --- | --- |
| #177 | `cc5727ee13c720cb59c8cab7fdc41872e961af95` | [SUCCESS](https://github.com/wisberry2022/MetroManager/actions/runs/45002424968/job/137146655729) | [SUCCESS](https://github.com/wisberry2022/MetroManager/actions/runs/45002425417/job/137146660640) |
| #178 | `f4d35a0f5c7fd96f79ff42beca084ea0e65ddb6d` | [SUCCESS](https://github.com/wisberry2022/MetroManager/actions/runs/45988023597/job/140468492217) | [SUCCESS](https://github.com/wisberry2022/MetroManager/actions/runs/45988024598/job/140468500728) |
| #182 | `e637fcf4e0b7a816c13b433c026f77c0c153257e` | [SUCCESS](https://github.com/wisberry2022/MetroManager/actions/runs/45996907154/job/140498476347) | [SUCCESS](https://github.com/wisberry2022/MetroManager/actions/runs/45996907961/job/140498483218) |
| #184 | `1f3e0a486a11e4dca6460711b927236cba903f80` | [SUCCESS](https://github.com/wisberry2022/MetroManager/actions/runs/46119866929/job/140901797095) | [SUCCESS](https://github.com/wisberry2022/MetroManager/actions/runs/46119866864/job/140901798619) |

DI-03 PR #189~191의 최종 head·필수 CI 재조회 결과는 [최종 증거표 §7](STAGE3_FINAL_EVIDENCE_MATRIX.md)에 추가했다. 위 4개 PR의 2026-11-28 기록을 새 조회/실행으로 바꾸지 않는다.

§2의 DEV 자동검사·로드·실제 GUI·독립 실행·Design 심사는 원 수행자의 기록이다. HQ가 이번에 실행한 것으로 표시하지 않는다.

## 8. 이번 HQ 검증과 한계

- PM-023은 최신 main/Owner 결정·부서 판정·고정 Git 문서/JSON/검사 소스를 대조해 현재 수용 상태와 증거 연결을 갱신했다. [PM-023 결과](tasks/PM-023_RESULT.md)에 변경·검사·한계를 기록한다. PM-022 당시 API 제출/검증은 [기존 결과](tasks/PM-022_RESULT.md)로 보존한다.
- 이번 HQ 신규 게임 자동검사·프로젝트 로드·GUI/독립 실행·빌드/export·성능·백업 복구 **NOT_RUN**, 원본 ZIP 전체 재해시·물리 환경/신원 재인증 **NOT_VERIFIED**.
- 실제 게임 명세 변경 요구 **NONE**. DI-03·DEV-027·S3-12는 수용 완료, S3-11/Stage 3도 최종 수용됐고 F-08 규격/적용·전체 MVP는 후속이다. 문서 갱신을 새 부서 PASS나 Git 권한으로 해석하지 않는다.
- 현재 작업은 별도 HQ worktree의 로컬 파일 갱신이다. 공유 데이터2개와 제품/검사·타 부서 원본을 보존했다.

## 9. 공식 근거

- [기존 HQ S3-11/12 및 S3-10 인수 기준][S3]
- [부서 공통 GUI 검수·증거 재사용 지침][PROTOCOL]
- [DEV 공동 잔여 처분표 — §2~7 과거 상태와 §8~9 후속을 함께 적용][RES]
- [DEV-026 EX20/X7 검증 대응표][PLAN26]
- [DEV-026 RP 계약·P07 승인 후속][CON26]
- [DEV-027 DI-03 승인 의미·후속 범위][PLN]
- [F-08 O/M 적용표][F08] / [MVP 선택 완료][FMVP] / [이름·아트 기준 수신 완료 및 실제 공급 잔여][FNAME]

아래 링크는 고정 SHA 또는 공식 댓글 정본이다. 후속 자료가 생기면 새 판정을 덧붙이고 과거 실패·PARTIAL·NOT_RUN을 소급 덮어쓰지 않는다.

[S3]: https://github.com/wisberry2022/MetroManager/blob/1c4481187980fe6b37de0fec8e0019f2736ce1f2/docs/hq/PM-020_STAGE3_EXECUTION_PLAN.md
[PROTOCOL]: https://github.com/wisberry2022/MetroManager/blob/1c4481187980fe6b37de0fec8e0019f2736ce1f2/docs/hq/GUI_REVIEW_PROTOCOL.md
[RES]: https://github.com/wisberry2022/MetroManager/blob/1c4481187980fe6b37de0fec8e0019f2736ce1f2/docs/engineering/gate3/DEV-027_RESIDUAL_DISPOSITION.md
[CMP]: https://github.com/wisberry2022/MetroManager/compare/d0f49eb33ec6bd0efebf5352de315b4b16a3ae07...1c4481187980fe6b37de0fec8e0019f2736ce1f2
[O26]: https://github.com/wisberry2022/MetroManager/issues/104#issuecomment-7057161624
[B26]: https://github.com/wisberry2022/MetroManager/issues/104#issuecomment-7056903693
[EV26]: https://github.com/wisberry2022/MetroManager/blob/1c4481187980fe6b37de0fec8e0019f2736ce1f2/docs/engineering/evidence/DEV-026_S01_EXCEPTION_EVIDENCE.md
[PLAN26]: https://github.com/wisberry2022/MetroManager/blob/1c4481187980fe6b37de0fec8e0019f2736ce1f2/docs/engineering/gate3/DEV-026_S01_EXCEPTION_VALIDATION_PLAN.md
[CON26]: https://github.com/wisberry2022/MetroManager/blob/1c4481187980fe6b37de0fec8e0019f2736ce1f2/docs/engineering/gate3/DEV-026_S01_EXCEPTION_CONTRACT.md
[A3A]: https://github.com/wisberry2022/MetroManager/issues/146#issuecomment-7073746341
[B3A]: https://github.com/wisberry2022/MetroManager/issues/146#issuecomment-7073690611
[J3A]: https://github.com/wisberry2022/MetroManager/blob/cc8814097634013be8df8b27f166bdee09c7bac6/docs/engineering/evidence/DEV-027_SESSION_PIPELINE_L2_RESULTS.json
[AN]: https://github.com/wisberry2022/MetroManager/issues/146#issuecomment-7075072443
[BN]: https://github.com/wisberry2022/MetroManager/issues/146#issuecomment-7075447846
[SCREEN]: https://github.com/wisberry2022/MetroManager/blob/37596bd6d646f9d0454280477e60a2e652f06613/docs/engineering/evidence/DEV-027_SCREEN_INTEGRATION_EVIDENCE.md
[JSCREEN]: https://github.com/wisberry2022/MetroManager/blob/37596bd6d646f9d0454280477e60a2e652f06613/docs/engineering/evidence/DEV-027_SCREEN_INTEGRATION_RESULTS.json
[GUI]: https://github.com/wisberry2022/MetroManager/blob/1c4481187980fe6b37de0fec8e0019f2736ce1f2/docs/engineering/evidence/DEV-027_GUI_REVIEW_FOLLOWUP.md
[A177]: https://github.com/wisberry2022/MetroManager/issues/146#issuecomment-7077287550
[B177]: https://github.com/wisberry2022/MetroManager/issues/146#issuecomment-7077351699
[A178]: https://github.com/wisberry2022/MetroManager/issues/146#issuecomment-7217256518
[B178]: https://github.com/wisberry2022/MetroManager/issues/146#issuecomment-7217623381
[JKEY]: https://github.com/wisberry2022/MetroManager/blob/03c7d9346f49eb04347343e6e7f510cf9f549d47/docs/engineering/evidence/DEV-027_F04_RESTORE_RESULTS.json
[A182]: https://github.com/wisberry2022/MetroManager/issues/146#issuecomment-7218342889
[B182]: https://github.com/wisberry2022/MetroManager/issues/146#issuecomment-7218774784
[JWHEEL]: https://github.com/wisberry2022/MetroManager/blob/d0f49eb33ec6bd0efebf5352de315b4b16a3ae07/docs/engineering/evidence/DEV-027_F04_WHEEL_RESULTS.json
[A184]: https://github.com/wisberry2022/MetroManager/issues/146#issuecomment-7235832194
[B184]: https://github.com/wisberry2022/MetroManager/issues/146#issuecomment-7235848546
[A184S]: https://github.com/wisberry2022/MetroManager/issues/146#issuecomment-7235888443
[PLN]: https://github.com/wisberry2022/MetroManager/issues/146#issuecomment-7216239510
[F08]: https://github.com/wisberry2022/MetroManager/blob/1c4481187980fe6b37de0fec8e0019f2736ce1f2/docs/design/tasks/DSG-008_PM021_F08_APPLICATION_MATRIX.md
[FMVP]: https://github.com/wisberry2022/MetroManager/issues/92#issuecomment-7070990615
[FNAME]: https://github.com/wisberry2022/MetroManager/issues/92#issuecomment-7073024413
