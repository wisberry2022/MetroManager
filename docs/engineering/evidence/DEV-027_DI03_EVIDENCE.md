# DEV-027 DI-03 모델·실제 공급 및 L2 검토 패킷

Development / AGT-DEV-0004 · 2026-11-28 KST · #185 후속.
작업 기준은 PR #187 병합 main `a1e2534232e4cc71425a47c530240625784c0ae9`다. 로컬 브랜치는 `codex/DEV-027-di03-supply`이며 실행 소스의 SHA256과 실제 payload는 [결과 JSON](DEV-027_DI03_RESULTS.json)에 함께 기록한다. [착수 범위](../tasks/DEV-027_W04B_VS02_IMPLEMENTATION.md#23-pm-022-di-03-모델과-공급-착수--2026-11-28) · [PM-022 요청](../../hq/requests/PM-022_DI03_DEPARTMENT_REQUESTS.md) · [A1+B1 정본](../../planning/tasks/PLN-016_E01_OWNER_DECISION.md)

## 1. 실제 소비 계약

Session의 `proposal_ui.snapshot`과 기존 Pipeline `proposal_snapshot()` 경로를 사용한다. 기준 시점은 봉투의 `run_scope`, `simulation_minute`, `snapshot_revision` 및 상위 관측의 `T_COMPLETE`로 연결한다. 제안의 현재 상태, 과거 심사 사본, 요청의 당시 결과는 각자 보존한다.

| 범위 | 실제 필드·입력 | 소비 의미 |
| --- | --- | --- |
| UI11 실패 근거 | `proposals[].decisions[].submission`, `decision_id`, `target_decision_id`, `fact_pending` | 정부 부적합은 해당 심사 계획, 설득 실패는 연결된 보류 계획. `fact_pending`은 실패 당시 예정 기록이다. |
| UI12 현재 사건 | `fact_supply.available/status/scheduled/facts` | `READY`의 빈 배열은 정상 0건이다. `scheduled`는 발생 전, `facts`는 발생 후다. `failed_at/scheduled_at/occurred_at/effect_at`와 고정 `basis_*`·`origin_districts/target_od_ids`를 보존한다. |
| UI12 사용 이력 | 사건의 `used/consumed_at/consumed_by`, 요청의 `registered_at/admitted_at/effective_at/fact_consumed_at/consumed_fact_id` | 현재 효과판과 사실 사용 이력은 독립적이다. 등록 상태·접수 결과·완료 판정을 각 시점 값으로 표시한다. |
| UI11/12 재접수 | `proposals[].government_retry_state`의 `applicable/allowed/reason_codes/failure_decision_id/fact_id` | L2용 실제 자격 결과다. `submit_government_review`에 현재 `binding`과 시청 승인 `decision_id`, 표시된 `fact_id`를 공급한다. 정부 실패 근거는 별도 `failure_decision_id`로 연결한다. 최초 제출에는 `fact_id`를 보내지 않는다. |
| 예측·운행 | `draft.demand_profile`, `draft.prediction.current.value.od_pairs`, `business_contract.permitted_plan.demand_profile`, 운영 `source.demand_profile/od_pairs/carry_denominator` | 사건 ID·사업 ID·효력시각·출발 동·배율·수요판을 사용한다. OD의 기존 `daily_demand`는 원값이다. 대상의 실제 수요는 `effective_daily_demand`의 정수 분자/분모다. 기존 출발/도착 역 배분과 접근성은 유지한다. |

요청은 기존 Session `request_proposal`로 전달한다. 동일 `command_id`로 조회·재전송 시 이미 기록한 결과를 사용한다. 효력 시점에도 현재 계획·예측·시청 승인·최신 관련 실패와 발생/미사용 사실을 검사하고, 성공 접수에서만 한 번 소비한다. 공급에서 관측한 제한 사유는 `FACT_NOT_OCCURRED`, `PREDICTION_NOT_CURRENT`, `CURRENT_CITY_APPROVAL_REQUIRED`, `STALE_PLAN_OR_PREDICTION`, `NEW_FACT_REQUIRED` 등이다. 기수용 UI-1 일반 액션에는 기존 표시 사유를 유지하고 사실 지정 액션은 해당 L2 이후 연결한다.

Pipeline 내부에서는 마감 뒤 기존 제안 심사 완료 단계에 E01 효력을 적용한 후 해당 분의 접수를 검사한다. 완료된 분을 보고 새로 넣은 입력은 기존 T+1을 따른다. 증가량은 출발 동을 중복 제거한 후 정확한 ×5/4로 계산한다. carry가 있는 예측 구간을 연결할 때 분모가 10800에서 43200으로 바뀌므로 기존 분자를 4배로 환산한다. 운영은 허가 계획의 효력 수요판을 고정해 사용하며 원본 도시 수요·목적지 접근·용량·코호트/운임 처리 순서는 유지한다. 이미 관련된 슬롯은 하나의 사실만 새로 예약하고, 복수의 관련 공급 후보가 있으면 최초 실패의 활성 수요판을 한 개 선택한다.

