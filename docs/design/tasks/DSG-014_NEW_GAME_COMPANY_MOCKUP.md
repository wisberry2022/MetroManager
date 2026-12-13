# DSG-014 새 게임 회사 정보 입력 목업

Desktop 디자인 · AGT-DSG-0006 · 2026-12-13 KST · REVIEW

## 목적과 범위

게임을 처음 시작하는 플레이어가 회사명, 대표자명과 운영 주체를 입력하는 과정을 재현할 수 있도록 Owner가 확정한 HTML을 보관한다. 시작점은 본선의 **게임 시작**, 시연의 끝은 회사 정보 오른쪽의 **지역 선택** 역 표식이다. 지역 선택 화면과 지도, 도시 선정안, 와이어프레임은 후속 기획으로 보류했다. [검수 안내](DSG-014_RESULT.md)

2026-12-13 Desktop 기획 대화에서 Owner가 지역 선택 섹션을 보류하고 확정된 기획과 디자인 목업의 원격 `main` 반영을 요청했다. 같은 날 Desktop 디자인 대화에서 Owner가 이번 DSG-014의 커밋, 작업 브랜치 게시, PR 제출과 기획 인계를 승인했다. 대상은 `wisberry2022/MetroManager`의 `codex/DSG-014-new-game-company-mockup`이며 제출 기준 `main`은 `0413ba3aef99c4916992b157ed9301b51f0dfd95`이다. Desktop 기획 AGT-PLN-0028이 두 필수 검사 확인과 최종 병합을 맡는다. [담당 등록](../../infra/tasks/INF-036_DESKTOP_AGENT_REGISTRATION.md#desktop-design)

## 수용 기준

1. [회사 정보 목업 HTML](../assets/source/dsg_014/metromanager-new-game.html)이 확정 원본 68,006바이트 및 SHA-256 `DECDC174343AE814EC346A3F85BDAEC4E85D1F04F16D2091DD797FC6F0744573`와 일치한다.
2. **게임 시작**에서 클릭 또는 Enter로 출발한 열차가 회사 정보 역에 도착하는 즉시 입력창이 열리고 회사명에 초점이 놓인다.
3. 이름 두 개와 운영 주체의 유효성에 따라 지역 선택 구간과 두 진입점이 함께 전환된다.
4. 폼의 뒤로 가기에서 취소하면 입력을 이어갈 수 있고, 확인하면 값이 보존된다. 다음 역에서 돌아와도 기존 회사 정보를 편집할 수 있다.

선행 디자인은 [DSG-013 메인 타이틀](DSG-013_TITLE_SCREEN_MOCKUP.md)이다. 이 티켓의 산출물은 회사 정보 목업 원본과 검수 안내다.

Agent-ID: AGT-DSG-0006
Task-ID: DSG-014
