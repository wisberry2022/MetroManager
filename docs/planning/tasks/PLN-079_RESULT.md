# PLN-079 회사 정보 입력 기획 제출 결과

2026-12-13 KST · Desktop 기획 AGT-PLN-0028

[회사 정보 정본](../title-screen/COMPANY_INFORMATION.md)에 POST-MVP 진입 절차, 입력과 이동 조건, 취소·복귀 시 값 보존을 정리했다. [기존 타이틀 기획](../title-screen/README.md)의 게임 시작 항목에서 새 기획과 목업으로 이동할 수 있다. [디자인 목업 정본](../../design/assets/source/dsg_014/metromanager-new-game.html)

## 변경 파일

| 경로 | 내용 |
|---|---|
| `docs/planning/README.md` | 타이틀과 회사 정보를 함께 찾을 수 있는 주제 색인 |
| `docs/planning/title-screen/COMPANY_INFORMATION.md` | 회사 정보 입력 확정 동작 |
| `docs/planning/title-screen/README.md` | POST-MVP 게임 시작에서 세부 기획으로 연결 |
| `docs/planning/tasks/PLN-079_NEW_GAME_COMPANY_INFORMATION.md` | Owner 결정, 게시 범위와 수용 기준 |
| `docs/planning/tasks/PLN-079_RESULT.md` | 제출 결과 및 검증 근거 |
| `docs/planning/tasks/PLN-079_PROVENANCE.json` | 작성자, 기준 커밋과 파일별 Git blob |

## 검증

| 항목 | 확인 결과 |
|---|---|
| HTML 원본 식별 | 원격 DSG-014 HTML과 인계본의 Git blob은 `72f90aa8eb0e8f7ee15013a85342c1d7c1c78dab`이다. 인계본은 68,006바이트이며 SHA-256은 `decdc174343ae814ec346a3f85bdaec4e85d1f04f16d2091dd797fc6f0744573`이다. |
| 입력 및 이동 | 기획 검수에서 Python HTML 파서로 두 필수 이름의 빈 초기값, 운영 주체의 초기 미선택과 다음 버튼의 비활성 상태를 대조했다. 목업 코드에서 공백 처리, 실시간 실선 전환, 명시적 출발, 확인과 복귀를 확인했다. |
| 브라우저 조작 | 디자인 담당이 Chrome에서 마우스·키보드 진입, 정차 즉시 입력, 점선·실선 전환, 취소 및 복귀 후의 값 보존을 확인했다. [디자인 검수 기록](../../design/tasks/DSG-014_RESULT.md) |
| 저장소 | 공유 체크아웃의 `python tools/policy.py doctor`와 `python tools/policy.py check` 통과. 제출 트리에서 문서 상대 링크와 기획 변경 파일의 blob을 대조했다. 필수 원격 검사 결과는 제출 PR에 기록된다. |
| 게임 자동 테스트 / Godot 프로젝트 로드 / 실제 게임 플레이 / 게임 빌드 | 각각 NOT_RUN |

지역 선택 화면은 관련 기획이 모두 결정된 뒤 착수한다. 환경 설정 하위 옵션도 후속 기획으로 남아 있다. 이번 게시로 추가 변경이 필요한 확정 명세는 없다. [작업 티켓](PLN-079_NEW_GAME_COMPANY_INFORMATION.md) · [출처 기록](PLN-079_PROVENANCE.json)

Agent-ID: AGT-PLN-0028
Task-ID: PLN-079
