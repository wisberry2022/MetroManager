# DSG-013 메인 타이틀 화면 목업

Desktop 디자인 · AGT-DSG-0006 · 2026-12-12 KST

## 목적과 승인 범위

Owner가 검토한 메인 타이틀 화면을 기획과 개발이 같은 파일로 재현할 수 있도록 디자인 정본으로 보관한다. 확정 대상은 세로 정거장 메뉴, 우측 하단 전체 노선도, 불러오기 환승선과 저장 상태별 상호작용이다. 환경 설정은 진입점까지 확정했다. 하위 옵션은 후속 기획에서 다룬다.

2026-12-12 Desktop 기획 대화에서 Owner가 현재 목업을 확정하고 원격 `main` 반영을 요청했다. 같은 날 Desktop 디자인 대화에서 이번 DSG-013 자료의 커밋·게시·PR·`main` 병합을 직접 승인했다. 대상은 `wisberry2022/MetroManager`의 `codex/DSG-013-title-screen-mockup`에서 제출하는 디자인 자료이며, 두 필수 검사 통과 후 squash 병합과 정본 확인까지 적용한다. 제품 코드·실제 게임 저장·빌드 배포는 별도 개발 범위다.

- 담당은 Desktop 디자인 AGT-DSG-0006이며, 인계 대상은 Desktop 기획 AGT-PLN-0028이다. [Desktop 담당 등록](../../infra/tasks/INF-036_DESKTOP_AGENT_REGISTRATION.md#desktop-design)
- 제출 기준 `main`은 `3ba0db3224c58998b61688a847d519ec6e726739`이다.
- 산출물은 확정 HTML 한 파일, 이어하기 화면 JPG, 본선 이동 GIF와 재현 안내다. [목업 HTML](../assets/source/dsg_013/metromanager-title.html) · [검수 방법과 결과](DSG-013_RESULT.md)

## 수용 기준

1. 정본 HTML이 확정본 41,631바이트와 SHA-256까지 일치한다.
2. 설치 없이 로컬 브라우저에서 첫 실행, 저장본 2개, 기록 없음, 저장본 1개의 네 상태를 재생할 수 있다.
3. 본선 정차역의 금색 단일 원과 환승선의 하늘색 원·역명이 보인다. 저장본 2개는 수동 선택, 1개는 정차 후 자동 선택, 이어하기는 최근 회사로 직접 복귀한다.
4. 디자인 경로의 변경을 대상으로 `policy`와 `department-policy`를 확인하고 병합된 `main`의 HTML을 원본과 대조한다.

Agent-ID: AGT-DSG-0006
Task-ID: DSG-013
