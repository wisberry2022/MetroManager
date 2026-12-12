# DEV-038 · DR-05 6-1 우선순위 2 화면 보완

Development / AGT-DEV-0004 · 2026-12-12 KST · REVIEW

착수 기준 main은 PR #301 병합 `6a7e8f3ed2498a12875aae86180c8e09d4bda459`다. Owner의 우선순위 2 로컬 구현·검증 요청과 채택 D안 v0.13.1 / DR-02 v1.0을 적용한다. [Design 화면별 대조](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7620494925) · [Owner Q1~Q4](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7447433846)

| 경로 | 변경과 검수 기준 |
| --- | --- |
| `scenes/ui/work_panel.tscn`, `scripts/ui/work_panel.gd`, `assets/ui/metro_manager_theme.tres` | 공통 제목·본문·고정 하단 간격, 스크롤바·그립을 맞춘다. 354·720폭과 0·45%에서 초점·겹침·드래그·Escape·고정 행동을 확인한다. |
| `scripts/ui/route_plan_view.gd`, `scripts/ui/stage1_view.gd` | S01 순번·전체 이름·ID를 한 항목으로 유지한다. 읽기와 명시 편집, 기존 예측·복귀 가드를 검증한다. |
| `scripts/ui/stage1_workspace.gd` | 회사 평가값과 원장 자금을 분리한다. 도움말의 우측 기본 배치와 별도 기하, 회사→P07 왕복, 시점·결측·유효 0을 검증한다. |
| `scripts/ui/tender_catalog.gd`, `scripts/ui/tender_view.gd` | 상태·행 진입, 고정 조건 값·구분선, 관측과 공고 노선의 상세를 정리한다. 일반·보고 조회 문맥과 P05 인계를 유지한다. |
| `scripts/ui/proposal_view.gd`, `scripts/ui/construction_view.gd` | 단계·슬롯·예측과 심사 요약, 업체 조건 및 기성·지급·미지급을 정리한다. 기존 값과 명령 및 이동을 검증한다. |

제품 규칙, 원장, 자료 원본, 보고 키, 총자산 평가 공급과 상위 단계 수용 범위에 명세 변경이 필요 없다. 지도·HUD 세부와 성능, 원격 제출은 후속 범위다. 고정 후보와 비교 캡처·검증 로그는 로컬 검토 자료에 연결한다.


## 로컬 검증 산출물

- 기존 공사 화면 검사를 `tests/game/run_construction_ui_tests.gd`의 발생 기성·실제 지급·공사 미지급 카드와 결측 경계에 연결했다.
- Godot 4.7.2 Windows x64 Release와 고정 103개 제품 매니페스트, Windows 200%의 동일 상태 비교·합성 대표 표본, 공고·공사 및 보고 회귀 결과를 로컬 검토용으로 보관한다.
- 고정 후보 PCK SHA-256 `c9aebd98a14443ab821c1439ef0608c0ac32796af4dd08cee1211739f17366a0`. 성능·Design 독립 GUI·Git 제출은 각 승인 범위를 적용한다.

## candidate-02 · 독립 GUI 후속

- `scripts/ui/finance_view.gd`에서 P07 보고일 문구와 동작 행을 좁은 폭에서 분리했다. 넓은 폭은 한 행을 사용한다. 최소 32×32, 보고일·첫 보고와 고정 하단 및 동일 보고 복귀를 `tests/game/run_dr05_operations_report_tests.gd`에서 확인했다.
- P02 B01-R1 포인터 관측은 기준·후보의 진행 및 정지 조건에서 한 클릭당 요청 한 건으로 대조됐다. Design 관측의 원인은 미확인이다. S01/P05의 같은 상태 밀도 대조를 로컬 검토서에 남겼다.
- candidate-02 Windows x64 PCK SHA-256 `e52cc8b92bcdaa27bf28f1f7bf7e74231f48e2d4b04dbc16d39f2ed5ae60c3e0`. Windows 보고 회귀 974건, 실패 0.
