# 직원 및 인사관리 시스템 — 기획 진입점

- 관리 작업: PLN-029, PLN-034 / 작성자 AGT-PLN-0004 / 2026-11-29
- 상태: OWNER_POLICY_APPROVED / OWNER_PUBLICATION_AUTHORIZED / REGISTRY_RECORD_PENDING / MAIN_MERGE_PENDING
- EMP-00 게시 기준(이력): `29d0a2e9cdef6e12f5d80081f18c5dbb09d009e9`; PLN-029 PR #207 병합 확인.
- EMP-01 게시 기준: `4102152e4a3b4052acd8c3a7bd73cc1efdf0bba2`; 현재 병합 상태는 실제 PR을 확인한다.

Owner가 승인한 6개 운영 원칙에 따라 모듈별로 설계·승인·보존한다. 범용 POST-MVP 기획이며 기존 MVP/C01을 자동 변경하지 않는다.

| 문서 | 의미 |
|---|---|
| [OWNER_CONCEPT.md](OWNER_CONCEPT.md) | Owner 원안의 요약·추적용 기록. 상세 미결을 확정하지 않음 |
| [EMP-00_FOUNDATION.md](EMP-00_FOUNDATION.md) | EMP-00 v1.0 승인 정책 16개와 정적 검토·예상 검증의 정본 |
| [EMP-01_ATTRIBUTES.md](EMP-01_ATTRIBUTES.md) | EMP-01 v1.0 통합 명세, A~E 승인본, 39개 승인 및 89개 기대 검증 사례 |
| [EMP-01_DECISION_INDEX.md](EMP-01_DECISION_INDEX.md) | EMP-01 원래 질문과 전역 결정 ID 연결 |
| [DECISIONS.md](DECISIONS.md) | 결정 식별자 색인; 정본의 승인 행 참조 |
| [GLOSSARY.md](GLOSSARY.md) | 공통 용어 색인 |
| [DEPENDENCIES.md](DEPENDENCIES.md) | 모듈 순서와 연계 범위 |
| [OPEN_QUESTIONS.md](OPEN_QUESTIONS.md) | 상세 미결과 소관 |
| [작업 티켓](../tasks/PLN-029_EMPLOYEE_FOUNDATION.md) / [결과](../tasks/PLN-029_RESULT.md) | 게시 범위와 검증 상태 |
| [PLN-034 티켓](../tasks/PLN-034_EMPLOYEE_ATTRIBUTES.md) / [결과](../tasks/PLN-034_RESULT.md) | EMP-01 공식 게시 및 검증 이력 |

## 진행/인계 기준
EMP-00: 정책 16/16, 정적 검토 및 PR #207 main 병합 완료. EMP-01: A~E 정책 39/39, 통합 정적 검토 완료, 게시 승인 및 main 병합 별도. 누적 게임 정책 55개, 운영 원칙 6개 별도. EMP-02~09 상세 설계 미착수. 다음은 EMP-02 조직·부서·직급·직책·직무이며 착수 시 이 색인과 EMP-00/01 승인 원본, 최신 main, 결정/미결을 읽는다. EMP-01 main 체크포인트 확보와 세션 지속 여부 검토를 선행한다. 기존 번호와 승인 이력은 보존하고 모듈 경계에서 예방적 인계를 검토한다. 신규 세션에 기존 Agent-ID를 재사용하지 않는다. 공개 저장소에는 게임 명세 및 최소 승인 근거만 기록한다. 다른 기획 담당의 업무나 문서를 승계하지 않는다.

기획 근거 우선순위는 Owner 승인 원문 → 승인 명세 → 승인 티켓이다. 세부 정책 변경·Git 병합·제품 구현은 각각 별도 승인이다. 이 색인은 새 게임 정책을 만들지 않는다.

## EMP-02 게시 갱신 (PLN-038)

[EMP-02 조직 및 직무 체계](EMP-02_ORGANIZATION.md) v1.0: A~E 37개 정책 및 66개 기대 검증 사례. [결정 색인](EMP-02_DECISION_INDEX.md). 누적 92개 정책, 176개 기대 검증 사례(운영 원칙 6개 별도). Owner 정책·게시·PR 병합 승인 완료. EMP-01 PR #213 병합 확인. 상단의 이전 진행/게시 상태는 작성 당시 이력이며 최신 EMP-02 게시 상태는 [작업 티켓](../tasks/PLN-038_EMPLOYEE_ORGANIZATION.md)·[결과](../tasks/PLN-038_RESULT.md) 및 실제 PR을 확인한다. EMP-03은 EMP-01/02를 선행 기준으로 하며 다음 착수 대상이다. 기존 승인 이력과 MVP/C01 적용 경계를 유지한다.

## EMP-03 게시 갱신 (PLN-040)

[EMP-03 업무 수행 및 생산성](EMP-03_PRODUCTIVITY.md) v1.0: A~E 47개 정책, 131개 기대 사례. [결정 색인](EMP-03_DECISION_INDEX.md). 누적 139개 게임 정책, 307개 기대 사례(운영 원칙 6개 별도). Owner 정책 승인 및 공식 게시·조건부 PR squash 병합 승인 완료. EMP-00~02 PR #207/#213/#219 병합 확인. 실제 신규 PR·병합 여부는 [티켓](../tasks/PLN-040_EMPLOYEE_PRODUCTIVITY.md)·[결과](../tasks/PLN-040_RESULT.md)와 원격 이력을 확인한다. 위 과거 진행 상태는 작성 당시 이력이며 최신 상태는 본 갱신을 우선한다. EMP-04 개인 만족도 및 직원 관계는 차기 대상이며 EMP-03 게시 및 세션 지속가능성 점검 후 진행한다. 신규 제품 적용은 별도 승인.
