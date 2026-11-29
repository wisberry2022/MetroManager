# DEV-028 · W09 F03 S01 승인 역명 적용

- 담당 Development / AGT-DEV-0004 · 2026-11-29 KST · REVIEW
- 작업 브랜치 `codex/DEV-028-w09-mvp-candidate` · PR base `main`
- 구현 검증 기준 `ada203c7174fc76c9f4c63903e9c6eec40eedaad` · 제출 기준 `29d0a2e9cdef6e12f5d80081f18c5dbb09d009e9`. 두 기준의 차이는 POST-MVP 기획 문서 3개입니다.

## 근거와 승인

W09-R02·R05·R08에 따라 PLN-024 승인 역명 12행을 S01 지도·후보/계획 목록·읽기 영역에 적용합니다. Design AGT-DSG-0005가 승인 이름판과 S01의 기본 적용 계약을 조건부 수용했습니다. 구현 전 팝업 문맥 검증과 이름판 상태 전이를 검토 패킷에 기록했습니다. [PM-024 W09 실행 계획](../../hq/PM-024_W09_EXECUTION_PLAN.md) · [PLN-024 승인 원본](../../planning/PLN-024_MVP_STATION_NAMES_APPROVED.md) · [#92 공급 인계](https://github.com/wisberry2022/MetroManager/issues/92#issuecomment-7250256914) · [Planning 정적 대조](https://github.com/wisberry2022/MetroManager/issues/92#issuecomment-7251510601)

2026-11-29 본 개발 대화에서 Owner가 L2 수용 뒤 S01 기본 9개 경로의 로컬 구현·검증을 승인했습니다. 이어서 지정 브랜치 Commit·Push·PR·필수 CI 확인과 지정 PC용 Windows x64 내부 빌드·실행 확인을 승인했습니다. 저장소 제출 훅에 필요한 이 작업 티켓 1개를 추가해 총 10개 파일로 제출하는 범위도 같은 대화에서 별도 승인했습니다. Design 독립 GUI·성능 측정·main 병합은 별도 승인 범위입니다.

## 변경 경로와 수용 기준

| 경로 | 적용 및 확인 |
| --- | --- |
| `assets/data/station_display_names_ko_v1.json` | 승인 12행, `2026.11.29-approved.1`, `ko-KR`, SHA256 `1b5a6835930bb70d7822ad16d59dcd7e67dae71df6d228271f8bde6445d6f8b0` |
| `scripts/data/station_display_name_loader.gd`, `scripts/data/station_display_name_loader.gd.uid` | W01 ID 전체 대조, 중복·오류 전체 거부, 정상·미공급·검증 실패 상태 |
| `scripts/ui/stage1_session.gd`, `scripts/ui/s01_observation_contract.gd` | 이름판 소속/관측판 일치, 오래된 root 폐기, 동일판 상충 거부 |
| `scripts/ui/stage1_map.gd`, `scripts/ui/stage1_view.gd` | 안정 ID 기반 잠금 중 읽기와 최초·복귀 상세, 후보 공급 순서/노선 순서, 읽기 무효과, 오류 후 같은 ID 복구, 새 Session 초기화 |
| `tests/game/run_w07_tests.gd`, `tests/game/run_s01_exception_tests.gd` | N01~08 영향, TEST_ONLY 동명·긴 이름, 공통 지도 영향 |
| `docs/engineering/tasks/DEV-028_W09_F03_STATION_NAMES.md` | 필수 작업 티켓, 승인·범위·검증 근거 |

제안 화면은 기존 ID/동을 표시합니다. 이름 오류 때 이전 이름을 지우고 유효 ID/동 및 독립 영역을 유지합니다. 읽기 자체의 편집 명령·계획·시계·원장·RNG 추가 효과는 0입니다. 직접 확인 범위는 AC-01·04, VP-01의 S01 및 F-ADM-001·F-CITY-001·F-PROP-001입니다. 게임 명세 변경 필요 NONE입니다.

## 제출 전 검증

| 구분 | 명령과 결과 |
| --- | --- |
| 자동 | Godot 4.7.2 stable `--headless --script`로 `tests/game/run_w07_tests.gd` 363개, `tests/game/run_s01_exception_tests.gd` 367개, `tests/game/run_proposal_view_tests.gd` 888개 통과 |
| 프로젝트 로드 | 격리 작업 사본과 Windows 후보에서 Godot `--headless --editor --quit` exit 0 |
| 저장소 정적 | `.venv/Scripts/python.exe tools/policy.py check`와 `git diff --check` 통과 |
| Windows x64 내부 확인 | 격리 후보의 `Windows Internal x64` 릴리스 export exit 0, EXE PE x86_64 및 외부 PCK 생성. 지정 PC 실제 실행 증거와 해시는 로컬 결과서에서 확인 |
| 별도 검수 | Design 독립 GUI·성능 측정·전체 자연 VP 재실행 NOT_RUN. 병합 및 W09·MVP 최종 인수 대기 |
