# DEV-037 · DR-05 우선 1 P06·P07 첫 화면 보완

Development / AGT-DEV-0004 · 2026-12-12 KST · REVIEW

- 착수 main `f15601c7d884aa516896173bdb7164a7bf45369c`. 제품 기준 PR #297 병합 `8123499c013470f87066bcfe0b97afec05493f1b`.
- 승인 근거는 Owner의 HQ 순서 6-1 우선순위 1 작업 지시다. 적용 기준은 채택 D안 v0.13.1 / DR-02 v1.0과 [Design 대조](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7620494925)다. [Owner Q1~Q4](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7447433846)
- 선행조건은 DEV-036의 고정 마감·현재 평가 공급, 같은 사업 창 전이 및 조회 복귀다. 후속은 Design 재검수와 별도 승인 범위의 Git 제출이다.

## 변경 경로와 수용 기준

| 경로 | 변경 및 기대 결과 |
| --- | --- |
| `scripts/ui/operations_view.gd` | P06 상태·시각 뒤에 완료 통행, 도착 운임, 운영비 발생을 표시한다. 관측 근거·계약·기술 사유는 접힌 상세에 둔다. 미마감 당일의 권위 자료와 유효 0·미공급을 구분한다. |
| `scripts/ui/finance_view.gd` | 내장·독립 P07의 마감일·서비스·완료와 도착 운임·비용 발생/지급·마감 총현금 요약을 공통 표시한다. 마감과 현재 상세·총자산 원값은 별개 접힘과 시각으로 표시한다. 조회 복귀에 두 상세의 펼침 상태를 사용한다. 하단은 354폭에서 조회 가드 문구와 버튼을 함께 읽을 수 있다. |
| `assets/ui/metro_manager_theme.tres` | 요약 카드의 배경과 여백을 한 스타일로 제공한다. |
| `tests/game/run_dr05_operations_report_tests.gd`, `tests/game/run_operations_gui_cases.gd`, `tests/game/run_s01_exception_tests.gd` | 첫 진입, 지표 순서와 값, 두 상세의 접힘 복원, 354폭 조회 사유 및 버튼, 부호 금액, 기존 조회·복귀와 무효과를 직접 검사한다. 기존 GUI 검사 러너의 Finance preload를 복구한다. |

게임 규칙·권위 공급, 보고 식별자, 기존 진입과 조회의 허용 조건에 명세 변경은 필요 없다. 우선순위 2·3과 6-2 성능은 후속 범위다.

## 산출물과 검수

로컬 Windows x64 Release candidate-01, 제품 매니페스트, Design과 같은 B01-R1/P-A T5848 권위 명령 재생 및 비교 캡처, 직접 영향 회귀 결과를 함께 제출한다. 실제 Release 기동, Godot 로드, TEST_ONLY UI 조작, 기존 기준본의 자연 플레이를 구분한다. 후보 제품의 자연 플레이·독립 검수·성능은 NOT_RUN이다.