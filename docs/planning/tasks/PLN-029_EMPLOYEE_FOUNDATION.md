# PLN-029 — EMP-00 직원 시스템 공통 원칙 및 문서 기반 게시

- 관리 작업: PLN-029 / 작성자 AGT-PLN-0004 / 2026-11-29
- 상태: OWNER_POLICY_APPROVED / OWNER_PUBLICATION_AUTHORIZED / REGISTRY_RECORD_PENDING / MAIN_MERGE_PENDING
- 제출 기준 main: `29d0a2e9cdef6e12f5d80081f18c5dbb09d009e9`

- 대상 저장소: wisberry2022/MetroManager
- 작업 브랜치: `codex/PLN-029-employee-foundation` / base: main
- Owner 근거: 2026-11-29 신규 독립 기획 AGT-PLN-0004 지정 및 직원 주제 배정, 운영 원칙 6개 승인, EMP-00-Q01~16 B안 채택, 최종 정합성 보고 후 이번 GitHub 반영 승인. 비공개 원문은 공개하지 않는다.
- 허용: 이번 신규 기획 문서 작성/검증, 한 작업 브랜치 Commit·일반 Push/API 게시 및 PR 생성. 동일 범위의 검수 보완. main 병합·제품 구현·다른 부서 수정은 제외. 완료 또는 철회 시 종료. 향후 모듈에는 자동 승계되지 않는다.
- 기준: EMP-00 v1.0, 원래 검토 main ada203c7174fc76c9f4c63903e9c6eec40eedaad / v0.26; 현재 제출 main 및 v0.27 blob e9f7f44c4717887626cc852f0e1627679e473449.

## 산출물과 완료 기준

| 경로 (docs/planning 기준) | 내용 |
|---|---|
| employee/EMP-00_FOUNDATION.md | 승인 정본 v1.0, 결정 16개·정합성 8개·기대 사례 21개 |
| employee/README.md | 문서 색인과 후속 인계 |
| employee/OWNER_CONCEPT.md | 원안 요약 및 미결 보존 |
| employee/DECISIONS.md | 결정 ID 색인 |
| employee/GLOSSARY.md | 정본 용어 발췌 |
| employee/DEPENDENCIES.md | 모듈 범위 및 순서 |
| employee/OPEN_QUESTIONS.md | 미결·이월 |
| tasks/PLN-029_EMPLOYEE_FOUNDATION.md / tasks/PLN-029_RESULT.md | 범위·검증 |

AC01 승인 16개/검토 8개/기대 사례 21개 원본 보존. AC02 기존 회사 설계서·MVP·C01 및 다른 부서 파일 변경 없음. AC03 파일/링크/ID·단일 부모·경로·base/head 대조, 실제 필수 policy/department-policy 확인. AC04 Owner의 별도 병합 결정 전 main 미변경. AC05 구현·검증·부서 검토 요청 미실행 구분. 이 티켓은 EMP-01 상세 승인/착수나 공식 Stage/DONE을 포함하지 않는다.
