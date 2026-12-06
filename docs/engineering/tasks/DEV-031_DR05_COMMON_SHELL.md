# DEV-031 · DR-05 D안 공통 화면과 작업 창 적용

- Development / AGT-DEV-0004 · 2026-12-06 KST · REVIEW
- PM-027 / DR-05 · `codex/DEV-031-dr05-common-shell` · 후보 구현 기준 `e2433c59020d24906f74aa546da3fcccc66dca0b`, 제출 기준 `c9aa159d4edb98e2d79bd39f1c3f6783617df143`.
- 승인 범위는 D안 v0.13.1에 따른 지도·HUD·업무줄·공통 작업 창 적용과 candidate-06까지의 보완 14경로다. Owner는 candidate-06 로컬 결과와 Design 독립 GUI 재검수, 검수 후 작업 브랜치 제출 및 main 병합을 승인했다. [DR-05 #227](https://github.com/wisberry2022/MetroManager/issues/227) · [D안 기준본](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7447802899) · [DR-02 v1.0](https://github.com/wisberry2022/MetroManager/blob/e2433c59020d24906f74aa546da3fcccc66dca0b/docs/design/tasks/DSG-012_D_DR02_COMMON_ELEMENTS_V1_0.md)

## 변경 범위와 수용 조건

| 경로 | 적용·수용 조건 |
| --- | --- |
| `scenes/stage1.tscn`, `assets/ui/metro_manager_theme.tres`, `scripts/ui/stage1_map.gd` | 승인 W01의 역·연결·소속을 사용한다. 개략 구획·점선·역명·범례와 회사·시간·업무줄에 D안 표현을 적용하며 지도 읽기·명시 추가의 입력을 유지한다. |
| `scripts/ui/stage1_workspace.gd`, `scripts/ui/stage1_view.gd`, `scripts/ui/stage1_reading_scroll.gd` | 업무줄 힌트가 회사명을 가리지 않는다. 회사·자산 도움말과 시간 조작에 기존 공급과 명령을 연결하고 가림 입력·발신점 초점·스크롤을 확인한다. |
| `scenes/ui/work_panel.tscn`, `scripts/ui/work_panel.gd`, `scripts/ui/word_wrap_label.gd` 및 `.uid` | 공통 작업 창의 제목·본문·하단, 354/720, 0~45% 배경 투명도와 배치 메뉴, 이동과 양쪽 그립, 메뉴 우선 Escape를 적용한다. 긴 한글 어절·전체 금액과 메뉴 선택 표시를 읽을 수 있다. |
| `tests/game/run_common_ui_tests.gd` 및 `.uid`, `tests/game/run_operations_gui_cases.gd`, `tests/game/run_w07_tests.gd` | 표시·읽기·조작의 직접 회귀와 기존 게임 효과·복귀 기준을 검사한다. |

총자산 수치는 `NOT_PROVIDED`이며 평가와 공급은 별도 작업이다. 사업 유형 설명 카드·개별 화면 재배치·P06 내장 첫 보고 및 D안과의 전체 시각 대조는 후속 범위다. Session·경제·게임 권위 데이터와 명령 규격에 명세 변경이 필요한 사항은 확인되지 않았다.

## 검증

| 구분 | 범위 및 결과 |
| --- | --- |
| DEV 자동·렌더 | 공통 자동 `run_common_ui_tests.gd` 237개, 기존 영향 회귀 6종 2,101개 실패 0. 같은 공통 검사의 Windows 렌더는 일반창·최대화 각각 240개 실패 0. |
| DEV 프로젝트 로드·빌드·실행 | Godot `4.7.2.stable.official.ed1daf0bf` `--headless --editor --import` 및 `--export-release "Windows Internal x64"` 종료 0. 지정 PC Windows 200% 일반창 및 최대화에서 실행·주요 조작·정상 종료를 확인했다. |
| Design 독립 GUI | 동일 Release의 지정 Windows PC 일반창·최대화에서 354폭의 실제 S12 전체 역명·ID·D08과 조건 사유, 열린 배치 메뉴의 0/45% 가독성과 20% 동기화, hover·Escape 복귀 시 회사명 가림 해소를 해당 범위에서 PASS로 판정했다. 장문·양음 12자리 금액은 `TEST_ONLY`의 시각 대조이며 해당 장문 상태의 Design 직접 조작은 `NOT_RUN`이다. |
| 잔여 | 전체 D안 시각 일치는 미충족이다. 현 후보의 성능·Design 자연 영업 P07 조회 왕복·물리 마우스 수동 교차는 `NOT_RUN`이다. #227 종료는 별도 판단이다. |

검수 EXE SHA-256 `d34d36f3be1a6c49c56525ae86469b92e4f417ddf0b43cf00dd80c385c4b0562`, PCK SHA-256 `5639e3a55d902cd0fc1a7e9f3b5223683cb0a9dd490a97d0090dc60670d82ec8`. 제품 95경로의 검수 매니페스트 SHA-256은 `a8d4229efddc3b9ec8d9e5b37c35f18a3c1656ed7a66ec053c808765cd08c008`이다. 빌드·Design 캡처 및 실행 로그 원본은 로컬 증거다.
