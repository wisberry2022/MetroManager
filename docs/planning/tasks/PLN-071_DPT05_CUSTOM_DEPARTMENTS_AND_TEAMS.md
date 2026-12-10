# PLN-071 — DPT-05 사용자 지정 부서·팀 공식 게시

- 담당 Planning / AGT-PLN-0025 / 부서 관리 6세대 · 2026-12-10 KST.
- 상태 OWNER_POLICY_APPROVED / OWNER_PUBLICATION_AND_CONDITIONAL_SQUASH_AUTHORIZED / IMPLEMENTATION_NOT_AUTHORIZED.
- 기준 main `85baf490962fbf8458c3b5fa7d79a5f1a8e120ca`, 브랜치 `codex/PLN-071-dpt05-custom-departments-and-teams`.
- [INF-034 담당 지정](../../infra/tasks/INF-034_PLANNING_SUCCESSIONS.md#owner-transfer-dpt) · [선행 PLN-069 결과](PLN-069_RESULT.md) · [DPT-05 통합 명세](../department/DPT-05_CUSTOM_DEPARTMENTS_AND_TEAMS.md) · [결정 색인](../department/DPT-05_DECISION_INDEX.md) · [G 검토](../department/DPT-05-G_INTEGRATION_REVIEW.md) · [기대 검증](../department/DPT-05_EXPECTED_VALIDATION.md) · [결과](../tasks/PLN-071_RESULT.md)

## 승인 근거와 범위

- OWNER는 DPT-05 A/B/C/D/E/F를 7/10/12/14/16/16건 모두 B안으로 채택하고 G-R01~R08을 승인했다. 75건만 정책 건수에 포함하고 제품 기대 검증 48건은 NOT_RUN이다.
- OWNER의 이 작업 공식 게시 승인은 PLN 티켓·결과 보고서, 승인 명세·색인·기대 검증·관련 기획 문서, 작업 브랜치·Commit·Push, 공식 PR 및 필수 CI·리뷰 요건 충족 후 main squash 병합이다. 전임의 PLN-069 종료 권한을 재사용하지 않는다. 이번 게시 완료 또는 철회로 범위가 종료된다.
- 변경은 부서 관리 기획 Markdown 15개와 PLN 티켓·결과 2개다. 기존 MVP/C01, 제품 코드·UI·세이브, 회사 상태값·EMP·REG/RIF 원본, INF 등록부·CI·롤아웃은 변경하지 않는다.

## 완료 기준

최신 main 및 PLN·결정 ID 충돌, 경로·정책·기대 사례·미결 및 링크를 검증한다. 단일 부모와 정확한 경로·트리·제출 SHA를 확인한 PR에서 필수 policy·department-policy 및 리뷰/병합 가능 조건을 확인한 후 승인된 squash를 수행한다. 실제 병합 PR·SHA와 원격 내용을 확인하기 전에는 main 반영 완료로 보고하지 않는다.

Agent-ID: AGT-PLN-0025
Task-ID: PLN-071