## 2. D01 경계와 증거 위치

| 행 | 검증 경로 | 관측과 인수 범위 |
| --- | --- | --- |
| D01-01 | W04B 모델 정상 RNG의 정부 부적합과 설득 실패 | P-A 출발 동 D01/D02/D03/D04/D08. D08 역 2개를 하나로 합친다. 설득 당시 편집 초안이 바뀌어도 보류 사본을 사용한다. |
| D01-02 | 이름·역순·역 교체·교차 슬롯 및 별개 사업 경계 | 관련 슬롯은 같은 사건 ID를 사용한다. 별개 슬롯은 겹치는 출발 동에서도 자기 사건의 효력만 소비한다. |
| D01-03 | 실제 Session/Clock 입력, seed 4 | 정부 부적합 T600, 정지 중 T2039 유지, T2040 발생·효과 각각 1회, T2041 동일 상태. 효과 시점에 해당 예측은 무효화되고 별개 P-B 예측은 유지된다. |
| D01-04 | 실제 Session, 승인 예시 외 소수 격리 검사, seed 1 직접 운영 연결 | D08 200→250, D04→D05 미접근 유지. 격리 입력 101→505/4, 기존 carry·다음 분 도착 보존. 허가 뒤 처음 열린 운행에서 예측 OD와 운영 OD, 수요판이 일치한다. |
| D01-05 | 실제 Session, 성공·실패 재접수 | T2099 등록 미소비, T2100 접수 성공 소비, T2160 재실패 뒤 T3600에도 새 사건과 환급 0. 별도 실행의 계획 변경은 T2072 효력 재검사에서 실패하고 사실·추첨을 변경하지 않는다. |
| D01-06 | 실제 봉투와 원본 snapshot, 소속 guard | 상태/명령/사유와 원천판을 공급한다. 대상 화면은 A/B L2 확인 대기다. |
| D01-07 | 원장·마감 불변 검사와 직접 영향 자동 회귀 | 발생/소비 경로의 금전 효과 0, 기존 확정 일일보고 유지. 원래 읽기·복귀/전수 GUI의 수용 근거를 재사용한다. |

## 3. 검토 요청과 잔여

- **Planning**은 실제 대상·획득/소비/재실패·carry가 A1+B1에 부합하는지 대조한다. 현재 DEV의 명세 변경 요청은 없다.
- **Track A**는 UI11/12에서 예정·발생·사용·접수 실패 및 현재 가능한 행동의 연결, 재접수의 P-A/P-B 및 근거 계획을 대조한다.
- **Track B**는 같은 패킷의 RP-01/02/08 및 영향 EX에서 정상 0건, 공급 오류·옛 소속, 현재 액션과 과거 결과, 수요판 및 문구 경계를 대조한다. 영향 화면의 재심사 필요성은 해당 변경으로 판단한다.
- DEV 자체 OS GUI, 독립 GUI/Design 수용, 자연 VS-02 재완주, 빌드/export, 원격 CI 및 Git 제출은 이번 로컬 D1/D2 결과에서 NOT_RUN이다. 화면 통합과 제품 수용은 대기다. 기존 비의존 한정 종료, F-08/최종 규격, 기존 PARTIAL 및 S3-12/HQ·Owner 최종 인수 경계를 유지한다.

## 4. 실행 식별과 보존

Godot 4.7.2 headless에서 W04B, Session API, VS-02 자동 공급·운행, 제안 화면 자동, W03, W06을 실행했다. VS-02 자동의 DI-03 경로는 seed 1로 정부 부적합 후 사실을 사용한 다음 허가·표준 공사·개통·첫 운행의 영향을 확인했다. 이 경로의 D08 carry는 개통 분 8000/43200에서 다음 분 16000/43200으로 이어졌다. 별도 seed 4의 실패 경계는 정상 엔진 추첨 97·99를 유지했다. 격리 predictor 101·0 입력은 제품 원본에 반입하지 않았다.

`--headless --editor --quit` 로드는 exit 0이고 엔진 로그에 오류가 없었다. 자동 검사별 명령·결과·원본 해시, 변경 소스 SHA256, 시점별 원장과 실제 봉투 표본을 [JSON](DEV-027_DI03_RESULTS.json)에 둔다. 임시 import 메타데이터는 격리 사본에서 생긴 미추적 파일만 정리했다. 도시·제안 데이터는 기준 Git blob과 일치하며 공유 작업 트리의 기존 데이터 변경 2개를 보존했다.

