# DEV-033 · DR-05 사업 유형과 P01/P02 공공입찰

- Development / AGT-DEV-0004 · 2026-12-06 KST · REVIEW.
- PM-027 / DR-05 후속 순서 3 · `codex/DEV-033-public-tender-ui` · 검수 후보 기준 `899ba3f16c15ee904fe540b1d43c979f2b7562ce` · 제출 기준 `adbd518931c739e9f72552e2b729157e679179b6`. 두 기준 간 변경은 기획·인프라 문서다.
- Owner가 candidate-02 독립 GUI 재검수를 승인하고 작업 브랜치 Commit·Push·PR 및 필수 CI 통과 후 main 병합을 요청했다. [DR-05 #227](https://github.com/wisberry2022/MetroManager/issues/227) · [D안 v0.13.1 기준](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7447802899) · [DEV 선행 근거](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7453280316) · [candidate-02 Design 검수](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7453951933)

## 변경 및 검증 범위

| 경로 | 변경과 보존 조건 |
| --- | --- |
| `scripts/ui/stage1_workspace.gd`, `scripts/ui/stage1_view.gd` | National Market·교통수요 분석 카드와 좁은 폭 적층·넓은 폭 2열. 같은 사업 창의 위치·크기·투명도와 일반 Escape·발신점 복귀를 유지한다. |
| `scripts/ui/tender_catalog.gd`, `scripts/ui/tender_catalog.gd.uid`, `scripts/ui/tender_view.gd` | P01 네 열 및 354폭 적층, 행 클릭·Tab→Enter를 통한 P02 직접 진입, 원래 행·스크롤·초점 복원. P02 상태·고정 조건 표와 하단 행동, 기존 응찰 가드와 같은 사업 P05 인계, 조회 문맥에서 동일 P07 보고 복귀를 유지한다. |
| `tests/game/run_dr05_tender_catalog_tests.gd`와 UID, `tests/game/run_tender_ui_tests.gd`, `tests/game/run_operations_gui_cases.gd`, `tests/game/run_proposal_view_tests.gd` | 실제 공고 ID의 읽기와 목록 복귀, 공개 심사와 권위 데이터, 기존 P05·P06·P07 전이를 검사한다. 시험 준비 상태는 제품 빌드와 구분한다. |

## 후보 근거

- DEV candidate-02 입찰 자동 461개, 운영 GUI 자동 468개, 일반창·최대화 공고 검사 각 167개에서 실패 0. B01-R1/P-A와 B02-R1/P-B의 상세·목록 복귀 16/16. Godot 4.7.2 로드, Windows x64 Release 빌드, 일반창의 실제 공고 조작과 정상 종료를 확인했다.
- Design candidate-02의 Windows 200% 일반창·최대화 354·720폭 검수에서 사업 유형·P01/P02가 통과했다. 실제 P-A 개통 T5485→마감 T5760, 정지 T5789에서 동일 보고 `run--9223371979493472820/day-4` 복귀 **2/2 PASS**. 두 원시 조회 `accepted:true`, 보고 원값·펼침·스크롤·초점 및 기존 P06 또는 임시 창 복귀를 확인했다.
- 고정 EXE SHA-256 `d34d36f3be1a6c49c56525ae86469b92e4f417ddf0b43cf00dd80c385c4b0562`, PCK `83e492563d20383ee5b32cd2eae8ca50411061c636c73cde4a936b8ad5280893`, 제품 99경로 매니페스트 `483d0c3acd60a09e99853cd043aee3ee3e4665151c91530a624c6119130e458c`이다.

P05 인계·개통 클릭 누락 수정, 총자산 평가 공급(`NOT_PROVIDED`), 카드 여백·글꼴, 공고 상태 표현 및 조건값 정렬·구분선 등 전체 목업 일치는 후속이다. 이번 후보 Design의 클릭 누락 통제 독립 재현, 픽셀·대비 실측, 성능·사용성 측정은 `NOT_RUN`이다. 권위 데이터나 게임 규칙 변경이 필요하지 않다.
