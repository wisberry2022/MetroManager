# PM-023 — Stage 3 최종 증거 대응표

- 작성: HQ / AGT-PM-0002 / 2026-11-29 KST.
- 확인 main: `7ca1f3c5beb40cddcd43b0e9b9596667737d7a20`.
- 제품 결정: **DI03_PRODUCT_OWNER_ACCEPTED / DEV027_DONE / S3_12_OWNER_ACCEPTED**. [Owner 결정·#185 종료][OD]를 반영한다.
- 이 문서: **REVIEW / EVIDENCE_MAPPING_PREPARED / OWNER_SUBMISSION_APPROVED / S3_11_OWNER_DECISION_PENDING**. 최종 인수를 위한 증거표이며 Stage 3 또는 전체 MVP 최종 승인서가 아니다.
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

## 3. AC-01~10 최종 대응

아래의 연결 완료는 승인된 기능 범위의 기존 증거 대응을 뜻한다. 전체 MVP 제품 규격·외부 사용성·VP 재실행 대조까지 일괄 PASS를 선언하지 않는다. 구체 미확인과 처리 시점은 §6의 G행으로 한 번만 관리한다.

| AC / S3 연결 | 정상·실패/경계·중복/재현 근거 | HQ 현재 판정 | 남은 범위·담당 |
| --- | --- | --- | --- |
| AC-01 / S3-01·02·09 | M01 행정 부모/관할/12후보·W03 101, M06/M07 지도·선택/지역 guard | **기존 수용 근거 연결**. 실제 행정/수요 조회와 오류 거부 재사용 | F-08 전체 표시명12행·최종 지도 표현은 G02. 현행 안정ID/행정 기능을 미구현으로 되돌리지 않음 |
| AC-02 / S3-09 | M02 Q03의 B-X 비노출·UNKNOWN_TENDER 효과0/자격·BUSY, M04 실제 B01 | **Stage 2 수용 재사용**. 타 시 비노출/정상 공고·자격 안내 유지 | 관할/공기 표시 fixture를 모든 실제 모델 실패로 확대하지 않음. 추가 구현 요구 없음 |
| AC-03 / S3-09 | M02 DEV-018/019 모델·Q04 358/359/360/361 경계, M04 낙찰/계약/실제 지급 | **Stage 2 수용 재사용**. 동점·탈락·중복/기산 자동과 실제 B01 경로를 구별 | VP-02 별도 탈락/다른 사업 접근 및 전체 재현 연결은 G01. 기존 입찰/VS-01 완료 재개방0 |
| AC-04 / S3-02·07 | M01 W03 6/8·5/9역/단절/중복/관할, M05 W4B01~05 동일성/편집/예측, M06 L01/03/04, M07 B01, M08 자연 편집·예측 | **DEV-027 수용 범위 연결**. 이름/순서/교차 슬롯으로 제한 우회 금지, 잠금/사본·현 초안 분리 | 신규 실제 이름판 소비 계약·비편집 읽기 확장은 G02에 한정 |
| AC-05 / S3-03·04·05·07 | M05 비음수/음수·정상 RNG3분기·설득1회/640000, M06 현재/과거 접수/효력, M08 정상/별도 분기, M10~13 E01 및 실제 재접수 | **수용 근거 연결 / DI-03 제품 수용 완료**. 0/음수 경계의 순수/격리 fixture와 자연 성공 구별 | 과거 일부 seed 내부 OS RNG·GUI command ID 미관측은 G03. 같은 정책·기능 재승인 없음 |
| AC-06 / S3-06·09 | M01 원장/시간, M02 W05 기성/중단/재개·Q05 배속, M04 표준 공사, M06/M08 자체 사업에서 같은 계약/원장·표준 공사 | **기존 W05 + 자체 사업 연결 수용**. 비용 발생/지급·R/K·최종 미지급/공정 완료 구별 | TEST_ONLY 자금/빠른공사 반례 원범위 보존. 빠른 별도 전체 E2E 추가 없음 |
| AC-07 / S3-06·09 | M02 시험/안전·빠른 첫 결함/수리/재시험·중복/영업 차단, M04/M08 표준 시범·안전·개통 | **기존 수용과 VS 연결 완료** | 빠른 경로의 한정 반례를 자연 전체 완주로 바꾸지 않음. 새 제품 잔여 특정 없음 |
| AC-08 / S3-06·09 | M03 W06 OD·도착·운임/만족/0·정산과 운영 GUI, M04/M08 실제 완료 통행·영업 보고, M10 DI-03의 예측/실운행 같은 수요판·carry | **승인된 계산·운영 UI 수용 재사용**. 정상 실적과 CLOSE-01/경계 자동 분리 | 대표 운행 표시를 전 열차/정차·최종 아트/성능 보장으로 확대하지 않음. 최종 MVP 표현/사용성 범위 G04 |
| AC-09 / S3-06·08·09 | M04 유효보고→P01조회·P07복귀(F1~3), M08 같은 자체사업 보고→후보, M06/M07 query 무지급/무추첨, 기존 자금 보호 | **관측 경로·자동 무효과 연결 완료** | 마지막 과거 OS raw counter는 G03. 두 번째 실제 수주 의무 없음 |
| AC-10 / S3-06·09 | M01 C/R/F/K/A/B 원장·자정, M02/M03 지급/기성/도착/마감, M05~08 허가액·계약/지급 및 두 사업 격리, M10 다른 사업 수요/사건 격리 | **기존 장부/정산·연결 수용 재사용**. 800000/640000과 실제 지급 구별 | 승인 장부 예시·자동 경계와 자연 GUI 실적을 혼합하지 않음. 전체 VP 동일 입력 결과 비교는 G01 |

## 4. VP-01·VP-02와 재현 증거의 정확한 경계

| VP 구성 | 기존 근거·판정 | 최종 증거표에 남긴 차이 |
| --- | --- | --- |
| VP-01 정상 독립 실제 경로 | M08 Track A 동일 P-A·정상 seed2/sample50/draw1 → 시청/정부 → 계약/지급 → 표준 공사/시범/안전/개통 → 유효 영업 보고 → 후보/복귀. M09 입력/복귀 후속, M14 Owner DEV-027 DONE | **자연 경로 수용 완료**. 최신 main의 새 완주로 변경하지 않음. 시청0은 M05/M06의 경계 증거이며 자연 GUI에서0 관측을 주장하지 않음 |
| VP-01 별도 정부/설득/사실 경계 | M05/M06/M07 정상 seed0/8/1 자동, M08의 별도 GUI 관측 범위, M10~13 DI-03 예정/발생·성공 소비/실패 미소비/표시 | **승인된 분기 범위 수용 연결**. seed별 내부 raw·당시 캡처 한계는 원문 보존; 실패 분기마다 전체 재완주를 요구하지 않음 |
| VP-02 정상 독립 실제 경로 | M04 자연1115A + 국소1115B, M02/M03 기존 기능 수용, Stage 2 DONE | **자연 경로 수용 완료**. 1115B는 setup 기반 보완이며 별도 독립 전체 정상 완주로 세지 않음 |
| VP-02 별도 탈락·이동·동일 회차 제한 | M02/S2의 입찰 모델·Q03~05·QA 수용에서 정상/실패·반복 거부 재사용 | 실패 자동 근거는 존재. [C §6][C]의 ‘별도 탈락 실행→다른 사업 접근’에 대응하는 실제 실행/화면 식별은 이번 공개 색인 대조에서 **NOT_VERIFIED**. G01에서 기존 원본 위치부터 확인 |
| 두 VP의 동일 초기/규칙/시드/명령·효력시각 재현 일치 | M01/M02 W02·Q05/W05/W06 경계·분할, M05 `W4B-30/speed_split_replay`, M06 `chunk_speed/chunk_city`, M10 `DI03/boosted_split_carry` | **각 자동 단언은 원범위 재사용**. W4B-30은 정부 심사 T452의 proposal snapshot 비교이며 실제 공사/운영/최종 보고까지 동일 입력을 재생한 비교가 아님. M08 A/B는 시각/입력이 달라 서로 재현 일치 증거가 아님. 두 VP 전체의 동일 명령 결과 비교 연결은 **NOT_VERIFIED (G01)** |

G01은 새로 발견한 게임 결함 또는 DEV-027 종료 철회가 아니다. C §6의 MVP 최종 증거 요구와 기존 인수의 범위를 정확히 분리한 것이다. 신규 전체 GUI나 새 러너부터 발주하지 않고 **기존 로그/재현 결과에서 해당 비교가 이미 존재하는지** 우선 확인한다. Stage 3에서는 이 차이의 적용 시점을 S3-09/11에 명시해야 하며, MVP 최종 충족으로 바꾸려면 실제 증거 또는 Owner의 명시적 범위 처리가 필요하다.

위 자동검사의 범위는 고정 main의 [W04B `_test_time_and_observation`](https://github.com/wisberry2022/MetroManager/blob/7ca1f3c5beb40cddcd43b0e9b9596667737d7a20/tests/game/run_w04b_tests.gd#L412)과 [제품 제안 UI 검사](https://github.com/wisberry2022/MetroManager/blob/7ca1f3c5beb40cddcd43b0e9b9596667737d7a20/tests/game/run_proposal_ui_tests.gd)를 정적으로 대조했다. 공개 색인에서 연결하지 못한 증거가 비공개 원본에도 없다는 뜻은 아니다.

## 5. 11 MUST·실행 품질 대응

| 기능 | 대응 | 현재 연결 |
| --- | --- | --- |
| F-ADM-001 | AC-01/02 | M01/M02, 관할·공고 기존 수용 |
| F-CITY-001 | AC-01/04/08 | M01/M05/M10, 수요/OD와 실제 운행 |
| F-COMP-001 | AC-10 | M01/M03/M04/M08, 시철·재무·사업별 자금 |
| F-BID-001 | AC-02/03·VP-02 | M02/M04; VP 별도 실행 대응 G01 |
| F-PROP-001 | AC-04/05·VP-01 | M05~14; DEV-027 DONE |
| F-CONST-001 | AC-06/10 | M02/M04/M06/M08 |
| F-OPEN-001 | AC-07 | M02/M04/M08 |
| F-OPS-001 | AC-08 | M03/M04/M08/M10; 최종 표현/환경 G02/G04 |
| F-FIN-001 | AC-08/10 | M01/M03/M04/M08 |
| F-NEXT-001 | AC-09 | M04/M08 및 자동 query 무효과 |
| F-TIME-001 | AC-06/08 | M01/M02/M05/M06·분할/정지·마감, 전체 VP 비교 G01 |

이는 11 MUST의 **증거 추적 누락 방지표**다. 제품 최종 가독성·지원 PC/배율·Windows export·FPS·외부 사용성은 M14로 자동 수용되지 않는다. 저장/불러오기 SHOULD와 POST-MVP 회사 상태·평판/조직/기관 기획을 Stage 3 MUST로 추가하지 않는다.

## 6. 실제 잔여·이월·재개 조건

| ID·우선 | 현재 상태 | 최소 후속 / 담당·적용 시점 | 완료 신호 |
| --- | --- | --- | --- |
| G01 / P0 취합 | **FINAL_VP_EVIDENCE_LINK_NOT_VERIFIED**. VP-02 별도 탈락/다른 사업 이동, 두 VP 동일 명령의 최종 상태·원장·보고 비교 식별이 부족 | HQ가 DEV의 기존 패킷/재현 결과에 `run ID·시험 SHA 또는 base+hash·명령/효력시각·비교 대상·실제 결과·관측 유형`을 연결. Planning은 의미 차이가 있을 때만 확인. 기존 증거가 없을 때 부족 필드/최소 보완/적용 시점을 Owner에게 상정. **새 GUI 전면 재실행이나 DEV-027 재개방 지시 아님** | 증거 연결 또는 잔여의 후속 시점/담당에 대한 명시적 처분. Stage 3 종결 자료에는 차이를 명시; 전체 MVP 최종 인수 전 증거/범위 처리 |
| G02 / P1 | **F08_OPEN / FINAL_SPEC_PENDING / PRODUCT_APPLICATION_SCOPE_PENDING** | #92와 S3-12 F01~04 재사용. HQ/Owner: 이름 작성·승인 담당과12행 공급 창구, 기준 PC·용도·배율. DEV/Design AGT-DSG-0004: 실제 이름/버전·오류/읽기 계약, 폰트 파일/권리/fallback·환경, 채택 변경의 최소검증. 현행 유지·실제 적용·후속 시점을 한 표로 확정 | S3-10 적용/이월 처분과 담당/시점. 기존 O01~07/S1/E1/F1/N1/A1/P1 재선택 없음. #92 전체 close가 Stage 종료 자동조건 아님. 아직 결정되지 않은 새 이월을 승인된 것으로 쓰지 않음 |
| G03 / 비차단 | **C01~05 원 PARTIAL/INCONCLUSIVE/NOT_VERIFIED 보존**, S3-12 수용 완료 | #104에서 실제 직접 변경·반대 증거·증거 신뢰성 문제 또는 더 넓은 인수 주장 시 해당 필드/시점만 재검토. 현재 추가 독립 GUI/제품 요청 없음 | 유지 기록·영향이 생길 때만 국소 조치. 정확한 과거 수치의 소급 생성0 |
| G04 / 후속 MVP | **W09·최종 실행 품질/사용성 인수 별도** | DEV·Design/HQ·Owner: 합의 환경의 export/실행·표현/성능 목표, 필요 시 외부 사용성 범위/표본/예산을 구체화. 현 Stage 3의 기본 추가조건 아님 | 실제 승인 범위의 후속 티켓·증거·최종 인수. 최종 FPS/지원 규격을 지금 임의 확정하지 않음 |
| G05 / 병행 | **OWNER_APPROVED_DEFERRED / NO_BACKUP_REPORTED / RESTORE_NOT_RUN** | #139 Owner 정본·보관 담당 확정 유지. 백업 대상/접근/일정 마련 시 보관 담당 실행·INF 검증 지원. 다음 인계 때 이월 상태 연결. 일정 NOT_SCHEDULED | 원본+정정 보존·실제 복구 증거 또는 후속 처분. Stage 3 새 일괄 차단 아님 |
| G06 / P0 문서 | **OWNER_SUBMISSION_APPROVED / MAIN_FILE_UPDATE_PENDING** | HQ: 본 표·PM-020·S3-12·README·완료된 착수요청의 갱신과 PM-023 Commit/Push/PR을 Owner가 승인. 실제 제출 SHA·필수 CI는 PR에 연결 | 승인된 작업 브랜치 제출·필수 CI 확인 후 별도 Owner main 병합 결정. 기존 제품 결정의 효력은 문서 PR을 기다리지 않음 |
| G07 / 최종 | **S3_11_OWNER_DECISION_PENDING** | HQ가 S3-01~10/12·필수 CI·G01/G02 처분·G03~05 후속을 취합해 Owner에게 Stage 3 최종 판단 요청 | Owner 명시 결정·공식 기록. DEV-027·S3-12 재승인 없음 |

## 7. 필수 CI와 이번 검증 수준

M01/M02~04 및 S3-12 E01~08의 원 제출 CI는 각 기존 인수표의 고정 head/실행 링크를 재사용한다. 아래는 2026-11-29 HQ가 원격 check-runs에서 재조회한 DI-03 최종 제출 head다.

| PR | 제출 head | policy | department-policy |
| --- | --- | --- | --- |
| #189 | `57cec9f885ac22f28c4ec39bc590b02b29434045` | [SUCCESS](https://github.com/wisberry2022/MetroManager/actions/runs/46133852293/job/140944699592) | [SUCCESS](https://github.com/wisberry2022/MetroManager/actions/runs/46133852226/job/140944702554) |
| #190 | `98749216f179677b5e85d64a4d7f21a6b6adc75a` | [SUCCESS](https://github.com/wisberry2022/MetroManager/actions/runs/46199100217/job/141147035074) | [SUCCESS](https://github.com/wisberry2022/MetroManager/actions/runs/46199100329/job/141147037438) |
| #191 | `b7e1098d2779fe285c45b61f55725dcc75c27449` | [SUCCESS](https://github.com/wisberry2022/MetroManager/actions/runs/46205698361/job/141167762076) | [SUCCESS](https://github.com/wisberry2022/MetroManager/actions/runs/46205698390/job/141167763949) |

PR #190의 비필수 출처 job은 REPORT_ONLY/DIAGNOSTICS/MANIFEST_BASE였다. 그 success를 DECLARATION_CONSISTENT·신원/Owner 승인 인증으로 바꾸지 않는다. HQ는 이번 문서 대조에서 원본 ZIP 전체 재해시·물리 환경 재인증을 수행하지 않았다. HQ 신규 게임 자동검사·Godot 로드·플레이/GUI·독립 GUI·빌드/export·성능·백업 복구는 각각 **NOT_RUN**. 문서 검사와 게임 검증을 구분한다. 명세 변경 요구 **NONE**.

[OD]: https://github.com/wisberry2022/MetroManager/issues/185#issuecomment-7248753844
[HQ]: https://github.com/wisberry2022/MetroManager/issues/186#issuecomment-7248776940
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
