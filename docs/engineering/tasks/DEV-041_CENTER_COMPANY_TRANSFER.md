# DEV-041 회사 정보 환승 중앙 정렬과 메뉴 노선도

- LAPTOP Project Leader B / AGT-DEV-0005 / REVIEW
- 작업 기준은 [DSG-015](../../design/tasks/DSG-015_CENTER_COMPANY_TRANSFER.md)와 [확정 치수·검수표](../../design/tasks/DSG-015_RESULT.md)다. Owner가 확정한 디자인의 적용과 로컬 검증을 디자인 담당을 통해 요청했다.
- 원격 main `02df03d4cfcabf4d20e2de3b25f637f47531e021` / #320 / `codex/DEV-041-center-company-transfer`
- [확정 HTML](../../design/assets/source/dsg_015/metromanager-new-game.html) SHA-256 `0d170cd4cbe7919a5b48a24cc13d9dce36d040ad00c905887b344fb99171e97e`

## 작업 범위

- `scripts/ui/title_rail.gd`와 `scripts/ui/title_company_form.gd`에서 회사 정보 환승 중 본선·환승선·메인 복귀 버튼을 함께 이동한다. 회사 역과 양식을 가운데에 두고 지역 선택 왕복 중 구도를 유지한다.
- 메뉴 노선도에서 배경·외곽선·메뉴 순번을 제거한다. 현재 역 강조, 미개통 점선, 저장본 선택 순번을 보존한다.
- `tests/game/run_title_tests.gd`에서 좌표와 입력 영역, 오류 하단 여백, 노선도 크기와 저장본 분기를 검사한다. Windows 200% 일반창과 최대화에서 입력과 화면을 대조한다.
- DEV-040의 게임 규칙과 입력 처리, 기존 실행본과 인수 MVP는 유지한다. 지역 선택 화면 개발, 실제 저장·복원, 설정 기능은 제외한다.

## 로컬 검증 결과

Godot 4.7.2 / Windows x64 / 200% (192 DPI). 기본 실행본은 저장 미지원이며 다섯 역과 저장본은 시험 데이터로만 확인했다.

| 구분 | 명령 또는 절차 | 결과 |
| --- | --- | --- |
| 자동 검사 | `godot --headless --path . --script res://tests/game/run_title_tests.gd --quit-after 1500` | 159개 통과. 진입과 이탈 중간 지점, 지역 왕복, 판정 영역, 오류 두 건, 4·5역과 넓은 화면을 포함 |
| 공통 UI | `godot --headless --path . --script res://tests/game/run_common_ui_tests.gd --quit-after 1500` | 320개 통과 |
| 프로젝트 로드 | `godot --headless --path . --quit-after 12`와 `godot --headless --path . res://scenes/main.tscn --quit-after 12` | 기본 타이틀과 직접 실행 모두 종료 코드 0. 직접 실행에서 W01_INIT_OK·W07_INIT_OK 확인 |
| 빌드 | 제품 입력만 분리해 `godot --headless --editor --import` 후 로드하고 `godot --headless --export-release "Windows Internal x64" <출력 경로>` 실행 | Windows x64 성공. 내보내기 입력 120개 해시 일치 |
| Godot GUI | 창 두 크기에서 시험 데이터 포함 장면과 초점·전환·복귀 확인 | 검사 64개 통과. 저장본 1 / 2, 2 / 2와 불러오기 강조 유지 |
| 실행본 | 1280×720 일반창, 2880×1659 최대화에서 실제 Windows 두벌식 키·클릭 자동 입력 및 창 캡처 | 두 모드에서 각각 42장, 정상 종료. 조합 중 양방향 클릭과 Enter, Tab·Shift+Tab, 삭제·재입력, 개통·재잠금, 초안 보존·취소·폐기 확인 |

논리 폭 1152에서 세 역의 중심은 244, 576, 908이다. 패널과 열차의 중심은 두 실행 화면 모두 576으로 측정됐다. 지역 선택 왕복에서는 본선이 고정되고 메인 복귀 시 원래 위치로 돌아온다. 네 역 노선도는 논리 폭 1152에서 약 248×59, 1437에서 약 302×60이다. 이름 오류 두 건을 띄웠을 때 스크롤 없이 버튼이 보이며 노선도까지 약 64px와 72px가 남는다. 확정 HTML 대비 패널 높이는 두 모드 모두 반올림 기준 1px 작다.

- EXE SHA-256 `d34d36f3be1a6c49c56525ae86469b92e4f417ddf0b43cf00dd80c385c4b0562`
- PCK SHA-256 `f6d448b27effeea797ac629013b5c96105c8411f0e42ecfc99a1768f8b748f4c`
- 개발 검수 자료는 로컬에 보관한다. 제품 변경은 위 두 스크립트, 검사 변경은 타이틀 테스트 한 파일이다. 그 외 변경은 이 티켓이다.
- 변경 명세와 신규 RFC는 불필요하다. 기존 RFC-DEV-040-01 공통 패널 복귀 버튼 결정은 별도 OPEN이다.
- 참여자 사용성 평가, 전체 게임 회귀와 성능 검증은 변경 범위 밖으로 NOT_RUN이다. 기존 F06 제안 화면 두 건은 재시험하지 않았다.

## 독립 디자인 검수

2026-12-19 KST 디자인 Track A가 위 EXE와 PCK를 직접 실행하고 DSG-015와 대조했다. 12개 항목 중 일치 8건, 부분 일치 2건, 불일치 0건, 독립 미확인 2건이다. 병합 전 필수 보완은 없다는 의견이다.

- 01~08 일치. 두 창에서 중앙 정렬, 본선·이웃 역과 네 역 노선도, 지역 선택 왕복, 초안 처리, 초점과 오류, 두벌식 조합 중 양방향 클릭과 Enter, 구간 잠금·개통을 확인했다.
- 09~10 부분 일치. 양식 높이 1 논리 픽셀과 글자·라디오 표시, 폐기 확인창 줄바꿈과 초점선 차이는 기능 영향이 없는 P3 선택 사항이다.
- 11~12 독립 미확인. 네 방향 이동 중간 프레임은 직접 캡처가 정차 후에 잡혔다. 다섯 역과 저장본 순번은 저장 미지원 제품에서 실행할 수 없다. 두 항목 모두 목업과 개발 측 표본을 대조한 범위에서는 일치했다.

## 제출 범위

최초 요청은 로컬 구현·검증까지였다. 후속 근거는 2026-12-19 09:49 KST 디자인 Track A 세션의 Owner 요청과 해당 검수 결과 전달이다. `wisberry2022/MetroManager`의 이 티켓에 한해 `codex/DEV-041-center-company-transfer`에서 검수본과 동일한 제품 코드, 관련 검사와 티켓을 커밋·일반 푸시하고 PR을 제출한다. 최신 main과 제출 커밋을 대조하고 `policy` 및 `department-policy` 등 필수 검사 통과 후 해당 PR만 main에 squash 병합한다. 검사와 병합 결과는 PR에 남긴다.

이 권한은 해당 PR 병합과 반영 확인 또는 Owner 철회 시 종료한다. main 직접 쓰기, 무관 변경, 브랜치 삭제, 실행본·내부 자료 게시, 릴리스·배포, 공식 인수와 DONE 처리는 제외한다.
