# PLN-064 — DPT-01 공식 게시 결과

- 담당 Planning / AGT-PLN-0017 · 기준 main `617889ef2a4b723a887f54c6564fd965bc25eb39` · 브랜치 `codex/PLN-064-dpt01-department-types-and-jobs`.
- [티켓](PLN-064_DEPARTMENT_TYPES_AND_JOBS.md) · [승인 통합 명세](../department/DPT-01_STANDARD_DEPARTMENTS.md) · [결정 색인](../department/DPT-01_DECISION_INDEX.md) · [통합 검토 및 기대 검증](../department/DPT-01-G_INTEGRATION_REVIEW.md).

| 항목 | 결과와 근거 |
| --- | --- |
| 등록 | 최신 main에서 AGT-PLN-0017 ACTIVE, Generation 2, 선행 AGT-PLN-0015, 2026-12-06T14:51:00+09:00 효력 확인. |
| 번호 대조 | main 작업 문서·원격 작업 브랜치·공개 이슈 및 PR에서 PLN-064 충돌이 발견되지 않았다. 비공개 미반영 배정은 NOT_VERIFIED. |
| 정책 및 명세 식별자 | OWNER A~F 5/9/12/10/12/13 = 61건 전부 B, G 신규 0, 누적 102. DEP-09~10, JOB-20~24와 DPT-DEC-0042~0102는 확인한 main에서 충돌이 없다. 표준 유형 10종·공통 직무 24종으로 확장한다. |
| 정적 대조 | 변경 경로, 명세·색인 대응, 사례 ID와 상태, 링크와 앵커, 기존 승인 적용 범위를 대조했다. |
| 기대 검증·미결 | A~F 6/10/12/10/12/10 = 60개 기대 검증 전부 NOT_RUN. 후속 검토 20개는 OPEN. 기존 DPT-OQ의 001~003은 명세 범위 정리, 004는 PARTIAL_OPEN, 005~020은 OPEN으로 보존했다. |
| 원격 제출 | 실제 제출 head, 검사의 실행·결론, 리뷰·대화 상태, squash 결과는 이 브랜치의 GitHub PR·병합 이력을 정본으로 한다. |
| 제품 검증 | DPT 기능 구현, 제품 자동 검증, Godot 로드, 플레이, 저장·전환, Windows 빌드, 장기 밸런스 모두 NOT_RUN. 기획 문서 작업 결과와 구분한다. |
| 로컬 제출 훅 | Git Data API 제출이므로 로컬 commit/push 훅은 실행하지 않는다. 원격 base·head·부모·경로를 직접 대조한다. |

## 변경 파일 17개

- `docs/planning/README.md`
- `docs/planning/department/DECISIONS.md`
- `docs/planning/department/DEPENDENCIES.md`
- `docs/planning/department/DPT-01-A_TYPE_FOUNDATION.md`
- `docs/planning/department/DPT-01-B_MANDATORY_DEPARTMENTS.md`
- `docs/planning/department/DPT-01-C_OPTIONAL_DEPARTMENTS.md`
- `docs/planning/department/DPT-01-D_RAILWAY_SPECIALIZATION.md`
- `docs/planning/department/DPT-01-E_STANDARD_JOBS.md`
- `docs/planning/department/DPT-01-F_RESPONSIBILITY_AND_GAPS.md`
- `docs/planning/department/DPT-01-G_INTEGRATION_REVIEW.md`
- `docs/planning/department/DPT-01_DECISION_INDEX.md`
- `docs/planning/department/DPT-01_STANDARD_DEPARTMENTS.md`
- `docs/planning/department/GLOSSARY.md`
- `docs/planning/department/OPEN_QUESTIONS.md`
- `docs/planning/department/README.md`
- `docs/planning/tasks/PLN-064_DEPARTMENT_TYPES_AND_JOBS.md`
- `docs/planning/tasks/PLN-064_RESULT.md`

후속은 [미결 장부](../department/OPEN_QUESTIONS.md)를 따른다. 다음 설계는 DPT-02다.

Agent-ID: AGT-PLN-0017
Task-ID: PLN-064
