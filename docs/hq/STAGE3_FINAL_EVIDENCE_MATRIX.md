# PM-023 / PM-024 — Stage 3 최종 증거·인수 대응표

> **PM-025 후속 / 2026-11-29:** Stage3 기존 최종 인수와 아래 고정 증거·한계를 유지한다. 이후 PR #205/#208의 W09 이름 제품·성능·부서 검수와 Owner 사용성 이월은 [W09 최종 증거·잔여표](W09_FINAL_EVIDENCE_MATRIX.md), [결정·지원 권고](PM-025_W09_REVIEW_AND_SUPPORT_RECOMMENDATION.md)에 연결한다. MVP 최종 인수는 별도이며 아래 Stage3 당시 미실행/제품 미적용 표기를 현재 W09 상태로 재사용하지 않는다.

- 작성: HQ / AGT-PM-0002 / 2026-11-29 KST.
- 확인 main: `9e1eafd4ff430b7076d26da87af58635f8ba9daa`. PR #192 최초 대응 이후 [#186 최신 취합][HQ]·OD-PM023-01~03을 동기화한다. 제품 시험 SHA는 각 M행에 고정한다.
- 제품 결정: **DI03_PRODUCT_OWNER_ACCEPTED / DEV027_DONE / S3_12_OWNER_ACCEPTED**. [Owner 결정·#185 종료][OD]를 반영한다.
- 현재 결정: **S3_11_OWNER_ACCEPTED / STAGE3_DONE**. [Owner 최종 인수](https://github.com/wisberry2022/MetroManager/issues/186#issuecomment-7250711796)와 [PM-024 종료 기록](PM-024_STAGE3_CLOSEOUT.md)을 반영한다. 전체 MVP 최종 인수는 별도다. PM-024 확인 main `6f23cb80b05fa10118d9644e1e58e0bf1d6ed144`이며 위 PM-023 기준·M행의 시험 SHA는 보존한다.
- [실행 계획](PM-020_STAGE3_EXECUTION_PLAN.md), [S3-12 상세 범위](STAGE3_S3_12_ACCEPTANCE_SCOPE.md), [작업 범위](tasks/PM-023_STAGE3_EVIDENCE_UPDATE.md), [검증 결과](tasks/PM-023_RESULT.md), [공식 후속 #186][HQ].

## 1. 판정 기준과 읽는 순서

Owner 결정 → 승인된 의미 → 작업 티켓 → 실제 실행/부서 판정을 우선한다. Gate 2·R01~03·E01 A1+B1은 재선택 대상이 아니다. C v0.7/D v0.9/DATA v1.4의 기존 승인과 PLN-016 A1+B1을 적용하며, 최신 C v0.8-review/DATA v1.5-review의 작성 당시 문안 상태를 별도 새 정책 승인으로 사용하지 않는다. [C 원본][C] §2·§6, [Gate 2 승인][G2], [PLN-016 결정][PLN16]을 연결한다.

`수용 근거 연결`은 기존 승인 범위·부서 판정을 재사용했다는 뜻이다. HQ가 새 자동검사/GUI를 실행하거나 개별 Design 판정을 확대했다는 뜻이 아니다. `NOT_VERIFIED`는 명시한 연결·관측만 미확인이라는 뜻이며, 이미 확정된 DEV-027 DONE·S3-12 수용을 되돌리지 않는다. 모든 과거 PARTIAL/FAIL/NOT_CAPTURED는 원 실행 이력으로 보존한다.

## 2. 고정 증거 색인

아래 M-ID는 이 표만의 식별자다. S3-12 E01~08/N/C 행과 구분한다. 실행 base+소스 해시, 제출 head, 병합 SHA 및 심사 SHA는 서로 대체하지 않는다. 실행 수·자동 단언 수·캡처/해시 대조 수를 합산하지 않는다.

| ID | 실행·판정 식별 | 실제 근거·인정 범위 |
| --- | --- | --- |
| M01 | Stage 1 제품 `fba3fd575c83e1eae234dc77aa9207898e0849b3` | [Stage 1 인수 기록][S1] S1-01~09·§6: W01 219/W02 309/W03 101/W07 322의 각 실행, 최소 UI 독립 수용 및 Owner Stage 1 DONE. 행정·후보·예측·시계·원장 기반 |
| M02 | W04A QA 시험 `a65591b1e632121cd6dab4b66a23424fe8803869`; W05 `58bbde35bed88df9138b40d13588fe7382127a30`; OBS-01 `73a1ada09f15c72e9bb68efbd3c54ca605952012`; Q12 `d1773e3d6f1ef04ab3f994854affce7908e71a17` | [S2 E01~06/E11][S2]: Q03~05, W05 A02, OBS-01·Q12 28조건·원래 인계 범위. 실제 모델/표준 경로와 TEST_ONLY 자금·빠른 공사·표시 fixture 구별 |
| M03 | DEV-022 제출 `00be38d232308a4d4c01b203af8bab6122eed34c`/병합 `e379e584e6a9fefa0c581f27903c16e4fc0f5136`; DEV-023 GUI `bf99dd11f3d8cd4d6dc07e38de164cd0b27f8dba` | [S2 E12~15][S2]: W06 179+기존 회귀2485, 운영·재무 UI 24조건 독립 수용, DEV-022/023 Owner DONE. 제출 SHA를 미커밋 실행의 base+소스 해시 대신 쓰지 않음 |
| M04 | VS-01 자연1115A `0865e5a2cdf168dac14167922c9e59b16796fa81`; 보완1115B `324faf9b7d81540240217d2757f26de6f07460ba` | [S2 E16~19/E24][S2]: 독립 B01→실제 영업·Day4 완료754/운임75400/운영비16900→후보 조회. 1115B는 MODEL_CHAIN_SETUP 뒤 F1~F3 국소 수용으로 새 자연 완주 아님. Stage 2 최종 수용은 [#141][S2OD] |
| M05 | P1 `DEV027-P1-20261122-01`, base `1a941196cc6d963db93a9fba6a0386b16710aa46` + JSON runtime_sha256/baseline_runtime_sha256 | [P1 색인][P1]·[JSON][P1J]: 모델425·기존 회귀805, W4B-01~30의 원범위. 정상 RNG·심사/단회 설득·정산·재접수 동일성·순수 경계. 당시 DI-03/P3 미실행은 M06~12로 후속 연결 |
| M06 | P3-A 실행 base `97cc5472f11a97d5f7d7c1b89dc12edeace36e1f` + source_sha256; L2 고정본 `cc8814097634013be8df8b27f166bdee09c7bac6` | [실제 공급][L2]·[JSON][L2J]·[Track A L2][L2A]: 모델437/Session165/VS02자동75, 영향회귀3204. L01~10 실제 봉투·명령·기산/원장·정상 RNG. L08/L10 오류/0는 명시된 fixture; L07의 당시 사실 미공급은 M10~12로 해소 |
| M07 | P3-B 실행 base `1a24e3346d0ec46ca692fe54d5de5656913c3450` + JSON 최종 소스 해시 | [화면 자동][UI]·[JSON][UIJ]: View225/회귀3120, B01~06 Control·guard·명령·실제 표준 공사/운행/보고 연결. headless 자동 체인을 독립 GUI로 사용하지 않음 |
| M08 | 독립 자연 VS-02 `37596bd6d646f9d0454280477e60a2e652f06613`; A `independent-20261122-a01`, B 별도 실행 | [Track A][VSA]·[Track B][VSB]·[DEV 원본 대조][VS]: A seed2/sample50/draw1, 동일 P-A의 실제 사업·표준 공사·안전·개통·Day4 완료4852/운임485200/비용108000/서비스1080분·후보/복귀. B의 Day4 완료1284/서비스287분은 다른 입력/시각의 별도 실행이며 동일 재실행 비교가 아님 |
| M09 | K01 `b0447defe57abe173d10dcc05784f79313ff69ca`; F04 키 `03c7d9346f49eb04347343e6e7f510cf9f549d47`; 휠/P05 `d0f49eb33ec6bd0efebf5352de315b4b16a3ae07`; DEV 클릭 base `556d04e7cf420c883838ea2bf0416fab42bc36c0`+계측 | [S3-12 E05~08/N09~14](STAGE3_S3_12_ACCEPTANCE_SCOPE.md). 지정 키·휠·복귀 한정 수용. 클릭79→포커스62→저장62→복원62는 DEV 계측 경로이며 과거 B의 정확값을 채우지 않음 |
| M10 | PR189 head `57cec9f885ac22f28c4ec39bc590b02b29434045`, merge `0c5dc3935261a70661ca98c7889a953a9d7b64ad`; 실제 시험 base `a1e2534232e4cc71425a47c530240625784c0ae9` + 소스 해시 | [DI-03 모델 인계][D1]·[고정 증거][DI]·[Planning][DP]·[Design 기능 L2][DL2]: 모델/공급·영향 자동1930/실패0·로드0. 실패계획의 고유 동/OD, 사업별1회, T600→2039/2040/2041, 정확한 ×5/4/carry·실운행, 등록 미소비·접수 성공 소비·실패 미소비·재실패 추가E01 없음. Planning 22/22 해시·정적68기대 대조는 새 게임68회가 아님 |
| M11 | PR190 GUI `a80ed537491ac88108c566fb17794965f6765e87`, 제출 head `98749216f179677b5e85d64a4d7f21a6b6adc75a` | [DEV 화면/명령][D2]·[Design 기능4행][DG4]: 예정→발생, pending 중복 차단, 성공 소비·실패 미소비 한정 수용. DEV Session/Control243·View888과 독립 GUI를 분리. GUI command ID는 NOT_VERIFIED; 내부 무발행은 자동 근거 |
| M12 | PR191 GUI/main `7ca1f3c5beb40cddcd43b0e9b9596667737d7a20`, 제출 head `b7e1098d2779fe285c45b61f55725dcc75c27449` | [DEV 표시 보완][D3]·[Design 표시3행][DG3]: 동일 슬롯·새 명령 전 최초 요청/재접수 성공/실패의 실제 하단 갱신. 국소44·View888/로드0. 기존 M11 기능4행을 같은 SHA에서 전수 재실행한 것은 아님 |
| M13 | 2026-11-29, AGT-DSG-0004 직접 영향 심사 | [RP/EX 최종 판정][RP]: RP01/02/08·영향 EX의 소속·지역 격리·정상0/미확인·현재/과거·Control 수명 충분성. 자동+GUI를 원범위 재사용, 추가 제품/독립 GUI 요청 없음. 원 Track B/C01~05 보존 |
| M14 | 2026-11-29 Owner 결정, #185 CLOSED/completed | [D1~D5·SHA·CI·공식 수용][OD]: 비의존 한정 종료 + DI-03 제품 수용 = DEV-027 DONE / S3-12 OWNER_ACCEPTED. [#104 후속][RPOD], [#186][HQ]. Stage 3/MVP 최종 승인과 구분 |
| M15 | G01-A `G01-VP02-A01`, Design AGT-DSG-0005; base `db41e12297666f188de996949371f04de00b686c` + 관측기 해시 (§2.1) | [후속 결과][FOLLOW]: TEST_ONLY FRACTION T360/현금799999 → 실제 응찰T360/접수T361 → LOWER_SCORE 마감T1800·실제 정지T1899 → 비활성 재응찰 클릭 → 목록/S01 → 별개 P-B. 해당 구간 새 명령·응찰·계약·지급·원장0. 독립 국소 GUI PASS, 이벤트907/OS입력34/캡처12, 실제 exit0. shader cache 오류1건 보존 |
| M16 | G01-B `G01-VP02-B01/B02`, DEV AGT-DEV-0004; base `db41e12297666f188de996949371f04de00b686c`, 기존 `run_operations_ui_tests.gd -- --evidence` 무수정 | [후속 결과][FOLLOW]: 두 독립 사본/프로세스 각158/실패0/exit0, 같은 초기값·규칙·DATA1.3·명령/효력시각과 T5760 모델/전체 순서 원장·명령/결과·보고 종합 해시 일치. 첫 유효 일4 완료4291/운임429100/비용95500/마감현금1533600. 자동 재현이며 독립 GUI 아님. 회사 제안 RNG 비활성, seed N/A |
| M17 | F01 지정 Windows PC, DEV 읽기 `2026-11-29T12:17:14+09:00` | [Owner 지정][OD23]·[배율 결과][FOLLOW]: Owner 현용 PC·내부 검토용, 주 디스플레이 OS 배율200%, 열거1/API성공. 해당 배율 관측의 Godot root/client/viewport NOT_MEASURED. 물리 DPI·지원 규격 인증과 구분 |
| M18 | F03 승인 콘텐츠 `2026.11.29-approved.1` / ko-KR, PR #196 merge `4ba23f58e99073b8fa3f07ce93f01fef457ca3f4` | [12행 정본][NAMES]·[#92 공급][NAME_SUPPLY]·[#97 Design 공식 판정][NAME_DESIGN]: OWNER_CONTENT_APPROVED / MVP_ONLY / CONTENT_DOCUMENT_SUPPLIED / DESIGN_STATIC_REVIEW_PASS / PRODUCT_NOT_APPLIED. ID·행정 소속·좌표12/12 일치, 중복 전체 이름0, 표기 수정 요청 없음. 실제 이름 GUI/키보드 접근 NOT_RUN |
| M19 | OD-PM023-01~03 Owner 결정, 2026-11-29 | [승인 원문 기록][OD23]: VP 기존 자연 실행+자동 비교 및 최소 A/B 보완 방식, 현재 PC·내부 검토·배율 확인, 이름 담당·창구·적용 시점 승인. 새 전체 자연 GUI 재실행을 기본 의무로 추가하지 않음 |

### 2.1 G01 후속 원본·관측 경계

M15~17의 실행 원본은 로컬 제한 보관이다. [HQ 결과 댓글][FOLLOW]의 상대 위치·SHA256과 부서 결과서를 사용하며 원본 전체가 공개 Git에 업로드됐다고 주장하지 않는다. HQ는 당시 주요 원본의 해시·이벤트·종료와 두 B 결과의 동일성을 읽기 대조했으며 이번 문서 작업에서는 새 제품 실행을 하지 않았다.

| 식별 | SHA256 / 의미 |
| --- | --- |
| A 관측기 `tests/game/run_vs01_tests.gd` | `49b50dc62051f52c64dc67da07417bb60d3189b9f7997927da04c85e85935395`; base 원본 `fa20d87f05d3726e9ca583a92e113977b9060932438bb27aec6b5eda0ecefd81` |
| A `events.jsonl` | `0f246e35835bb92c4c90dea2409ebfaad1534dc304db595302e4960afae4813d` |
| A 엔진 로그 | `dc97d8dae56f3b111500abbc90d28f8fab358e3413ad19e483b1921bc597d1de`; shader cache 폴더 오류1건, requested_exit0·실제 exit0 |
| B01/B02 각 결과 JSON | 각각 `09bc908194f4a12d560db5405adefadab0045a445bbd727957ce35ad2c0a62ac` |
| B 비교표 | `7cde5d787c76641272bcb491008480e98c3ff43b3351994b381b806e16211b0f` |
| B T5760 종합 상태/원장 | 두 실행 동일 `05748d9515b8b5850d323e6d8af6c75cdc15ab3b7a091e49dbaec45b3b4849f4` |
| F01 OS 배율 원본 | `0026777d209d89c37fa3b7fcba5cb7d3e5366526702c60b1ddb0f976467d1ff4` |

A는 실제 입력·시계로 탈락한 국소 GUI이며 초기 조건만 TEST_ONLY다. 비활성 버튼 OS 클릭은 기존 서비스 ROUND_CLOSED 자동 거부와 구분한다. 창1100×900·관측 viewport1152×942는 해당 실행의 값이며 OS 배율·물리 DPI 인증으로 바꾸지 않는다. B의 자동 명령 요청/효력은 응찰360→361, 계약1800→1801, 착공1801→1802, 시범4682→4683, 안전4743→4744, 개통4804→4805다. M04 자연1115A와 M08 자연 VS-02의 입력/시각·실적은 B와 다른 원 실행으로 보존한다. 과거 자연 GUI의 정확한 명령열 재생은 NOT_VERIFIED이며, [승인된 증거 결합 방식][OD23]으로 현재 G01 공백을 처리한다.

## 3. AC-01~10 최종 대응

아래의 연결 완료는 승인된 기능 범위의 기존 증거 대응을 뜻한다. 전체 MVP 제품 규격·외부 사용성·VP 재실행 대조까지 일괄 PASS를 선언하지 않는다. 구체 미확인과 처리 시점은 §6의 G행으로 한 번만 관리한다.

| AC / S3 연결 | 정상·실패/경계·중복/재현 근거 | HQ 현재 판정 | 남은 범위·담당 |
| --- | --- | --- | --- |
| AC-01 / S3-01·02·09 | M01 행정 부모/관할/12후보·W03 101, M06/M07 지도·선택/지역 guard, M18 이름 콘텐츠 승인·정적 검토 | **기존 수용 근거 연결**. 실제 행정/수요·오류 거부 재사용 | 이름 콘텐츠 공급 완료; 실제 이름 화면/계약·제품 적용은 G02의 승인 후속 시점. 현행 기능 수용 유지 |
| AC-02 / S3-09 | M02 Q03의 B-X 비노출·UNKNOWN_TENDER 효과0/자격·BUSY, M04 실제 B01 | **Stage 2 수용 재사용**. 타 시 비노출/정상 공고·자격 안내 유지 | 관할/공기 표시 fixture를 모든 실제 모델 실패로 확대하지 않음. 추가 구현 요구 없음 |
| AC-03 / S3-09 | M02 DEV-018/019·Q04 경계, M04 실제 계약/지급, M15 같은 탈락 Session의 제한·P-B 접근, M16 실행 간 자동 비교 | **Stage 2 수용 + 승인된 G01 보완 연결 완료** | fixture/자동/자연 GUI를 분리. 과거 자연 GUI 정확 명령열 재생 NOT_VERIFIED 보존, 현재 추가 전체 GUI 요구 없음 |
| AC-04 / S3-02·07 | M01 W03 6/8·5/9역/단절/중복/관할, M05 W4B01~05 동일성/편집/예측, M06 L01/03/04, M07 B01, M08 자연 편집·예측 | **DEV-027 수용 범위 연결**. 이름/순서/교차 슬롯으로 제한 우회 금지, 잠금/사본·현 초안 분리 | 신규 실제 이름판 소비 계약·비편집 읽기 확장은 G02에 한정 |
| AC-05 / S3-03·04·05·07 | M05 비음수/음수·정상 RNG3분기·설득1회/640000, M06 현재/과거 접수/효력, M08 정상/별도 분기, M10~13 E01 및 실제 재접수 | **수용 근거 연결 / DI-03 제품 수용 완료**. 0/음수 경계의 순수/격리 fixture와 자연 성공 구별 | 과거 일부 seed 내부 OS RNG·GUI command ID 미관측은 G03. 같은 정책·기능 재승인 없음 |
| AC-06 / S3-06·09 | M01 원장/시간, M02 W05 기성/중단/재개·Q05 배속, M04 표준 공사, M06/M08 자체 사업에서 같은 계약/원장·표준 공사 | **기존 W05 + 자체 사업 연결 수용**. 비용 발생/지급·R/K·최종 미지급/공정 완료 구별 | TEST_ONLY 자금/빠른공사 반례 원범위 보존. 빠른 별도 전체 E2E 추가 없음 |
| AC-07 / S3-06·09 | M02 시험/안전·빠른 첫 결함/수리/재시험·중복/영업 차단, M04/M08 표준 시범·안전·개통 | **기존 수용과 VS 연결 완료** | 빠른 경로의 한정 반례를 자연 전체 완주로 바꾸지 않음. 새 제품 잔여 특정 없음 |
| AC-08 / S3-06·09 | M03 W06 OD·도착·운임/만족/0·정산과 운영 GUI, M04/M08 실제 완료 통행·영업 보고, M10 DI-03의 예측/실운행 같은 수요판·carry | **승인된 계산·운영 UI 수용 재사용**. 정상 실적과 CLOSE-01/경계 자동 분리 | 대표 운행 표시를 전 열차/정차·최종 아트/성능 보장으로 확대하지 않음. 최종 MVP 표현/사용성 범위 G04 |
| AC-09 / S3-06·08·09 | M04 유효보고→P01조회·P07복귀(F1~3), M08 같은 자체사업 보고→후보, M06/M07 query 무지급/무추첨, 기존 자금 보호 | **관측 경로·자동 무효과 연결 완료** | 마지막 과거 OS raw counter는 G03. 두 번째 실제 수주 의무 없음 |
| AC-10 / S3-06·09 | M01 C/R/F/K/A/B 원장·자정, M02/M03 지급/기성/도착/마감, M05~08 허가액·계약/지급 및 두 사업 격리, M10 다른 사업 수요/사건 격리 | **기존 장부/정산·연결 수용 재사용**. 800000/640000과 실제 지급 구별 | 승인 장부 예시·자동 경계와 자연 GUI 실적을 혼합하지 않음. 승인된 VP 증거 결합·자동 동일 입력 비교는 M16/M19·G01 |

## 4. VP-01·VP-02와 재현 증거의 정확한 경계

| VP 구성 | 근거·판정 | 현재 인수 범위·보존 한계 |
| --- | --- | --- |
| VP-01 정상 독립 실제 경로 | M08 동일 P-A 정상 seed2/sample50/draw1 → 심사/계약/지급 → 표준 공사/시범/안전/개통 → 유효 영업 보고 → 후보/복귀, M09 국소 입력, M14 Owner DONE | 자연 경로 수용 유지. 최신 main에서 새 실행한 것으로 바꾸지 않음 |
| VP-01 정부/설득/사실 경계·자동 재현 | M05~07·M10~13의 기존 자동/QUERY/fixture와 M08의 실제 관측, M19 승인 방식 | 원범위 재사용. W4B-30은 T452 proposal snapshot 비교이며 전체 자연 명령열 재생이 아님. M08 A/B도 다른 실행 입력/시각이므로 상호 동일 재현으로 합산하지 않음 |
| VP-02 정상 독립 실제 경로 | M04 자연1115A + setup 기반 국소1115B, M02/M03 기존 수용·Stage 2 DONE | 자연 경로 수용 유지. setup 보완을 별도 자연 전체 완주로 세지 않음 |
| VP-02 별도 탈락·이동·동일 회차 제한 | M15 Design 독립 GUI + M02 서비스 자동 ROUND_CLOSED | **G01-A 공백 해소 / 한정 PASS**. 같은 탈락 Session에서 재응찰 비활성 클릭·목록/S01·별개 P-B 접근. 두 번째 실제 수주는 추가 의무 아님 |
| VP-02 공공입찰 고정 입력의 실행 간 비교 | M16 B01/B02 동일 초기·규칙·명령/효력, T5760 모델·전체 원장·보고 일치 | **G01-B 자동 재현 PASS**. 독립 GUI로 세지 않음. 실제 자연1115A의 정확 명령열 재생은 NOT_VERIFIED 보존 |
| S3-09/11 최종 증거 조합 | M01~14 기존 수용 + M15/M16 보완 + M19 Owner 승인 | **승인된 방법의 G01 증거 연결 완료**. 자연 경로/자동 재현/국소 GUI의 역할을 구분하며 추가 전체 GUI·새 러너 요청 없음. Stage 3 Owner 최종 인수 완료. 전체 MVP는 W09 후속 |

PR #192 당시 공개 색인에서 NOT_VERIFIED였던 G01은 [OD-PM023-01 승인][OD23]과 [실제 후속 결과][FOLLOW]로 위와 같이 갱신했다. 원문·과거 실패/미관측·시험 SHA는 삭제하지 않는다. 모든 VP를 최신 SHA의 단일 자연 재실행으로 인증하거나 원래 관측 범위를 확대하지 않는다.

## 5. 11 MUST·실행 품질 대응

| 기능 | 대응 | 현재 연결 |
| --- | --- | --- |
| F-ADM-001 | AC-01/02 | M01/M02, 관할·공고 기존 수용 |
| F-CITY-001 | AC-01/04/08 | M01/M05/M10, 수요/OD와 실제 운행 |
| F-COMP-001 | AC-10 | M01/M03/M04/M08, 시철·재무·사업별 자금 |
| F-BID-001 | AC-02/03·VP-02 | M02/M04/M15/M16, G01 승인 방식 연결 완료 |
| F-PROP-001 | AC-04/05·VP-01 | M05~14; DEV-027 DONE |
| F-CONST-001 | AC-06/10 | M02/M04/M06/M08 |
| F-OPEN-001 | AC-07 | M02/M04/M08 |
| F-OPS-001 | AC-08 | M03/M04/M08/M10; 최종 표현/환경 G02/G04 |
| F-FIN-001 | AC-08/10 | M01/M03/M04/M08 |
| F-NEXT-001 | AC-09 | M04/M08 및 자동 query 무효과 |
| F-TIME-001 | AC-06/08 | M01/M02/M05/M06·분할/정지·마감 및 M16 자동 재현; 원 자연 입력 한계 보존 |

이는 11 MUST의 **증거 추적 누락 방지표**다. 제품 최종 가독성·지원 PC/배율·Windows export·FPS·외부 사용성은 M14로 자동 수용되지 않는다. 저장/불러오기 SHOULD와 POST-MVP 회사 상태·평판/조직/기관 기획을 Stage 3 MUST로 추가하지 않는다.

## 6. 실제 잔여·이월·재개 조건

| ID·우선 | 현재 상태 | 최소 후속 / 담당·적용 시점 | 완료 신호 |
| --- | --- | --- | --- |
| G01 / 취합 완료 | **APPROVED_METHOD_EVIDENCE_LINKED / G01_A_DESIGN_PASS / G01_B_AUTO_PASS** | M15/M16·§4, [OD-PM023-01][OD23] 방식. HQ가 S3-09/11에 연결. 기존 자연·자동·fixture 경계와 과거 정확 명령열 NOT_VERIFIED 보존 | 추가 필수 제품/GUI 보완 요청 없음. 최종 상위 수용은 G07. 원 실행을 최신 main 재실행으로 바꾸지 않음 |
| G02 / 시점 승인·후속 | **OWNER_DISPOSITION_LINKED / F08_OPEN / FINAL_SPEC_PENDING / PRODUCT_NOT_APPLIED** | M17 지정 내부 검토 PC·OS200% 확인, M18 이름12행 Owner 승인·공개 공급·Design 정적 PASS. F01 최종 규격/폰트는 W09 품질·배포 준비부터 MVP 최종 인수 전, F03 실제 제품은 Stage 3 이후·MVP 최종 인수 전. DEV 계약→Design AGT-DSG-0005 해당 L2→제품·국소 검증; F02/F04 기존 유지/조건부 처분 | [OD-PM023-02·03][OD23] 및 S3-12 F01~04. 현재 Stage 3의 새 선행조건 아님. #92 OPEN으로 실제 공급·제품 수용 추적; 콘텐츠 승인 재요청 없음 |
| G03 / 비차단 | **C01~05 원 PARTIAL/INCONCLUSIVE/NOT_VERIFIED 보존**, S3-12 수용 완료 | #104에서 실제 직접 변경·반대 증거·증거 신뢰성 문제 또는 더 넓은 인수 주장 시 해당 필드/시점만 재검토. 현재 추가 독립 GUI/제품 요청 없음 | 유지 기록·영향이 생길 때만 국소 조치. 정확한 과거 수치의 소급 생성0 |
| G04 / 후속 MVP | **W09·최종 실행 품질/사용성 인수 별도** | DEV·Design/HQ·Owner: 합의 환경의 export/실행·표현/성능 목표, 필요 시 외부 사용성 범위/표본/예산을 구체화. 현 Stage 3의 기본 추가조건 아님 | 실제 승인 범위의 후속 티켓·증거·최종 인수. 최종 FPS/지원 규격을 지금 임의 확정하지 않음 |
| G05 / 병행 | **OWNER_APPROVED_DEFERRED / NO_BACKUP_REPORTED / RESTORE_NOT_RUN** | #139 Owner 정본·보관 담당 확정 유지. 백업 대상/접근/일정 마련 시 보관 담당 실행·INF 검증 지원. 다음 인계 때 이월 상태 연결. 일정 NOT_SCHEDULED | 원본+정정 보존·실제 복구 증거 또는 후속 처분. Stage 3 새 일괄 차단 아님 |
| G06 / 완료 | **HQ_PACKAGE_MAIN_REFLECTED** | [PR #199](https://github.com/wisberry2022/MetroManager/pull/199) head `5352d70c08a311a1197b56aa66b920563c463011`, merge `eb38dda4616fbec543ea4e529f9fe8f835962ae4`, 필수 CI SUCCESS | 실제 반영·검증 완료. PM-024 새 제출 CI/병합은 별도 |
| G07 / 완료 | **S3_11_OWNER_ACCEPTED / STAGE3_DONE** | [Owner 최종 결정](https://github.com/wisberry2022/MetroManager/issues/186#issuecomment-7250711796), #186 CLOSED/completed. 기존 수용·G03~05 이월 보존 | Stage 3 인수 완료. 전체 MVP는 [W09 계획](PM-024_W09_EXECUTION_PLAN.md) R01~10 후속 |

## 7. 필수 CI와 이번 검증 수준

M01/M02~04 및 S3-12 E01~08의 원 제출 CI는 각 기존 인수표의 고정 head/실행 링크를 재사용한다. 아래는 2026-11-29 HQ가 원격 check-runs에서 재조회한 DI-03 최종 제출 head다.

| PR | 제출 head | policy | department-policy |
| --- | --- | --- | --- |
| #189 | `57cec9f885ac22f28c4ec39bc590b02b29434045` | [SUCCESS](https://github.com/wisberry2022/MetroManager/actions/runs/46133852293/job/140944699592) | [SUCCESS](https://github.com/wisberry2022/MetroManager/actions/runs/46133852226/job/140944702554) |
| #190 | `98749216f179677b5e85d64a4d7f21a6b6adc75a` | [SUCCESS](https://github.com/wisberry2022/MetroManager/actions/runs/46199100217/job/141147035074) | [SUCCESS](https://github.com/wisberry2022/MetroManager/actions/runs/46199100329/job/141147037438) |
| #191 | `b7e1098d2779fe285c45b61f55725dcc75c27449` | [SUCCESS](https://github.com/wisberry2022/MetroManager/actions/runs/46205698361/job/141167762076) | [SUCCESS](https://github.com/wisberry2022/MetroManager/actions/runs/46205698390/job/141167763949) |

이름 정본 PR #196의 제출 head `a6ef178c14a14e7b87fed04374922e3832f5e169`는 [policy SUCCESS](https://github.com/wisberry2022/MetroManager/actions/runs/46221682420/job/141217570598)·[department-policy SUCCESS](https://github.com/wisberry2022/MetroManager/actions/runs/46221682317/job/141217572353), 제출/병합 tree `6a21ccfb32cd5ecc77bcde2aba8bba3a518a6922` 일치를 #186에서 확인했다. 이번 HQ 제출의 CI로 재사용하지 않는다. 이번 PR의 실제 head·필수 CI·병합 결과는 PR 본문을 따른다.

PR #190의 비필수 출처 job은 REPORT_ONLY/DIAGNOSTICS/MANIFEST_BASE였다. 그 success를 DECLARATION_CONSISTENT·신원/Owner 승인 인증으로 바꾸지 않는다. HQ는 이번 문서 대조에서 원본 ZIP 전체 재해시·물리 환경 재인증을 수행하지 않았다. HQ 신규 게임 자동검사·Godot 로드·플레이/GUI·독립 GUI·빌드/export·성능·백업 복구는 각각 **NOT_RUN**. 문서 검사와 게임 검증을 구분한다. 명세 변경 요구 **NONE**.

[OD]: https://github.com/wisberry2022/MetroManager/issues/185#issuecomment-7248753844
[HQ]: https://github.com/wisberry2022/MetroManager/issues/186
[RPOD]: https://github.com/wisberry2022/MetroManager/issues/104#issuecomment-7248785290
[C]: https://github.com/wisberry2022/MetroManager/blob/7ca1f3c5beb40cddcd43b0e9b9596667737d7a20/docs/planning/PLN-001-C.md
[G2]: https://github.com/wisberry2022/MetroManager/blob/7ca1f3c5beb40cddcd43b0e9b9596667737d7a20/docs/planning/PLN-001_GATE2_FINAL_APPROVAL.md
[PLN16]: https://github.com/wisberry2022/MetroManager/blob/7ca1f3c5beb40cddcd43b0e9b9596667737d7a20/docs/planning/tasks/PLN-016_E01_OWNER_DECISION.md
[S1]: https://github.com/wisberry2022/MetroManager/blob/7ca1f3c5beb40cddcd43b0e9b9596667737d7a20/docs/hq/PM-012_STAGE1_ACCEPTANCE_RECORD.md
[S2]: https://github.com/wisberry2022/MetroManager/blob/7ca1f3c5beb40cddcd43b0e9b9596667737d7a20/docs/hq/STAGE2_ACCEPTANCE_MATRIX.md
[S2OD]: https://github.com/wisberry2022/MetroManager/issues/141#issuecomment-6892772104
[P1]: https://github.com/wisberry2022/MetroManager/blob/7ca1f3c5beb40cddcd43b0e9b9596667737d7a20/docs/engineering/evidence/DEV-027_W04B_VS02_EVIDENCE.md
[P1J]: https://github.com/wisberry2022/MetroManager/blob/7ca1f3c5beb40cddcd43b0e9b9596667737d7a20/docs/engineering/evidence/DEV-027_W04B_VS02_RESULTS.json
[L2]: https://github.com/wisberry2022/MetroManager/blob/cc8814097634013be8df8b27f166bdee09c7bac6/docs/engineering/evidence/DEV-027_SESSION_PIPELINE_L2_EVIDENCE.md
[L2J]: https://github.com/wisberry2022/MetroManager/blob/cc8814097634013be8df8b27f166bdee09c7bac6/docs/engineering/evidence/DEV-027_SESSION_PIPELINE_L2_RESULTS.json
[L2A]: https://github.com/wisberry2022/MetroManager/issues/146#issuecomment-7073746341
[UI]: https://github.com/wisberry2022/MetroManager/blob/37596bd6d646f9d0454280477e60a2e652f06613/docs/engineering/evidence/DEV-027_SCREEN_INTEGRATION_EVIDENCE.md
[UIJ]: https://github.com/wisberry2022/MetroManager/blob/37596bd6d646f9d0454280477e60a2e652f06613/docs/engineering/evidence/DEV-027_SCREEN_INTEGRATION_RESULTS.json
[VS]: https://github.com/wisberry2022/MetroManager/blob/7ca1f3c5beb40cddcd43b0e9b9596667737d7a20/docs/engineering/evidence/DEV-027_GUI_REVIEW_FOLLOWUP.md
[VSA]: https://github.com/wisberry2022/MetroManager/issues/146#issuecomment-7075072443
[VSB]: https://github.com/wisberry2022/MetroManager/issues/146#issuecomment-7075447846
[D1]: https://github.com/wisberry2022/MetroManager/issues/185#issuecomment-7237733946
[DI]: https://github.com/wisberry2022/MetroManager/blob/0c5dc3935261a70661ca98c7889a953a9d7b64ad/docs/engineering/evidence/DEV-027_DI03_EVIDENCE.md
[DP]: https://github.com/wisberry2022/MetroManager/issues/185#issuecomment-7237834861
[DL2]: https://github.com/wisberry2022/MetroManager/issues/185#issuecomment-7238259500
[D2]: https://github.com/wisberry2022/MetroManager/issues/185#issuecomment-7247104673
[DG4]: https://github.com/wisberry2022/MetroManager/issues/185#issuecomment-7247861183
[D3]: https://github.com/wisberry2022/MetroManager/issues/185#issuecomment-7248033659
[DG3]: https://github.com/wisberry2022/MetroManager/issues/185#issuecomment-7248631766
[RP]: https://github.com/wisberry2022/MetroManager/issues/185#issuecomment-7248656058

## 8. Stage 3 최종 인수 제출안과 이월

**Owner가 S3-11·Stage 3 최종 인수를 확정했고 #186은 CLOSED/completed다.** [최종 기록](https://github.com/wisberry2022/MetroManager/issues/186#issuecomment-7250711796)은 PR #199·필수 CI·G01/G02 및 G03~05 이월을 연결한다. 현재 증거와 원 관측 한계는 유지하며 후속은 [W09 실행 계획](PM-024_W09_EXECUTION_PLAN.md)으로 승계한다.

| 구분 | 제출 범위·현재 상태 | 후속 책임·시점 |
| --- | --- | --- |
| 이미 수용 | Stage 2 DONE, DI-03 제품 수용, DEV-027 DONE, S3-12 OWNER_ACCEPTED, 기존 Track A/B 한정 판정 | 기존 결정 유지. 영향 있는 변경·결함·증거 문제만 국소 재검토 |
| S3-09/10 증거·처분 | M15~19, G01 보완과 F01/F03 결정·관측/콘텐츠 공급·정적 PASS 반영 | S3-11 Owner 최종 인수 완료. 개별 제품 검수 범위를 확대하지 않음 |
| F01 / #92 | 현행 기본 폰트/fallback, 지정 내부 PC·OS200%; 최종 지원 규격/새 폰트 미확정 | DEV 실물·권리/해시·fallback/환경 공급, Design 영향 확인, HQ/Owner 채택. W09 품질·배포 준비부터 MVP 최종 인수 전 |
| F03 / #92 | MVP 이름 콘텐츠12행 승인·공개 공급·정적 PASS; 제품 미적용 | DEV payload/필드·버전/locale·승인 참조·ID/순서·오류/fallback·읽기/편집·갱신/Session 계약→Design L2→제품/국소 자동·GUI. Stage 3 이후·MVP 최종 인수 전. S01 지도·후보/계획 목록·읽기 영역 기본; 제안 화면 확장은 영향 경로 특정 후 승인 |
| F02/F04 / #92 | 현행 아트/Control·구조 유지, 신규 필수 이미지0; 성능 목표 결정 시점 이월 승인 | 교체/구조 변경 채택 시 해당 경로만 공급·검증. 성능 인수 시 목표환경·부하·기간·목표 결정 |
| 관측 한계 / #104 CLOSED | C01~05·P07 구분·OS RACE INCONCLUSIVE 등 G03 원판정 유지 | 현 범위 비차단. 실제 영향/반대 증거/더 넓은 인수 주장 때 해당 필드·시점만 DEV·Design 보완 |
| 백업 / #139 현 단계 CLOSED | OWNER 정본·보관 담당 확정, NO_BACKUP_REPORTED / RESTORE_NOT_RUN / NOT_SCHEDULED | [Owner 이월 결정](https://github.com/wisberry2022/MetroManager/issues/139#issuecomment-6891629210). OWNER가 위치·대상·접근/담당·일정 지정 후 보관 담당 실행·INF 확인, HQ 추적. 다음 재사용·인계 때 이월 재확인; 새 Stage 차단 아님 |
| W09·MVP 최종 | Windows export·실행 품질·합의 지원 환경/표현·성능·필요한 사용성 인수 별도 | 실제 후속 티켓/승인 범위에서 수행. Stage 3 종료만으로 전체 MVP DONE 아님 |

2026-11-29 #186 취합 기준 열린 Issue는 #92·#104·#139·#186의 4건이며 신규 등록 Issue는 없었다. [PR #197](https://github.com/wisberry2022/MetroManager/pull/197)의 PLN-025 29개 기준은 POST-MVP 기획 문서 반영이며 구현/부서 검토 요청·게임 검증은 미수행이다. 이를 현재 Stage 3/MVP 필수 작업으로 추가하지 않는다. MVP 이후 플레이어 작명 PLN-IDEA-010도 별도 BACKLOG다.

[OD23]: https://github.com/wisberry2022/MetroManager/issues/186#issuecomment-7249906985
[FOLLOW]: https://github.com/wisberry2022/MetroManager/issues/186#issuecomment-7250190238
[NAMES]: https://github.com/wisberry2022/MetroManager/blob/4ba23f58e99073b8fa3f07ce93f01fef457ca3f4/docs/planning/PLN-024_MVP_STATION_NAMES_APPROVED.md
[NAME_SUPPLY]: https://github.com/wisberry2022/MetroManager/issues/92#issuecomment-7250256914
[NAME_DESIGN]: https://github.com/wisberry2022/MetroManager/issues/97#issuecomment-7250273323

PM-024 현재 상태: [#104 종료](https://github.com/wisberry2022/MetroManager/issues/104#issuecomment-7250723250), [#139 현 단계 종료·이월](https://github.com/wisberry2022/MetroManager/issues/139#issuecomment-7250731327), [#186 최종 인수](https://github.com/wisberry2022/MetroManager/issues/186#issuecomment-7250711796). 위 4건 OPEN 집계는 PM-023 당시 이력이며 현재 OPEN은 #92 한 건이다. 백업 의무는 W09-R10, F-08은 R02~07, MVP 최종은 R08~09로 연결한다. 기존 M01~19 실행·원 SHA는 변경하지 않았다.
