# DEV-039 · DR-05 6-1 우선순위 3 지도·HUD·사업 유형

Development / AGT-DEV-0004 · 2026-12-12 KST · REVIEW

기준 main은 PR #302 병합 `170f1e1442c7a2bf60cfc1f92d667bf3b6de9f63`이다. 채택 D안 v0.13.1 / DR-02 v1.0으로 같은 입력을 대조한다. [Design 우선순위 3](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7620494925) · [전이표](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7447802899) · [Owner Q1~Q4](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7447433846)

| 경로 | 변경과 수용 기준 |
| --- | --- |
| `scripts/ui/stage1_map.gd` | 이름 태그의 여백·획과 선택/키보드 초점 강조, 계획·운영·후보 선 및 범례를 맞춘다. W01 좌표·역 ID·소속·간선과 기존 지도 가림 입력을 사용한다. |
| `scripts/ui/stage1_workspace.gd`, `assets/ui/metro_manager_theme.tres` | 업무 아이콘과 열림 표시, HUD 힌트 및 시간·회사 이름·자산, 사업 유형 카드의 폭별 배치를 조정한다. |
| `scripts/ui/stage1_view.gd` | 회사 제안 경로와 공고 조회 경계를 유지하면서 교통수요 분석에서 돌아올 때 원래 사업 유형 카드에 초점을 복원한다. |
| `tests/game/run_common_ui_tests.gd`, `tests/game/run_dr05_tender_catalog_tests.gd` | HUD 실제 총자산 공급·관측 시각, 354/720 카드 적층·열과 제안·입찰의 진입/복귀를 검사한다. |

지정 Windows 200%, 354·720폭, 0·45% 대표 조건의 대응 캡처와 검증 로그를 로컬에 남긴다. S01 같은 여섯 역의 전체 역명·ID·순서와 P05 업체 선택에서 비용·공기·설명 스크롤 및 고정 행동을 재검증한다. 관련 게임 규칙과 공급 명세는 변경하지 않는다. 통합 성능 6-2, 독립 Design 검수, Git 제출·병합은 별도 범위다.
