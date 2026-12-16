# 디자인 산출물

디자인의 신규 화면·아트 사양·공유 보고서는 이 디렉터리에 둡니다. 게임에 사용하는 소스 에셋 반영은 개발 티켓으로 인계합니다.

- 티켓/결과: `docs/design/tasks/DSG-NNN_TITLE.md`, `DSG-NNN_RESULT.md`
- 브랜치: `codex/DSG-NNN-description`
- 커밋 예: `[디자인][docs] DSG-001 화면 사양 초안을 공유합니다` + 빈 줄 + 본문
- 필수: main의 AGENTS.md와 [부서별 작업 규칙](../engineering/DEPARTMENT_WORKFLOW.md)을 명시적으로 읽고, 플러그인 쓰기 시 branch를 반드시 지정합니다.
- 다른 부서·개발 소스·CI 수정은 기본 금지입니다. main에 직접 쓰지 않습니다.

## PM-027 디자인 재선정

- [DSG-012 지도 기반 3안 비교 결과](tasks/DSG-012_RESULT.md)
- [비교 목업 시작 파일](assets/source/dsg_012/index.html). 이 디렉터리의 HTML·CSS·JS를 같은 폴더에 두고 브라우저에서 열면 된다.

## 메인 타이틀 화면

- DSG-013은 정거장 메뉴와 저장본 환승을 조작하는 Owner 확정 목업이다. HTML을 내려받아 로컬 브라우저에서 열고 숫자키 `1`부터 `4`로 저장 상태를 전환한다. [목업 HTML](assets/source/dsg_013/metromanager-title.html) · [실행 방법과 미리보기](tasks/DSG-013_RESULT.md) · [작업 티켓](tasks/DSG-013_TITLE_SCREEN_MOCKUP.md)

## 새 게임 회사 정보 입력

- DSG-014에서는 **게임 시작**에서 회사 정보 입력과 다음 역 표식까지 시연한다. HTML을 내려받아 로컬 브라우저에서 열 수 있다. [목업 HTML](assets/source/dsg_014/metromanager-new-game.html) · [열기와 검수 안내](tasks/DSG-014_RESULT.md) · [작업 티켓](tasks/DSG-014_NEW_GAME_COMPANY_MOCKUP.md)
- [DSG-015 회사 정보와 메뉴 노선도 확정 목업](assets/source/dsg_015/metromanager-new-game.html)에서 게임 시작을 누르면 환승선이 왼쪽으로 이동하고 회사 정보 입력란이 가로 중앙에 열린다. 우하단 메뉴 노선도는 크기를 줄이고 테두리와 순번 표시를 없앴다. [검수 기록](tasks/DSG-015_RESULT.md) · [작업 티켓](tasks/DSG-015_CENTER_COMPANY_TRANSFER.md)
