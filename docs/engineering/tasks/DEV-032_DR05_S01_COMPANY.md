# DEV-032 · DR-05 S01 노선 계획과 회사 정보

- Development / AGT-DEV-0004 · 2026-12-06 KST · REVIEW.
- PM-027 / DR-05 후속 순서 2 · `codex/DEV-032-s01-company` · 후보 구현 기준 `038823a6fee2ef0e8d8cb7be25782c655f3275fe` · 제출 예정 기준 `044c3a4006418cb44350879738184ec3b420b4b0`. 그 사이 제품과 검사 파일의 변경은 없으며 기획·인프라 문서만 반영됐다.
- Owner는 candidate-03 로컬 결과와 독립 GUI 재검수를 승인했다. 승인된 제품·검사 9개 파일과 이 작업 티켓을 제출하고 필수 CI 통과 후 main에 병합하도록 승인했다. [DR-05 #227](https://github.com/wisberry2022/MetroManager/issues/227) · [D안 v0.13.1 기준](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7447802899) · [후속 착수와 범위](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7447433846) · [candidate-02 기반 DEV 기록](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7452417990)

## 변경 범위와 수용 조건

| 경로 | 범위 |
| --- | --- |
| `scripts/ui/route_plan_view.gd`, `scripts/ui/route_plan_view.gd.uid`, `scripts/ui/stage1_view.gd`, `scripts/ui/stage1_map.gd` | 계획 요약·판단 근거·순서·후보 펼침·예측과 고정 하단. 354폭에서 검수한 6역은 순번, 전체 이름, 안정 ID를 포함해 2줄이다. S08·S12의 소속과 관측, 읽기와 명시 편집, 편집 잠금과 유효성/공급 기반 예측 가드를 유지한다. ‘다음 업무 보기’는 사업 유형 열람이다. |
| `scripts/ui/stage1_workspace.gd`, `assets/ui/metro_manager_theme.tres` | 회사 정보와 총자산 도움말의 독립 열기·닫기, 관측 시각·실제 C/R/F/K/A/B와 유효 0·결측, 단일 자금 카드와 왼쪽 고정 행동. 회사 정보→P07→회사 정보의 원래 창 위치·크기와 버튼 초점이 복원된다. |
| `tests/game/run_common_ui_tests.gd`, `tests/game/run_s01_exception_tests.gd`, `tests/game/run_operations_gui_cases.gd` | 계획 순서와 전체 이름, 유효/잠금/결측의 읽기·명령, 354/720폭, 0/45% 가림, 회사·도움말 및 P07 복귀를 검사한다. |

총자산 실제 수치는 `NOT_PROVIDED`다. 실제 공급, 전체 목업 시각 일치, 다른 업무 화면과 P06 내장 보고는 후속 범위다. 게임 규칙이나 권위 데이터 명세 변경은 필요하지 않다.

## 검증

| 구분 | 근거 |
| --- | --- |
| DEV 자동 | W07 372개, S01 예외 402개, 운영 GUI 자동 467개 실패 0. 공통 UI headless 317개 및 Windows 일반창·최대화 각각 333개 실패 0. |
| DEV 로드·빌드·실행 | Godot 4.7.2 프로젝트 로드, Windows x64 Release 빌드·실행·정상 종료 PASS. Windows 200%에서 354/720폭·0/45%의 동일 상태 비교 캡처 24세트. Release 일반창에서 회사 정보→P07→회사 정보 및 HUD 도움말 복귀 확인. |
| Design 독립 GUI | candidate-03 T397·정지·1×. 354폭 두 줄·720폭 한 줄, 전체 역명·안정 ID와 자금 행·하단 행동, 45% 가림 입력과 HUD 도움말 복귀를 관측했다. 회사 정보→P07→회사 정보는 일반창 354·45%와 최대화 720·0%에서 2/2 PASS였다. |
| 잔여 | 목업 4+2와 제품 3+3의 순서 표현, 카드 여백·글꼴 차이와 도움말의 동일 배치 비교는 후속이다. 자연 영업 P07 공고 조회, 전체 독립 화면 조합·대비 실측, 성능·사용성은 NOT_RUN이다. |

검수 EXE SHA-256 `d34d36f3be1a6c49c56525ae86469b92e4f417ddf0b43cf00dd80c385c4b0562`, PCK SHA-256 `19e05021e52bc57e7e20b96f1ca4a66030b11ee7d91987bf9fd68a9e66825ff4`. 제품 97경로 매니페스트 SHA-256은 `1f5cf2f7b4cdb69694a599768392a885e4071ab8b3edeec063cd494fd15488e8`이다. Design과 DEV의 원시 검수 자료는 로컬 근거다.
