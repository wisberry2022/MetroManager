# PLN-042 — EMP-04 직원 개인 만족도 및 관계 시스템 승인 명세 게시

- 상태: OWNER_POLICY_APPROVED / OWNER_PUBLICATION_AND_CONDITIONAL_MERGE_AUTHORIZED / REGISTRY_RECORDED
- 담당: AGT-PLN-0008 / Planning / Generation 4 / 2026-12-02 KST
- 대상 저장소: wisberry2022/MetroManager
- 기준 main: 12b2da2aa19bc96fbe33fda614a8a4d5c4952698; base tree 0793762a4819d86c1ddbe3dca52cd2a3e4a7c336
- 브랜치: codex/PLN-042-employee-satisfaction
- 승인 근거: Owner는 EMP-04-A~F의 58개 B안을 모두 채택하고 2026-12-02 공식 PLN 티켓 작성, 승인 명세·결정 색인 작성, Commit·Push, 공식 PR 생성, 필수 CI 통과와 정합성 확인 후 squash 병합을 명시적으로 승인했다. 비공개 대화 원문은 게시하지 않는다. 등록부의 ACTIVE 행 및 INF-020 전환 기록 확인.
- 선행: EMP-00~03 v1.0, PLN-029/034/038/040 및 PR #207/#213/#219/#231 main 병합. PLN-041의 회사 상태값 설계서 주제별 이관과 현재 회사 기준선 보존.

## 범위

[EMP-04 통합 명세](../employee/EMP-04_SATISFACTION.md), [결정 색인](../employee/EMP-04_DECISION_INDEX.md), A~F 세부 정본, 기존 공통 색인 5개, 본 티켓 및 [결과](PLN-042_RESULT.md). 총 15개 기획 Markdown(신규 10, 기존 5 추가 갱신). 원래 58개 질문 및 기대 사례 199개, 전역 ID EMP-DEC-0140~0197, 기존 139개 정책/307개 사례 및 운영 원칙 6개 보존. 누적 197개/506개.

기존 승인 세부 정본, 회사 내부 상태값 설계서, 등록부, 타 부서 문서, 개발 소스·CI·도구 수정 금지. 제품 구현·기존 MVP/C01 및 세이브 적용·릴리스·부서 수용·자동 병합은 범위 밖. 신규 실제 콘텐츠/비교 기준표/기본 확률·판정 기회/복지 비용 등 후속 모듈 의존성 유지.

## 수용 기준

| ID | 완료 조건 |
|---|---|
| AC01 | 58개 승인 정책 및 199개 기대 사례의 고유 ID와 세부 정본/통합본 동일 행 보존 |
| AC02 | 기존 139개 정책 및 307개 기대 사례, 기존 승인 정본/회사 상태값/등록부 보존 |
| AC03 | EMP-DEC-0140~0197의 연속성 및 색인/의존성/미결/용어/README 정합성 |
| AC04 | 15개 기획 Markdown 이외의 파일 변경 없음, 기존 공통 색인 추가 갱신 |
| AC05 | 최신 base/head·일반 작업 커밋 부모 1개·경로·blob/tree·메시지 확인 |
| AC06 | 실제 제출 head의 policy SUCCESS |
| AC07 | 실제 제출 head의 department-policy SUCCESS |
| AC08 | 최신 base/head 및 정합성 재확인 후 승인된 squash 병합, main 실제 반영 검증 |
| AC09 | 실제 PR·head·merge SHA와 검증/미실행 근거 보고 |

공식 게시에 대한 권한은 본 작업의 완료 또는 Owner 철회까지다. main 직접 쓰기, 강제 푸시, 검사 우회, 타 부서 수정, 별도 제품 적용 금지. 원격 상태와 CI는 실제 PR·API 결과를 확인한다. 신규 제품 검증 및 부서 검토 요청은 별도 범위.

Agent-ID: AGT-PLN-0008
Task-ID: PLN-042
