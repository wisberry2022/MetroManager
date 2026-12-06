# PLN-062 — DPT-00 부서 관리 기반 공식 게시

- 담당 Planning / AGT-PLN-0015 · 기준 main `4f97a4817fd4046740a95429a6369823056b943a` · 브랜치 `codex/PLN-062-department-foundation-base-sync`.
- 상태 `APPROVED_FOR_PUBLICATION`. OWNER는 2026-12-06 KST 해당 기획 대화에서 A~E의 B안 41건과, 별도 게시 요청의 티켓·결과, 명세·색인, 작업 브랜치·Commit·Push, PR·필수 검사 및 리뷰 요건 충족 후 main squash 병합을 승인했다. 출처는 해당 대화의 정책별 선택 결과 및 최종 공식 게시 승인 결과다.
- 선행 조건은 [등록 근거](../../infra/tasks/INF-027_PLANNING_AGENT_REGISTRATION.md), A~E 승인 및 F 정적 검토다. 세부 승인·버전·기준은 [통합 명세](../department/DPT-00_FOUNDATION.md)와 [정본 대조](../department/DEPENDENCIES.md)를 따른다.

## 범위

- `docs/planning/department/`의 문서 14개, 기획 티켓과 결과 2개, 기획 상위 README 색인 1개를 게시한다. 기존 EMP·회사 상태값·지역별 정본은 유지한다. EMP-02-A 빈 부서 규칙의 DPT 활성화 범위 내 개정 관계만 새 기획 문서에 기록한다.
- 새 정책·제품 코드·데이터·CI·타 부서 문서·등록부·MVP/C01 및 실제 기존 세이브 변경은 포함하지 않는다. 구현·릴리스·배포·main 직접 쓰기·강제 푸시는 승인 범위가 아니다.

## 수용 기준

1. A~E 전부 B(41), 신규 F 결정 0, 기대 검증 40건 NOT_RUN, 미결 20건 OPEN 및 선행 승인 경계를 보존한다.
2. 고유 ID·상대 링크·대상 파일과 기존 문서 보존을 확인한다. 결과 보고에는 미해결과 제품 미실행을 구분한다.
3. 작업 브랜치와 PR의 정확한 head/base, 17개 기획 파일, 필수 `policy`·`department-policy` 및 적용되는 리뷰·대화 해결·병합 가능 상태를 확인한다. 충족 후 squash만 사용한다.

[결과 보고](./PLN-062_RESULT.md)

Agent-ID: AGT-PLN-0015
Task-ID: PLN-062
