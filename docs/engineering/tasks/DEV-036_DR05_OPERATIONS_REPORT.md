# DEV-036 · DR-05 영업 현황·보고 통합과 총자산 표시

Development / AGT-DEV-0004 · 2026-12-08 KST · REVIEW

- 착수 main `d632738dad51fbb786d1643ed60623119ca03710`
- 적용 기준 D안 v0.13.1 / DR-02 v1.0 / `metromanager-ui@0.1.0-draft.4`
- [기준과 전이표](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7447802899) · [Owner Q1~Q4](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7447433846) · [DEV-034 병합](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7515597940) · [DEV-035 평가 공급](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7454754675)

## 변경 경로와 범위

| 경로 | 변경 내용 |
| --- | --- |
| `scripts/ui/operations_view.gd` | P06의 현재 영업 상태·실적 카드 및 첫 보고 유효성·고정 행동. 독립 재무 진입을 함께 제공한다. |
| `scripts/ui/finance_view.gd`, `scripts/ui/s01_observation_contract.gd`, `scripts/ui/stage1_session.gd` | 운영의 첫 유효 보고와 독립 P07의 선택 보고를 분리한다. 보고 존재와 조회 가능은 각각 공급에서 읽고, 회사·실행·평가판·관측 시각·마감 키를 검증한 총자산을 표시한다. |
| `scripts/ui/stage1_view.gd`, `scripts/ui/stage1_report_flow.gd` | 같은 사업 창의 운영→첫 보고→P01/P02 조회→첫 보고→운영과 독립 P07의 조회·복귀를 연결한다. |
| `scripts/ui/stage1_workspace.gd`, `scripts/ui/work_panel.gd` | HUD, 회사 정보와 도움말에 처리 완료 현재값을 표시한다. 조회에서 빌린 사업 창의 원래 기하·투명도와 문맥을 복원한다. |
| `tests/game/operations_ui_fixtures.gd`, `tests/game/run_operations_gui_cases.gd`, `tests/game/run_dr05_operations_report_tests.gd` | 정상 제품 명령으로 영업을 준비한 검수, 공급 없음·정상 공급 대조, 창·보고·키보드 복귀와 게임 무효과를 검사한다. 새 스크립트의 Godot UID를 함께 보존한다. |

모델·명령·정산과 평가 정책의 변경 필요는 없다. 현재 총자산을 과거 보고에 합산하지 않는다. 별도 평가 근거가 없는 과거 보고에서 자산 상태는 미공급으로 남는다.

## 검증 범위

Godot 4.7.2 프로젝트 로드, 운영·재무·자산·P05 직접 회귀, 고정 Windows x64 Release 빌드 및 기동, 354/720폭 일반창·최대화에서 같은 보고의 마우스·키보드 복귀. 자동 입력과 실제 Release 직접 조작, 부서 독립 검수와 성능 표본을 각각 기록한다.

## Design 독립 검수 후속

candidate-01에서 Windows x64 Release의 같은 사업 창 첫 보고 2/2, 독립 P07 조회·복귀 3/3과 현재·마감 총자산 표시를 독립 확인했다. P06과 P05를 거쳐 일반 P01에 복귀할 때 하단의 '재무·보고로 돌아가기'가 남는 차이를 재현했다. 사업 창의 공고 화면을 선택할 때 조회 문맥에 따라 하단 문구를 갱신하도록 보완했다. 내장·독립 조회 뒤 동일 보고 복귀와 일반 P01 재진입을 직접 회귀에 추가했다.

354폭·45%의 스크롤된 P06에서 첫 보고를 열 때 마감 요약이 가려진 관측은 보존한다. DEV의 표준 공사 T5814 및 Design과 같은 빠른 공사 명령으로 준비한 T4371 재현에서는 본문 스크롤 0에서 마감 요약이 표시됐다. 해당 위치의 원인은 미확인이다.

## candidate-02 독립 검수와 candidate-03 첫 진입 보완

candidate-02에서 일반 P01 재진입 문구와 실제 목적지가 일치했다. 내장 조회 1/1과 독립 조회 2/2가 T5927의 같은 day-4 보고를 돌려줬다. 일반창 354폭·45%에서 독립 P07을 day 1에 둔 채 스크롤된 P06에서 그 실행의 첫 내장 보고를 열면 마감 요약이 가려지는 현상은 다시 관측됐다.

후보 간 제품 차이는 `scripts/ui/stage1_report_flow.gd` 한 경로다. 공유 본문의 이전 레이아웃이 남아 있는 입력 프레임에서 초점 자동 스크롤이 첫 보고의 스크롤 0을 덮어쓸 수 있었다. 첫 진입에만 자동 이동을 잠시 끄고 레이아웃과 입력 문맥을 확인한 뒤 마감 제목에 초점을 둔다. 조회 뒤에는 기존 보고 상세·스크롤·조회 초점이 복구되고, P06으로 돌아갈 때는 원래 발신점과 스크롤을 복구한다. 독립 P07의 선택 보고를 유지한다.

`tests/game/run_dr05_operations_report_tests.gd`는 이전 배치의 제목 위치를 시험 입력으로 고정한다. 일반창 354폭·45%에서 candidate-02는 스크롤이 0에서 366으로 복귀했으며 candidate-03은 0에 머물러 마감 제목과 요약이 보였다. Windows Release 실행 확인, 실제 Godot 렌더의 자동 입력, 자연 플레이 및 후속 Design 독립 검수는 실행별 근거로 구분한다. 제품 규칙·데이터 계약 변경 필요는 없다.
