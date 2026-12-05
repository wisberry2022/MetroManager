# DEV-030 · DR-05 MVP 공통 UI 적용과 P07 보완

- Development / AGT-DEV-0004 · 2026-12-05 KST · 통합 검토
- PM-027 / DR-05 · [#227](https://github.com/wisberry2022/MetroManager/issues/227) · `codex/DEV-030-dr05-mvp-application`
- 구현·검증 기준 `9e8bcab952a799c825fbcc8795952d998b450315`. 제출 전에는 최신 main을 기준으로 기획·인프라 문서의 진전을 대조했다. 승인된 변경 16경로 및 최종 Release 제품 매니페스트 93경로의 SHA-256을 대조했다.

## 근거와 승인

채택 D안 v0.13.0, DR-02 v1.0과 DR-03 인계 규격 `metromanager-ui@0.1.0-draft.4`를 적용한다. Owner는 candidate-06 적용과 P07 우선 보완, 각 검수 후보의 실행 범위, P07 독립 GUI 및 성능 결과를 승인했다. 이번 승인에 candidate-06과 P07의 공동 Commit·Push·PR 및 필수 CI 통과를 조건으로 한 main squash 병합이 포함된다. [DR-03 인계](https://github.com/wisberry2022/MetroManager/issues/225#issuecomment-7428470684) · [DR-04 근거](https://github.com/wisberry2022/MetroManager/issues/226#issuecomment-7434348502) · [DR-05 범위](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7434749504)

## 적용 경로

| 경로 | 적용·수용 기준 |
| --- | --- |
| `assets/ui/metro_manager_theme.tres`, `scenes/stage1.tscn` | 공통 Theme·업무줄·회사/총자산 도움말과 작업 창을 연결한다. 툴팁의 읽을 수 있는 대비와 P07 마감 요약·고정 하단 표면을 적용한다. |
| `scripts/ui/stage1_view.gd`, `scripts/ui/stage1_workspace.gd`, `scripts/ui/stage1_workspace.gd.uid`, `scripts/ui/work_panel.gd` | 안정 역 ID의 읽기·명시 추가, 메뉴를 먼저 닫는 Escape, 작업 창 기하·초점 복귀를 유지한다. P07 고정 하단과 마감 요약 초점을 연결한다. |
| `scripts/ui/tender_view.gd`, `scripts/ui/proposal_view.gd`, `scripts/ui/construction_view.gd`, `scripts/ui/operations_view.gd` | P01 공고/회차·사업·발주기관·마감·상태를 다섯 열 또는 354폭의 적층으로 읽는다. 제안·공사·운영의 전환에서 창과 기존 권위 가드·발신점을 유지한다. |
| `scripts/ui/finance_view.gd` | 마감일과 요약값을 먼저 읽고 현재 누계에 관측 시각을 표시한다. 새 보고 상세는 접힌 상태로 시작한다. 공고 조회·돌아가기를 고정하며 같은 보고에 원값·펼침·스크롤·조회 초점을 복원한다. |
| `tests/game/run_construction_gui_cases.gd`, `tests/game/run_construction_ui_tests.gd`, `tests/game/run_operations_gui_cases.gd`, `tests/game/run_s01_exception_tests.gd`, `tests/game/run_tender_ui_tests.gd` | 기존 진입점의 공급·입력·복귀, 보고 시점/결측, 354폭과 게임 효과의 직접 영향 검사를 연결한다. |
| `docs/engineering/tasks/DEV-030_DR05_MVP_APPLICATION.md` | 필수 DEV 작업 티켓과 검증 기준을 기록한다. |

총자산은 HUD·현재/마감 P07에서 `NOT_PROVIDED`이며 수치 공급은 별도 작업이다. 기존 Session·원장·명령 계약을 적용했다. 사업 표현과 지도·HUD의 추가 시각 개편, 총자산 평가 도입은 이 티켓의 적용 범위 밖이다. 승인 명세 변경 필요 없음.

## 검증

| 확인 | 결과 |
| --- | --- |
| candidate-06 DEV 자동 | `run_w07_tests.gd` 372개, `run_tender_ui_tests.gd` 461개, `run_s01_exception_tests.gd` 385개, 공사 GUI 초점 회귀 725개, 최대화 `run_operations_gui_cases.gd -- --auto --dr04-maximized` 441개. 각 실패 0. |
| candidate-06 Design | P01 공고 열/적층, 제안·공사 좁은 폭, 툴팁, Escape 보완 PASS. 실제 P07→P01→동일 보고 복귀 2/2 PASS. 후보 PCK `01609af7d173c4a1a010aaf498cf6198273c04b9a7b3a014fa7ad397d699e5cd`. |
| 최종 P07 DEV 자동 | `run_s01_exception_tests.gd` 402개, `run_operations_ui_tests.gd` 158개, 헤드리스 `run_operations_gui_cases.gd -- --auto` 455개, 일반창·최대화 렌더 각 467개. 합계 1,949개 실패 0. |
| 최종 P07 로드·빌드·플레이 | Godot `4.7.2.stable.official.ed1daf0bf`에서 `--headless --editor --import`와 `--export-release "Windows Internal x64"` 종료 0. 지정 PC에서 S01 초기화·P07 최초 진입·354폭·돌아가기 및 정상 종료 확인. |
| 최종 P07 Design 독립 GUI | 지정 Windows 200% 일반창·최대화, 354폭, 하단 조작 및 가림 입력 PASS. T5814의 실제 보고 `run--9223371981540293200/day-4`에서 두 `QUERY accepted:true`와 같은 보고·창 복귀 2/2 PASS. |
| 최종 P07 성능 | 같은 Windows Release에서 S01 6역·8역 및 실제 영업 P06→P07을 30초 안정화·60초씩 각 3회 측정했다. 평균 표시 FPS ≥30·p95 ≤33.4ms·필수 조작 기준에 9/9 PASS. 영업 평균 표시 FPS 56.65–57.56·p95 16.80–16.87ms. 영업은 배터리 상태였으며 1·3회차에서 100ms 이상 간격 각 1건, 3회차 표시 시각 누락 8건을 보존했다. |

최종 후보 EXE SHA-256 `d34d36f3be1a6c49c56525ae86469b92e4f417ddf0b43cf00dd80c385c4b0562`, PCK SHA-256 `21ba92d7104da20656b4456689b6674d034a86e16e056219bc9343176e75c051`. 제출 전 저장소 정책 검사와 파일 대조를 수행한다. 실제 참여자 관찰은 `NOT_RUN`이다. Build·PresentMon CSV·Design 캡처 원본은 Owner 로컬 검토 자료다. 단계 종료는 #227의 부서 판정과 HQ·Owner 판단을 따른다.