Agent-ID: AGT-DEV-0004
Task-ID: DEV-027


## 5. UI11/12 기능 L2 반영과 국소 화면 확인 — 2026-11-28

[기능 L2 한정 수용](https://github.com/wisberry2022/MetroManager/issues/185#issuecomment-7238259500)의 두 조건을 PR #189 병합본 `0c5dc3935261a70661ca98c7889a953a9d7b64ad` 기준 로컬 브랜치 `codex/DEV-027-di03-ui11-ui12`의 기존 제안 화면에 반영했다. [작업 범위·정확한 경로](../tasks/DEV-027_W04B_VS02_IMPLEMENTATION.md#24-ui1112-기능-l2-반영-착수--dev-027)

- 정부 일반 제출의 기존 버튼을 재사용한다. 재접수는 `government_retry_state`의 현재 자격에 따라 동일 슬롯·계획/예측 binding, 현재 시청 승인 `decision_id`, 유효 `fact_id`를 보낸다. 관련 슬롯에서 같은 사실의 미처리 접수도 함께 확인해 대기 중 새 요청을 차단한다.
- `fact_supply`의 유효 0건, 예정, 발생·효력, 미사용과 사용을 근거 계획에 연결한다. 기존 정부 일반 제출 사유는 공급 상태를 나타내는 데 사용하지 않는다. 요청 이력에서 접수/사용 시각과 당시 실패를 표시하고 버튼 옆에 현재 제한을 표시한다.

| 표본 | 실제 Control 및 명령 확인 |
| --- | --- |
| T2039·T2040 | 사건은 T2039에 예정 상태로 표시된다. 별개 슬롯은 관련 사실 없음이다. T2040에는 발생·효과와 미사용이 표시되며 현재 예측이 필요한 사유를 보인다. |
| T2099 | 모델의 `government_retry_state.allowed`는 true이고 사실은 미사용이다. UI는 같은 사실의 접수 대기를 표시하고 버튼을 비활성화한다. 같은 버튼의 콜백을 다시 호출해도 새 명령 발행 0, Session 상태 차이 0이다. |
| T2100 | 실제 접수 성공 결과에 소비 시각 2100이 연결된다. 화면의 대기 이력이 실제 접수와 추가 사실 사용 시각으로 갱신된다. |
| T2072 별도 실행 | 등록 뒤 계획 변경으로 효력 검사 `STALE_PLAN_OR_PREDICTION`이 발생한다. 이력은 “요청 후 계획 또는 예측이 변경됐습니다”, 현재 버튼은 “현재 계획의 예측이 필요합니다”로 표시한다. 사실은 미사용이고 RNG 추첨 횟수는 그대로다. |
| T3600 | 최초 사용 상태가 유지되고 동일 사업의 추가 E01은 없다. 현재 버튼에 새 사실 필요 사유가 표시된다. |

기존 runner가 실제 Stage1 Host와 제안 Control을 사용한다. 버튼 신호와 게임시계 진행은 자동 입력이다. `run_proposal_ui_tests.gd`의 새 직접 영향 단언 33개를 포함해 전체 243개가 통과했다. 기록 JSON은 파일 저장 성공 단언 직전 242개를 기록한다. `.local/validation/di03-ui11-ui12/proposal-api/results.json`의 SHA256은 `eebea4460b9207b300f968b163e10c9cf1e84bb40b3a0d59b4c2a87025e2e8fd`다. `DI03_VIEW_*`에 화면 문자열·버튼 상태와 실제 제안 봉투가 있다.

Godot 4.7.2의 `--headless --script tests/game/run_proposal_view_tests.gd` 전체 회귀 888개가 통과했다. 기존 키보드, RP/EX 지역 오류 가드의 동작, K01/F04 포커스·복귀 단언이 포함된다. 회귀 JSON SHA256은 `e3028ade192025d2d08d48be7737f2d59727f1143e4bef52f21789718db25211`이다. `--headless --editor --quit` 프로젝트 로드는 exit 0, 엔진 오류 0이다. 결과는 같은 실행 디렉터리의 `proposal-view/`, `load/`에 있다. PR #189 원본의 결과 JSON SHA256 `5d1936058ab2682f0a78aed9d8807f1fa574d526d7142eef9444f0b309c8f830`를 보존했다.

| 실행 소스 | SHA256 |
| --- | --- |
| `scripts/ui/proposal_view.gd` | `8c4bf1846ea2571f466626f09f4c5c690da3a42816dfa7556c3f24a5b80456e5` |
| `scripts/ui/proposal_presentation.gd` | `24c823500f60d953a9dd8493c76ce56fc8ba3fbd4aa17dae7bd488b4d62bfc62` |
| `tests/game/run_proposal_ui_tests.gd` | `198da0075cda18a220a6f328b786a538b6bac0f3ce0472dd5eb2ce6dff153bd3` |
| `tests/game/run_proposal_view_tests.gd` | `6a7d4ec2ad70f838ffd75ea716cd8bb5054da94eba4dabe3e6f4f25c0b73b4b6` |

RP/EX 세부 판정, 제품 화면 수용 및 최종 인수는 대기다. DEV 자체 OS 입력, 독립 GUI, 자연 VS-02 재완주, 빌드/export, 원격 제출은 이번 로컬 변경에서 NOT_RUN이다. 게임 명세 변경 필요 없음.


## 6. D01-06 하단 요청 결과 표시 보완 — 2026-11-29

[PR #190 독립 GUI 판정](https://github.com/wisberry2022/MetroManager/issues/185#issuecomment-7247861183)은 예정→발생, 대기 중 중복 차단, 성공 소비, 실패 미소비를 관측 범위에서 한정 수용했다. 최초 정부 요청을 실제 접수하고 심사 판정까지 완료한 후에도 하단에 이전 “접수 대기”가 남는 표시 차이가 있었다. 성공 재접수 때 슬롯 이동 없는 하단 상태는 그 독립 실행에서 NOT_VERIFIED다. 원 판정과 증거는 보존한다.

기준은 `a80ed537491ac88108c566fb17794965f6765e87`이다. 하단 피드백이 접수 대기를 표시한 명령 ID를 기억하고, 다음 채택 봉투에서 같은 슬롯·같은 명령의 결과를 읽는다. 성공은 실제 접수 시각, 실패는 접수 실패 사유로 갱신한다. 준비용 편집의 즉시 응답 뒤에도 기다리던 요청의 효력 결과를 확인한다. 본문 심사 판정과 버튼 옆 현재 행동 사유는 각각의 기존 값을 표시한다.

| 국소 검수 행 | 입력과 확인 범위 |
| --- | --- |
| 최초 정부 요청 | seed 1. P-A에서 T539에 등록한다. 추가 명령 없이 정상 게임 시간을 진행해 T540 실제 접수와 T600 정부 거부 판정을 확인한다. 하단 접수 결과와 본문 판정을 각각 대조한다. |
| 재접수 성공 | seed 4. P-A에서 T2099 등록 후 동일 슬롯과 요청 ID를 유지한다. T2100에 별도 명령 없이 하단 실제 접수, 본문의 1회 소비 시각, 이전 대기 문구의 해소를 확인한다. |
| 재접수 실패 | seed 1. P-A의 T2071 등록 화면을 먼저 기록한다. 접수 전 S11 추가는 실패를 만드는 준비 입력이다. T2072 처리 이후 새 명령을 보내기 전 하단과 본문의 당시 실패, 현재 예측 필요, 사실 미사용을 대조한다. |

실제 Stage1 Host·Control을 사용하는 기존 runner의 자동 입력이다. `godot --headless --path . --script tests/game/run_proposal_ui_tests.gd -- --di03-controls-only`를 기준본과 수정본에 같은 방식으로 실행한다. 기준본에서는 새 단언 44개 중 하단 실제 접수 3개, 실패 표시 1개가 실패해 exit 1이었다. 실패 준비 입력은 실제 계획 편집을 거친다. 원 실행과 새 결과는 `.local/validation/di03-feedback/`에 구분해 보관한다.

수정본에서 국소 자동 검사 44개와 `--headless --script tests/game/run_proposal_view_tests.gd`의 기존 View 회귀 888개가 모두 통과했다. `--headless --editor --quit` 프로젝트 로드는 exit 0이며 엔진 오류가 없었다. 수정본의 실행 소스와 로컬 증거를 다음 SHA256으로 식별한다.

| 파일 | SHA256 |
| --- | --- |
| `scripts/ui/proposal_view.gd` | `d43d4712b2933b647af23d01d69ea280c61d54701ea9abf8d6836a3ec08c6d1e` |
| `tests/game/run_proposal_ui_tests.gd` | `e798ed469594b9e83e9c7af0ed9c2131a402064402b18231defd014ee636d897` |
| `baseline.json` | `132b7dcc52341e57ce1eba3a2a12be545beb0cb0439ff8a462486b7903a41ed3` |
| `target/results.json` | `a3663246c195bb30530ed767e5ccb6b8759587e8df8a847124df0281816034d7` |
| `view/results.json` | `0176526ea067b5534732293160e6686e95cac1f756b289d41df6843fb6731001` |

자체 OS GUI 입력, 수정본의 독립 GUI, 자연 VS-02 전체 재실행, 빌드/export와 원격 제출은 NOT_RUN이다. RP/EX 세부 판정, 제품 화면 수용과 S3-12/Stage 최종 인수는 대기다. 게임 명세 변경 필요 없음.
