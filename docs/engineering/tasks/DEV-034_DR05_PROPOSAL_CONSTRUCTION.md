# DEV-034 · DR-05 회사 제안과 P05 공사 화면

Development / AGT-DEV-0004 · 2026-12-07 KST · REVIEW

기준 main `bd1046e0fbd139e30897d983e8ecef8ee5cca10c` · 작업 브랜치 `codex/DEV-034-proposal-construction-ui`

기준 D안 v0.13.1, DR-02 v1.0, `metromanager-ui@0.1.0-draft.4`
[DR-05 추적](https://github.com/wisberry2022/MetroManager/issues/227) · [D안 전이표](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7447802899) · [클릭 관측](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7453951933) · [DEV-035 공급](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7454754675)

## 변경 범위

| 경로 | 변경 내용 |
| --- | --- |
| `scripts/ui/proposal_view.gd`, `scripts/ui/stage1_view.gd` | 같은 사업 창의 교통수요 분석·제안서 확인·심사/계약과 하단 행동. 역·슬롯 읽기, 현행 편집·예측·요청, P05/P06 왕복의 Session 규칙을 사용한다. |
| `scripts/ui/tender_view.gd`, `scripts/ui/construction_view.gd` | 공고 인계·개통의 버튼 허용 상태를 관측마다 한 번 결정한다. P05 업체 카드, 공정·절차, 권위 원값·사유 및 고정 하단 주요 행동을 표시한다. |
| `tests/game/run_construction_ui_tests.gd`, `tests/game/run_dr05_p05_click_tests.gd`, `tests/game/run_proposal_view_tests.gd` | 공고 행 API와 현재 스크롤·하단 영역을 검증한다. 정상 관측이 누름과 놓기 사이에 들어가는 1×·4× 입력과 차단·키보드·같은 사업 복귀를 검사한다. |

새 게임 규칙이나 명세 변경은 필요하지 않다. DEV-035의 자산 원가·수리·개통 자격 및 현재·마감 공급 경로를 사용한다. 회사 정보/HUD/P07에 총자산 실값을 표시하는 연결과 P06/P07 본문 통합은 후속 작업이다. DEV-034의 Git 제출과 병합은 별도 승인 범위다.
