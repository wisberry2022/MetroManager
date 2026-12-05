# DEV-029 · DR-04 S01·P07 공통 UI

- 담당 Development / AGT-DEV-0004 · 2026-12-05 KST · 통합 검토
- PM-027 / DR-04 #226 · `codex/DEV-029-dr04-common-ui` → `main`
- 구현·검증 SHA `2ae25665a2f8c2a59edf42ddf49a25fd081b7acf`. 제출 base `203751163557c7f5d523f658ace2dfff867e3f17`. 그 사이 원격 변경은 기획 문서 25개이며, 고정 Windows 빌드의 제품 소스 91개는 제출 작업 사본과 모두 일치한다.

## 근거와 승인

채택 D안 v0.13.0, DR-02 v1.0, `metromanager-ui@0.1.0-draft.4`의 공통 요소를 적용한다. Owner가 기존 12개 제품·검사 경로의 구현과 검증을 승인했고, r5의 네 보완과 r6의 투명 창 보완을 거쳐 r6 Design 독립 검수 결과와 동일 후보의 실측을 승인했다. DEV 작업 티켓을 더하는 제출 범위는 착수안에 포함됐으며, 이번 Git 제출과 main squash 병합은 Owner가 2026-12-05 이 작업에 명시 승인했다. [DR-04 상위 이슈](https://github.com/wisberry2022/MetroManager/issues/226) · [DR-03 수용 및 인계](https://github.com/wisberry2022/MetroManager/issues/225#issuecomment-7428470684) · [DR-02 v1.0](https://github.com/wisberry2022/MetroManager/blob/9b5e275dee190134044196a1726ae4fd2970e28a/docs/design/tasks/DSG-012_D_DR02_COMMON_ELEMENTS_V1_0.md)

## 변경 경로와 수용 기준

| 경로 | 적용 및 확인 |
| --- | --- |
| `assets/ui/metro_manager_theme.tres` | S01·P07 공통 Theme. 선택·hover 대비, 사각 창·버튼과 초점 외곽선 3 논리 px, 어두운 주 행동의 안쪽 분리선 |
| `scenes/ui/work_panel.tscn`, `scripts/ui/work_panel.gd`, `scripts/ui/work_panel.gd.uid` | 독립 여닫기·크기·배치·스택, 0~45% 배경 투명도, 가림 입력 차단. 창 설정 버튼에 불투명 배경 적용 |
| `scenes/stage1.tscn`, `scripts/ui/stage1_view.gd` | 공통 창과 기존 Host 연결. 안정 역 ID 읽기, 명시적 추가, 되돌리기 및 현재·이전 예측 경계. 실제 스크롤 조상 가드와 공고 조회 후 같은 보고 복귀 |
| `scripts/ui/stage1_map.gd`, `scripts/ui/stage1_reading_scroll.gd` | 지속 지도·클릭과 초점·스크롤. 창 배치에 따른 지도 위치 및 가려진 조작의 차단 |
| `scripts/ui/finance_view.gd` | 현재와 마감 자료, 정상 0·없음·실패 구별, 정수 금액의 천 단위 구분과 부호, 마감 상세·포커스·조회 상태 |
| `tests/game/run_operations_gui_cases.gd`, `tests/game/run_s01_exception_tests.gd`, `tests/game/run_w07_tests.gd` | 승인된 프로그램 진입점에서 UI 상태·명령 무효과·재무 보고 복귀·가림·시간 경계의 직접 회귀 |
| `docs/engineering/tasks/DEV-029_DR04_COMMON_UI.md` | 필수 DEV 작업 티켓 및 제출·수용 근거 |

관측 의미의 권위는 기존 Session·원장·명령 경로에 있다. S01 읽기는 역 추가 없이 상세만 갱신하며 예측·편집은 기존 유효성 및 잠금 가드를 따른다. P07은 고정 마감일과 보고 키로 상세 및 조회 복귀를 연결한다. 총자산 숫자 공급은 별도 작업으로 현재 HUD·P07의 `NOT_PROVIDED`를 유지한다. 게임 규칙·원장·평가 정책, 다른 MVP 화면의 전면 적용, 새 폰트 및 프로젝트 설정 변경은 범위 밖이다.

## 검증 및 잔여

| 구분 | 근거 |
| --- | --- |
| DEV 자동 회귀 | r5 자동 6종 2,626개 PASS. 최종 r6 직접 영향에서 `run_w07_tests.gd` 372개와 `run_operations_gui_cases.gd -- --auto` 382개 PASS |
| DEV 렌더·로드·빌드 | 지정 PC의 r6 최대화 자동 390개 PASS. Godot 4.7.2 `--headless --editor --import`와 기존 Windows x64 Release export PASS. 패키지 S01 초기화와 종료 0 확인 |
| Design 독립 r5 | 선택+hover 대비, 사각 모서리와 초점, 354폭의 실제 P07 금액, P02→S01 포커스와 스크롤 통과. 일반창·최대화에서 실제 공고 조회 수용과 같은 마감 보고 복귀 관측 |
| Design 독립 r6 | 지정 PC 200%·최대화·354폭의 0%/45% 겹침과 문구, Shift+Tab·Enter·Escape, 뒤 창 입력 차단이 DS-04·07 직접 영향 범위에서 PASS. 일반창 겹침과 여러 다른 창 조합은 이번 독립 검수 `NOT_RUN`. 12자리 양·음수는 DEV 표시 예제 `TEST_ONLY` |
| r6 표시 성능 | 같은 Release의 S01 6역·8역과 실제 영업 P06→P07에 30초 안정화 및 60초 수집 각 3회. 전체 9/9 PASS. 실제 영업 59.83~59.87 표시 FPS, p95 16.86~16.88 ms. 기준 30 FPS 이상·p95 33.4 ms 이하. AC 연결, Windows 200%, Intel Iris Xe·D3D12, 60 Hz. r4는 배터리 조건이었다 |

검수 PCK SHA256 `3ed9e625e7acb108c835d5d29e07b8d9e2f91943f9cd9dee968dd3774e4db087`. 검수 EXE SHA256 `d34d36f3be1a6c49c56525ae86469b92e4f417ddf0b43cf00dd80c385c4b0562`. 독립 캡처, 실제 영업 이벤트, PresentMon CSV 원본과 집계는 Owner 검토용 로컬 자료다.

단계 종료와 나머지 MVP 화면 적용은 상위 이슈의 부서 판정과 HQ 인계를 따른다. 이번 제출은 #226을 참조한다.
