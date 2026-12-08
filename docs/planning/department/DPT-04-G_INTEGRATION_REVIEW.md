# DPT-04-G — 통합 정합성 검토

v1.0 · AGT-PLN-0022 · PLN-069 · 2026-12-08 KST

OWNER_POLICY_APPROVED / PLANNING_INTEGRATION_REVIEW_COMPLETE / IMPLEMENTATION_NOT_AUTHORIZED

[통합 명세](DPT-04_DEPARTMENT_EFFECTS.md) · [결정 색인](DPT-04_DECISION_INDEX.md) · [기대 검증](DPT-04_EXPECTED_VALIDATION.md) · [공식 티켓](../tasks/PLN-069_DPT04_DEPARTMENT_EFFECTS.md)

대조 기준 main `d632738dad51fbb786d1643ed60623119ca03710`. A~F 채택 82건 전부 B안. G 신규 정책 0건. 이 검토는 기획 대조이며 미승인 개별 경로를 활성화하거나 제품 검증 통과를 의미하지 않는다.

| 교차 검토 | 확인한 경계 | 근거 |
| --- | --- | --- |
| 결과와 평가 | 실제 업무·유효 결과·대상 평가를 구분한다. EMP의 실제 수행 산식과 DPT-03의 상대 생산성을 보존하며 DP 및 개인 대표 P를 효과값으로 다시 사용하지 않는다. | [DPT-03](DPT-03_PRODUCTIVITY_AND_WORKLOAD.md) · [A-Q03](DPT-04-A_FOUNDATION.md#dpt-04-a-q03) · [C-Q13](DPT-04-C_DEPARTMENT_EFFECT_PROFILES.md#dpt-04-c-q13) · [F-Q03](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q03) |
| 대상과 계층 | 말단에 승인 근거만 연결하고 부모는 직접 자식 평균을 유지한다. 평가형의 성과와 규모형의 접점은 다른 근거다. 소유 시스템의 평가 창과 기존 관측 상태를 보존한다. | [회사 상태값 v0.35](../company-state/PLN-004_POST_MVP_COMPANY_STATE_V0_7.md) · [B-Q05](DPT-04-B_TARGET_MAPPING.md#dpt-04-b-q05) · [B-Q07](DPT-04-B_TARGET_MAPPING.md#dpt-04-b-q07) · [B-Q08](DPT-04-B_TARGET_MAPPING.md#dpt-04-b-q08) |
| 공동 결과와 효과 | 공동 완료 한 번, 실제 기여는 각각 보존한다. EMP의 기존 지원과 독립 DPT 효과는 같은 결과에 중복하지 않는다. 필수 조건과 정량 효과는 독립적으로 판정한다. | [DPT-03-D](DPT-03-D_COLLABORATION_AND_EXTERNAL_STAFF.md) · [EMP-03-C](../employee/EMP-03-C_TASK_EXECUTION.md) · [D-Q02](DPT-04-D_STACKING_AND_LIMITS.md#dpt-04-d-q02) · [D-Q09](DPT-04-D_STACKING_AND_LIMITS.md#dpt-04-d-q09) · [F-Q02](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q02) |
| 시간과 중첩 | 개별 유효 효과의 현재 잔존량을 구한 뒤 중복을 제거하고 승인 결합 규칙을 적용한다. 상한 초과분은 새 효과로 이월하지 않는다. 객체 상태는 일시 효과 만료로 되돌리지 않는다. | [D-Q13](DPT-04-D_STACKING_AND_LIMITS.md#dpt-04-d-q13) · [D-Q14](DPT-04-D_STACKING_AND_LIMITS.md#dpt-04-d-q14) · [E-Q02](DPT-04-E_DURATION_AND_DECAY.md#dpt-04-e-q02) · [E-Q10](DPT-04-E_DURATION_AND_DECAY.md#dpt-04-e-q10) |
| 조직 변화와 복구 | 조직 존속·적격 대체와 실제 기능은 별개다. 과거 결과는 원래 조직에 남긴다. 신규 조직에 임의 재매핑하거나 확정 이력을 소급하지 않는다. | [DPT-01-F](DPT-01-F_RESPONSIBILITY_AND_GAPS.md) · [DPT-02-G](DPT-02-G_INTEGRATION_REVIEW.md) · [EMP-09-B](../employee/EMP-09-B_EVENT_RECOVERY.md) · [E-Q13](DPT-04-E_DURATION_AND_DECAY.md#dpt-04-e-q13) · [E-Q16](DPT-04-E_DURATION_AND_DECAY.md#dpt-04-e-q16) |
| 인과관계와 순환 | 이미 적용한 원천의 재귀는 차단한다. 실제 독립 결과의 역방향 효과는 승인 조건에 따르며 신규 자동 순환 경로는 장기 안정성 근거가 별도로 필요하다. 상한만으로 진동·고착을 해결했다고 판단하지 않는다. | [F-Q07](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q07) · [F-Q09](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q09) · [F-Q10](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q10) · [F-Q13](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q13) |
| 기존 시나리오 및 공개 | C01/MVP를 자동 변경하지 않는다. 홍보는 지역 상태·지역 정보, 기존 보도·배포·공개 권한과 별개다. 공개 범위 상세는 DPT-09다. | [Gate 2](../PLN-001_GATE2_FINAL_APPROVAL.md) · [REG/RIF](../region/README.md) · [C-Q10](DPT-04-C_DEPARTMENT_EFFECT_PROFILES.md#dpt-04-c-q10) |

## 통합 판단

- 확인한 승인 범위에 직접 충돌을 발견하지 않았다. 타 소관이 소유하는 구체 콘텐츠 계약과 모든 제품 경로의 독립 검증을 완료한 것은 아니다.
- DPT-04-D의 체감효과는 복수 효과 누적에 대한 처리다. DPT-04-E의 시간 감쇠는 하나의 효과가 게임시간 경과로 변하는 방식이다. 순환 검토는 두 규칙을 포함해 전체 경로의 실제 입력, 증폭, 진동, 중단 후 고착과 복구를 함께 평가한다.
- 기존 평가 경로와 정상 실제 업무는 신규 경로가 미승인·보류·격리되어도 그 자체로 중단되지 않는다. 기존 효력 시각과 대조 자료가 부족한 경우 새 지표·효과를 가정하지 않는다.
- 세부 88건 및 통합 G-V01~12의 원천·상황·기대값은 [기대 검증](DPT-04_EXPECTED_VALIDATION.md)을 따른다. 모두 `NOT_RUN`이다. [후속 검토 18개 묶음](OPEN_QUESTIONS.md#dpt-04-후속-검토)은 별도 추적한다.

Agent-ID: AGT-PLN-0022
Task-ID: PLN-069
