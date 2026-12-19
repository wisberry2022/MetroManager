# 기획 산출물

기획의 신규 규칙·밸런스·공유 보고서는 이 디렉터리에 둡니다. 문서 저장은 게임 명세의 최종 승인을 뜻하지 않습니다.

- 티켓/결과: `docs/planning/tasks/PLN-NNN_TITLE.md`, `PLN-NNN_RESULT.md`
- 브랜치: `codex/PLN-NNN-description`
- 커밋 예: `[기획][docs] PLN-001 경제 규칙 초안을 공유합니다` + 빈 줄 + 본문
- 필수: main의 AGENTS.md와 [부서별 작업 규칙](../engineering/DEPARTMENT_WORKFLOW.md)을 명시적으로 읽고, 플러그인 쓰기 시 branch를 반드시 지정합니다.
- 다른 부서·개발 소스·CI 수정은 기본 금지입니다. main에 직접 쓰지 않습니다.

## 주제별 기획 문서 관리

- 작업 시작 전에 최신 main의 공통 지침과 이 색인에서 담당 주제 폴더를 확인합니다. 현직과 후임 모두 첫 관련 작업 전에 주제 색인의 정본 버전·승인 상태와 관련 작업 티켓을 확인합니다.
- 같은 주제의 신규 명세와 결정 근거는 해당 폴더에 둡니다. 주제별 README에는 담당 범위, 현행 정본과 승인 상태, 상세 명세, 관련 PLN 티켓과 결과를 연결합니다. 여러 주제가 사용하는 원본은 담당 주제에 두고 다른 주제에서 링크합니다.
- 공식 작업 번호는 PLN-NNN을 사용하며, 티켓과 결과는 docs/planning/tasks/에서 관리합니다. 번호를 정하기 전에 최신 main의 티켓과 원격 브랜치·이슈·PR, 확인할 수 있는 병렬 배정을 대조합니다. 브랜치·커밋·PR에는 같은 작업 번호를 쓰고 필요하면 제목의 작업 설명에 주제를 덧붙입니다.
- 기존 자료는 승인된 범위부터 주제 단위로 정리합니다. 이번 시범 적용 범위는 회사 내부 상태값입니다. 이동한 문서는 옛 경로에서 현행 정본을 찾을 수 있게 하고, 고정 SHA로 연결한 과거 승인 근거는 그대로 보존합니다.

| 주제 | 진입점 |
|---|---|
| 회사 내부 상태값 | [통합 설계서·상세 명세·승인 이력](company-state/README.md) |
| 직원 및 인사관리 시스템 | [EMP-xx 모듈 명세·결정·의존성](employee/README.md) |
| 지역 및 지역 정보 | [REG-00~02·RIF-00~07 승인 명세·결정·의존성](region/README.md) |
| 부서 관리 | [DPT-00~08 승인 명세·결정·의존성](department/README.md) |
| 메인 타이틀과 새 게임 | [본선 메뉴·불러오기](title-screen/README.md) · [회사 정보 입력·확정 목업](title-screen/COMPANY_INFORMATION.md) |

## REG-01 지역 기획

[국가 및 행정구역 체계](region/REG-01_ADMINISTRATIVE_DIVISIONS.md) · [PLN-074](tasks/PLN-074_REG01_ADMINISTRATIVE_DIVISIONS.md). OWNER 승인 정책 102건; 범용 POST-MVP, 제품 검증 NOT_RUN.

## PLN-076 · REG-02 국가 지도 및 공간 체계

[정본](region/REG-02_NATIONAL_MAP.md) · [결정 색인](region/REG-02_DECISION_INDEX.md) · [통합 검토](region/REG-02-I_INTEGRATION_REVIEW.md) · [티켓](tasks/PLN-076_REG02_NATIONAL_MAP.md) · [결과](tasks/PLN-076_RESULT.md). OWNER 승인 126건, 기대 68건 NOT_RUN.

## PLN-077 · DPT-07 근무제 및 교대근무

[승인 정본](department/DPT-07_WORK_SCHEDULES_AND_SHIFTS.md) · [결정 색인](department/DPT-07_DECISION_INDEX.md) · [통합 검토](department/DPT-07-H_INTEGRATION_REVIEW.md) · [기대 검증](department/DPT-07_EXPECTED_VALIDATION.md) · [티켓](tasks/PLN-077_DPT07_WORK_SCHEDULES_AND_SHIFTS.md) · [결과](tasks/PLN-077_RESULT.md)

2026-12-13 KST · v1.0 · OWNER 승인 100건, 통합 12건, 부서 누적 561건. 제품 기대 검증 100건 NOT_RUN. 후속 20개 OPEN. POST-MVP 별도 활성화.

## PLN-080 · DPT-08 부서 예산과 자원 배분 및 협업

[승인 정본](department/DPT-08_BUDGETS_RESOURCES_AND_COLLABORATION.md) · [결정 색인](department/DPT-08_DECISION_INDEX.md) · [통합 검토](department/DPT-08-H_INTEGRATION_REVIEW.md) · [기대 검증](department/DPT-08_EXPECTED_VALIDATION.md) · [티켓](tasks/PLN-080_DPT08_BUDGETS_RESOURCES_AND_COLLABORATION.md) · [결과](tasks/PLN-080_RESULT.md) · [후속 20건](department/OPEN_QUESTIONS.md#dpt-08-followups)

2026-12-19 KST · v1.0 · OWNER 승인 100건, 통합 검토 16건, 부서 누적 661건. 제품 기대 검증 100건 NOT_RUN. POST-MVP 별도 활성화.
