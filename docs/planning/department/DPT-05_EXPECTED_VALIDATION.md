# DPT-05 기대 검증

v1.0 · AGT-PLN-0025 · PLN-071 · 2026-12-10 KST

OWNER_POLICY_APPROVED / PLANNING_INTEGRATION_REVIEW_APPROVED / IMPLEMENTATION_NOT_AUTHORIZED

[통합 명세](DPT-05_CUSTOM_DEPARTMENTS_AND_TEAMS.md) · [결정 색인](DPT-05_DECISION_INDEX.md) · [통합 검토](DPT-05-G_INTEGRATION_REVIEW.md) · [기대 검증](DPT-05_EXPECTED_VALIDATION.md) · [공식 티켓](../tasks/PLN-071_DPT05_CUSTOM_DEPARTMENTS_AND_TEAMS.md)

OWNER가 G-R03으로 채택한 48개 제품 기대 사례다. 상태는 전부 **NOT_RUN**이다. 아래 입력 예시는 기획 판단을 검증하기 위한 것이며 카탈로그·실제 UI·실제 게임 실행 결과가 아니다. 각 사례의 통과는 제품 구현과 별도 실측 증거가 있어야 기록한다.

| 묶음 | 범위 | 사례 수 | 상태 |
| --- | --- | ---: | --- |
| [구성 및 업무 선택](#validation-1) | DPT-05-TC-01~08 | 8 | NOT_RUN |
| [설정 비중](#validation-2) | DPT-05-TC-09~16 | 8 | NOT_RUN |
| [하위 팀](#validation-3) | DPT-05-TC-17~24 | 8 | NOT_RUN |
| [설정 변경 및 이관](#validation-4) | DPT-05-TC-25~32 | 8 | NOT_RUN |
| [악용 방지](#validation-5) | DPT-05-TC-33~40 | 8 | NOT_RUN |
| [예외 및 경계 조건](#validation-6) | DPT-05-TC-41~48 | 8 | NOT_RUN |
| 합계 | DPT-05-TC-01~48 | 48 | NOT_RUN |

<a id="validation-1"></a>
## 1. 구성 및 업무 선택

| 사례 | 입력·전제 | 기대 결과 | 결정 근거 | 상태 |
| --- | --- | --- | --- | --- |
| DPT-05-TC-01 | 별도 허용 업무 1개만 선택해 부서 확정 요청 | 최소 2개 미충족으로 차단하고 초안과 기존 운영 설정을 구분한다. | [B-Q01](DPT-05-B_WORK_COMPOSITION.md#dpt-05-b-q01) | NOT_RUN |
| DPT-05-TC-02 | 승인된 서로 다른 업무 2개를 유효 조합 및 50·50%로 구성 | 구성 검증을 통과한다. 실제 설치·업무 수행은 별도 검증한다. | [B-Q01](DPT-05-B_WORK_COMPOSITION.md#dpt-05-b-q01) · [B-Q03](DPT-05-B_WORK_COMPOSITION.md#dpt-05-b-q03) · [C-Q02](DPT-05-C_PLAYER_WEIGHT_SETTINGS.md#dpt-05-c-q02) | NOT_RUN |
| DPT-05-TC-03 | 승인된 확장 조건 없이 6개 업무 선택 | 업무별 비중이 유효하더라도 기본 최대 5개 초과로 확정을 차단한다. | [B-Q02](DPT-05-B_WORK_COMPOSITION.md#dpt-05-b-q02) | NOT_RUN |
| DPT-05-TC-04 | 같은 의미의 업무를 별칭·다른 영향 대상 또는 노선으로 나눠 선택 | 중복 선택을 차단하고 같은 업무를 최소 수에 이중 산입하지 않는다. | [B-Q04](DPT-05-B_WORK_COMPOSITION.md#dpt-05-b-q04) · [F-Q02](DPT-05-F_ABUSE_AND_EXCEPTIONS.md#dpt-05-f-q02) | NOT_RUN |
| DPT-05-TC-05 | 서로 다른 두 업무가 각각 허용되나 카테고리 간 조합은 승인되지 않음 | 초안은 수정할 수 있으나 유효 설정으로 확정하지 않는다. | [B-Q03](DPT-05-B_WORK_COMPOSITION.md#dpt-05-b-q03) · [B-Q10](DPT-05-B_WORK_COMPOSITION.md#dpt-05-b-q10) | NOT_RUN |
| DPT-05-TC-06 | 서로 다른 승인 업무의 독립 유효 결과가 동일 대상에 기여 | 경로별 유효성을 확인해 허용하고 기존 결합·상한과 동일 근거 중복 차단을 적용한다. | [B-Q05](DPT-05-B_WORK_COMPOSITION.md#dpt-05-b-q05) · [F-Q04](DPT-05-F_ABUSE_AND_EXCEPTIONS.md#dpt-05-f-q04) | NOT_RUN |
| DPT-05-TC-07 | 표준 프로필 또는 미승인 말단·객체·독립 효과를 선택 시도 | 표준 등재만으로 개방하지 않고 미승인 후보를 플레이어 목록에 넣지 않는다. 승인 항목의 제한 사유만 허용 범위에서 안내한다. | [A-Q02](DPT-05-A_ELIGIBLE_WORK_AND_EFFECTS.md#dpt-05-a-q02) · [A-Q03](DPT-05-A_ELIGIBLE_WORK_AND_EFFECTS.md#dpt-05-a-q03) · [A-Q04](DPT-05-A_ELIGIBLE_WORK_AND_EFFECTS.md#dpt-05-a-q04) · [A-Q05](DPT-05-A_ELIGIBLE_WORK_AND_EFFECTS.md#dpt-05-a-q05) · [A-Q07](DPT-05-A_ELIGIBLE_WORK_AND_EFFECTS.md#dpt-05-a-q07) | NOT_RUN |
| DPT-05-TC-08 | 사용자 지정 부서가 인사 업무 전부를 맡았으나 필수 인사관리부 유형은 없음 | 적격 기능 수행 여부와 별개로 필수 유형 설치 미충족을 판정한다. | [B-Q07](DPT-05-B_WORK_COMPOSITION.md#dpt-05-b-q07) · [F-Q06](DPT-05-F_ABUSE_AND_EXCEPTIONS.md#dpt-05-f-q06) | NOT_RUN |

<a id="validation-2"></a>
## 2. 설정 비중

| 사례 | 입력·전제 | 기대 결과 | 결정 근거 | 상태 |
| --- | --- | --- | --- | --- |
| DPT-05-TC-09 | 나머지 조건이 유효한 설정에서 40·35·25% 입력 | 합계 100%를 충족해 비중 검증을 통과한다. | [C-Q01](DPT-05-C_PLAYER_WEIGHT_SETTINGS.md#dpt-05-c-q01) · [C-Q02](DPT-05-C_PLAYER_WEIGHT_SETTINGS.md#dpt-05-c-q02) | NOT_RUN |
| DPT-05-TC-10 | 세 업무의 비중 30·30·35% | 미배정 5%를 남긴 채 확정하거나 임의 정규화하지 않는다. | [C-Q02](DPT-05-C_PLAYER_WEIGHT_SETTINGS.md#dpt-05-c-q02) · [B-Q10](DPT-05-B_WORK_COMPOSITION.md#dpt-05-b-q10) | NOT_RUN |
| DPT-05-TC-11 | 세 업무의 비중 40·40·40% | 합계 초과로 확정을 막고 기존 유효 설정을 보존한다. | [C-Q02](DPT-05-C_PLAYER_WEIGHT_SETTINGS.md#dpt-05-c-q02) · [B-Q10](DPT-05-B_WORK_COMPOSITION.md#dpt-05-b-q10) | NOT_RUN |
| DPT-05-TC-12 | 세 업무의 비중 50·45·5% 또는 55·45·0% | 합계가 100%여도 최소 10% 미달을 차단한다. 0%를 유효 업무로 세지 않는다. | [C-Q03](DPT-05-C_PLAYER_WEIGHT_SETTINGS.md#dpt-05-c-q03) | NOT_RUN |
| DPT-05-TC-13 | 부서의 두 업무에 90·10% 입력 | 단일 업무 상한 80% 초과를 차단한다. 팀 전용 100% 예외를 부서에 적용하지 않는다. | [C-Q04](DPT-05-C_PLAYER_WEIGHT_SETTINGS.md#dpt-05-c-q04) · [D-Q08](DPT-05-D_STANDARD_AND_CUSTOM_TEAMS.md#dpt-05-d-q08) | NOT_RUN |
| DPT-05-TC-14 | 세 업무의 비중 37·33·30% | 합계가 100%여도 5%p 단위 위반을 차단한다. | [C-Q05](DPT-05-C_PLAYER_WEIGHT_SETTINGS.md#dpt-05-c-q05) | NOT_RUN |
| DPT-05-TC-15 | 세 업무 선택 후 균등 초안을 반복 생성 | 35·35·30% 등 합계와 조정 단위가 유효한 초안을 일관되게 제시하고 확인 전에는 적용하지 않는다. | [C-Q06](DPT-05-C_PLAYER_WEIGHT_SETTINGS.md#dpt-05-c-q06) | NOT_RUN |
| DPT-05-TC-16 | 비중 40·35·25%를 60·20·20%로 조정했으나 새 업무 결과가 없음 | 설정 변경으로 직접적인 DP 실적이나 신규 경영 효과를 만들지 않는다. | [C-Q09](DPT-05-C_PLAYER_WEIGHT_SETTINGS.md#dpt-05-c-q09) · [C-Q10](DPT-05-C_PLAYER_WEIGHT_SETTINGS.md#dpt-05-c-q10) | NOT_RUN |

<a id="validation-3"></a>
## 3. 하위 팀

| 사례 | 입력·전제 | 기대 결과 | 결정 근거 | 상태 |
| --- | --- | --- | --- | --- |
| DPT-05-TC-17 | 유효한 상위 부서 업무 하나를 사용자 지정 팀에서 선택 | 그 업무를 100%로 고정한다. 실제 팀의 유효 소속 조건은 별도로 판정한다. | [D-Q06](DPT-05-D_STANDARD_AND_CUSTOM_TEAMS.md#dpt-05-d-q06) · [D-Q08](DPT-05-D_STANDARD_AND_CUSTOM_TEAMS.md#dpt-05-d-q08) | NOT_RUN |
| DPT-05-TC-18 | 업무가 없는 사용자 지정 팀을 유효 구성으로 확정 시도 | 최소 1개 미충족으로 차단한다. | [D-Q06](DPT-05-D_STANDARD_AND_CUSTOM_TEAMS.md#dpt-05-d-q06) | NOT_RUN |
| DPT-05-TC-19 | 상위 부서가 5개 업무를 보유하며 확장 승인 없이 팀에 4개를 설정 | 기본 최대 3개 초과로 확정을 차단한다. 상위 부서의 유효 업무 수 제한도 적용한다. | [D-Q07](DPT-05-D_STANDARD_AND_CUSTOM_TEAMS.md#dpt-05-d-q07) | NOT_RUN |
| DPT-05-TC-20 | 상위 부서에 없는 업무 또는 부서 범위 밖 시설을 팀에 지정 | 팀의 업무·대상 선택을 차단하며 상위 부서의 권한을 늘리지 않는다. | [A-Q06](DPT-05-A_ELIGIBLE_WORK_AND_EFFECTS.md#dpt-05-a-q06) · [D-Q05](DPT-05-D_STANDARD_AND_CUSTOM_TEAMS.md#dpt-05-d-q05) · [D-Q11](DPT-05-D_STANDARD_AND_CUSTOM_TEAMS.md#dpt-05-d-q11) | NOT_RUN |
| DPT-05-TC-21 | 기존 하위 팀 아래 또 다른 정식 팀 설치 요청 | 조직 계층 위반으로 차단한다. | [D-Q01](DPT-05-D_STANDARD_AND_CUSTOM_TEAMS.md#dpt-05-d-q01) | NOT_RUN |
| DPT-05-TC-22 | 두 정비팀이 노선별 담당 범위를 나눠 서로 다른 차량을 실제 정비 | 권한과 설치 조건이 맞으면 복수 설치를 허용하고 각 독립 유효 결과를 인정한다. | [D-Q10](DPT-05-D_STANDARD_AND_CUSTOM_TEAMS.md#dpt-05-d-q10) · [D-Q11](DPT-05-D_STANDARD_AND_CUSTOM_TEAMS.md#dpt-05-d-q11) | NOT_RUN |
| DPT-05-TC-23 | 한 팀의 비중을 변경했으나 상위 부서 목표를 편집하지 않음 | 부서 목표는 그대로 유지한다. 부서 실제 수행 비중은 유효 업무시간으로 집계한다. | [D-Q08](DPT-05-D_STANDARD_AND_CUSTOM_TEAMS.md#dpt-05-d-q08) · [D-Q09](DPT-05-D_STANDARD_AND_CUSTOM_TEAMS.md#dpt-05-d-q09) · [C-Q12](DPT-05-C_PLAYER_WEIGHT_SETTINGS.md#dpt-05-c-q12) | NOT_RUN |
| DPT-05-TC-24 | 한 팀의 정비 완료를 팀과 상위 부서 양쪽에 보고 | 팀 실적과 부서 통합 기록을 연결하되 동일 업무·비용·공통 효과는 한 번만 반영한다. | [D-Q12](DPT-05-D_STANDARD_AND_CUSTOM_TEAMS.md#dpt-05-d-q12) · [F-Q04](DPT-05-F_ABUSE_AND_EXCEPTIONS.md#dpt-05-f-q04) | NOT_RUN |

<a id="validation-4"></a>
## 4. 설정 변경 및 이관

| 사례 | 입력·전제 | 기대 결과 | 결정 근거 | 상태 |
| --- | --- | --- | --- | --- |
| DPT-05-TC-25 | 업무 제거 및 비중 변경이 초안에서만 편집됨 | 현 설정·업무 배정·DP·효과에 영향이 없다. | [E-Q01](DPT-05-E_CONFIGURATION_TRANSITIONS.md#dpt-05-e-q01) · [B-Q10](DPT-05-B_WORK_COMPOSITION.md#dpt-05-b-q10) | NOT_RUN |
| DPT-05-TC-26 | 비중 변경 확정 후 기존 확정 배정과 다음 유효 배정이 순차 도달 | 기존 배정을 보존하고 다음 유효 배정 경계부터만 신규 비중을 적용한다. | [E-Q02](DPT-05-E_CONFIGURATION_TRANSITIONS.md#dpt-05-e-q02) · [E-Q03](DPT-05-E_CONFIGURATION_TRANSITIONS.md#dpt-05-e-q03) | NOT_RUN |
| DPT-05-TC-27 | 제거 대상의 진행 중 업무에 현재의 유효 권한과 승인된 완료 경로가 있음 | 승인된 완료가 가능하며 무효한 권한 또는 종료 경로로 신규 업무를 시작할 수 없다. | [E-Q04](DPT-05-E_CONFIGURATION_TRANSITIONS.md#dpt-05-e-q04) · [E-Q06](DPT-05-E_CONFIGURATION_TRANSITIONS.md#dpt-05-e-q06) | NOT_RUN |
| DPT-05-TC-28 | 대기·진행 정비 건을 적격 팀으로 책임 이전 | 동일 ID·기한·비용 및 유효 진행 이력을 보존하고 인수 조직을 기록한다. 필요 시 승인 재검사·재작업을 적용한다. | [E-Q07](DPT-05-E_CONFIGURATION_TRANSITIONS.md#dpt-05-e-q07) · [E-Q08](DPT-05-E_CONFIGURATION_TRANSITIONS.md#dpt-05-e-q08) | NOT_RUN |
| DPT-05-TC-29 | 교육관리 업무를 제거하나 교육관리 직원은 여전히 소속됨 | 직무·소속을 자동 변경하지 않고 실제 배치 가능성을 검증하며 필요한 인사는 별도 처리한다. | [E-Q09](DPT-05-E_CONFIGURATION_TRANSITIONS.md#dpt-05-e-q09) | NOT_RUN |
| DPT-05-TC-30 | 부모의 업무 제거와 영향받는 팀의 재구성 중 한 전환 조건이 무효 | 연계 일부만 적용하지 않는다. 독립 효력의 퇴사·만료는 기존 규칙으로 처리한다. | [D-Q14](DPT-05-D_STANDARD_AND_CUSTOM_TEAMS.md#dpt-05-d-q14) · [E-Q10](DPT-05-E_CONFIGURATION_TRANSITIONS.md#dpt-05-e-q10) | NOT_RUN |
| DPT-05-TC-31 | 아직 미적용인 변경 요청을 유효하게 취소 | 기존 운영 버전을 유지하며 이미 유효하게 발생한 독립 비용·이관·인사를 소급 취소하지 않는다. | [E-Q13](DPT-05-E_CONFIGURATION_TRANSITIONS.md#dpt-05-e-q13) · [E-Q14](DPT-05-E_CONFIGURATION_TRANSITIONS.md#dpt-05-e-q14) | NOT_RUN |
| DPT-05-TC-32 | 전환 경계 직전 자격 상실로 전환 조건이 깨짐 | 신규 설정을 보류하고 사유·잔여 책임을 안내한다. 기존 설정도 무효하면 승인된 제한·대행·종료를 사용한다. | [E-Q15](DPT-05-E_CONFIGURATION_TRANSITIONS.md#dpt-05-e-q15) · [E-Q16](DPT-05-E_CONFIGURATION_TRANSITIONS.md#dpt-05-e-q16) | NOT_RUN |

<a id="validation-5"></a>
## 5. 악용 방지

| 사례 | 입력·전제 | 기대 결과 | 결정 근거 | 상태 |
| --- | --- | --- | --- | --- |
| DPT-05-TC-33 | 실제 결과 없이 업무 비중을 여러 차례 변경 | 승인된 적용 경계만 사용하며 가상 실적·효과 및 횟수 자체에 대한 감점을 만들지 않는다. | [F-Q01](DPT-05-F_ABUSE_AND_EXCEPTIONS.md#dpt-05-f-q01) · [F-Q16](DPT-05-F_ABUSE_AND_EXCEPTIONS.md#dpt-05-f-q16) | NOT_RUN |
| DPT-05-TC-34 | 동일 정비 결과를 여러 팀·전달 경로로 반복 제출 | 동일 근거의 중복 효과를 차단한다. 실제 독립 기여의 기록은 보존한다. | [F-Q04](DPT-05-F_ABUSE_AND_EXCEPTIONS.md#dpt-05-f-q04) | NOT_RUN |
| DPT-05-TC-35 | 동일 원천 지원 효과를 같은 평가 시각에 타 부서에서 되돌려 보냄 | 동일 평가 재귀·중복을 막고 별도 실제 독립 결과와 승인 경로가 있는 후속 영향만 평가한다. | [F-Q05](DPT-05-F_ABUSE_AND_EXCEPTIONS.md#dpt-05-f-q05) · [A-Q05](DPT-05-A_ELIGIBLE_WORK_AND_EFFECTS.md#dpt-05-a-q05) | NOT_RUN |
| DPT-05-TC-36 | 부서에 관제 업무가 있으나 배정된 직원은 해당 자격을 상실 | 조직 구성·소속과 별개로 부적격 배정/수행을 제한한다. | [F-Q07](DPT-05-F_ABUSE_AND_EXCEPTIONS.md#dpt-05-f-q07) · [B-Q08](DPT-05-B_WORK_COMPOSITION.md#dpt-05-b-q08) | NOT_RUN |
| DPT-05-TC-37 | 정비 수행자가 다른 팀 명의로 자신의 업무를 독립 검토 | 실제 수행자·검토자 관계와 조직 분리 조건으로 위반을 차단한다. | [F-Q08](DPT-05-F_ABUSE_AND_EXCEPTIONS.md#dpt-05-f-q08) · [B-Q06](DPT-05-B_WORK_COMPOSITION.md#dpt-05-b-q06) | NOT_RUN |
| DPT-05-TC-38 | 낮은 실적 후 조직 명칭 또는 구성을 변경 | 기존 조직과 평가·실패 이력, 기존 유효 효과의 감쇠·정정 조건을 유지한다. | [F-Q09](DPT-05-F_ABUSE_AND_EXCEPTIONS.md#dpt-05-f-q09) · [E-Q12](DPT-05-E_CONFIGURATION_TRANSITIONS.md#dpt-05-e-q12) | NOT_RUN |
| DPT-05-TC-39 | 미처리 책임이 있는 조직을 해체 후 유사 조직 신설 | 기존 책임·비용은 승인된 종료·승계로 처리하고 삭제하거나 신규 조직에 DP를 자동 승계하지 않는다. | [F-Q10](DPT-05-F_ABUSE_AND_EXCEPTIONS.md#dpt-05-f-q10) · [E-Q11](DPT-05-E_CONFIGURATION_TRANSITIONS.md#dpt-05-e-q11) | NOT_RUN |
| DPT-05-TC-40 | 기한 임박 업무의 담당을 연속 이관 | 업무 ID·기존 기한·비용 및 책임 이력을 보존한다. 승인 근거가 없는 기한 연장은 없다. | [F-Q11](DPT-05-F_ABUSE_AND_EXCEPTIONS.md#dpt-05-f-q11) · [E-Q08](DPT-05-E_CONFIGURATION_TRANSITIONS.md#dpt-05-e-q08) | NOT_RUN |

<a id="validation-6"></a>
## 6. 예외 및 경계 조건

| 사례 | 입력·전제 | 기대 결과 | 결정 근거 | 상태 |
| --- | --- | --- | --- | --- |
| DPT-05-TC-41 | 보조 업무에 실제 수요가 없고 다른 허용 업무에 유효 수요가 있음 | 가상 실적 없이 미수행과 확인된 사유를 기록한다. 잔여 자원 활용 시 적격성·우선순위를 지키며 설정 비중은 유지한다. | [F-Q03](DPT-05-F_ABUSE_AND_EXCEPTIONS.md#dpt-05-f-q03) · [C-Q07](DPT-05-C_PLAYER_WEIGHT_SETTINGS.md#dpt-05-c-q07) · [C-Q08](DPT-05-C_PLAYER_WEIGHT_SETTINGS.md#dpt-05-c-q08) | NOT_RUN |
| DPT-05-TC-42 | 팀장이 공석이나 유효 소속과 특정 업무의 적격 인력은 남아 있음 | 공석만으로 폐쇄하거나 전면 중단하지 않고 기존 권한·대행·업무 제한을 구분한다. | [F-Q12](DPT-05-F_ABUSE_AND_EXCEPTIONS.md#dpt-05-f-q12) | NOT_RUN |
| DPT-05-TC-43 | 동일 효력 변동을 모두 반영 후 실제 팀의 유효 직접 소속이 0명 | 기존 자동 폐쇄 및 미인계 책임 공백 규칙을 적용한다. 겸임·지원으로 존속을 인정하지 않는다. | [F-Q12](DPT-05-F_ABUSE_AND_EXCEPTIONS.md#dpt-05-f-q12) · [D-Q06](DPT-05-D_STANDARD_AND_CUSTOM_TEAMS.md#dpt-05-d-q06) | NOT_RUN |
| DPT-05-TC-44 | 실제 정비 결과는 유효하지만 별도로 연결된 효과 경로는 무효 | 해당 효과의 신규 적용만 제한하고 유효 정비 결과와 업무 이력을 보존한다. | [F-Q13](DPT-05-F_ABUSE_AND_EXCEPTIONS.md#dpt-05-f-q13) · [A-Q04](DPT-05-A_ELIGIBLE_WORK_AND_EFFECTS.md#dpt-05-a-q04) | NOT_RUN |
| DPT-05-TC-45 | 불러온 변경 설정의 비중 합 또는 참조가 무효 | 임의 보정·신규 적용 없이 기존 유효 설정 또는 승인된 제한 상태를 사용한다. | [F-Q14](DPT-05-F_ABUSE_AND_EXCEPTIONS.md#dpt-05-f-q14) · [E-Q15](DPT-05-E_CONFIGURATION_TRANSITIONS.md#dpt-05-e-q15) | NOT_RUN |
| DPT-05-TC-46 | 이미 처리한 변경 요청을 같은 업무 이관과 함께 재접수 | 중복 적용·비용·이관 결과가 발생하지 않는다. | [F-Q15](DPT-05-F_ABUSE_AND_EXCEPTIONS.md#dpt-05-f-q15) · [E-Q14](DPT-05-E_CONFIGURATION_TRANSITIONS.md#dpt-05-e-q14) | NOT_RUN |
| DPT-05-TC-47 | 서로 상충하는 요청 중 하나가 이전 설정 버전을 기준으로 함 | 현재 버전과 전환 계획을 검증하고 오래된·상충 요청으로 유효 설정을 덮지 않는다. | [F-Q15](DPT-05-F_ABUSE_AND_EXCEPTIONS.md#dpt-05-f-q15) · [E-Q13](DPT-05-E_CONFIGURATION_TRANSITIONS.md#dpt-05-e-q13) · [E-Q15](DPT-05-E_CONFIGURATION_TRANSITIONS.md#dpt-05-e-q15) | NOT_RUN |
| DPT-05-TC-48 | 보고 기간에 유효한 실제 업무시간 기록이 없음 | 실제 수행 비중은 0%가 아닌 미산정이다. 숨은 생산성·계수로 추정하거나 자동 감점하지 않는다. | [C-Q12](DPT-05-C_PLAYER_WEIGHT_SETTINGS.md#dpt-05-c-q12) · [C-Q11](DPT-05-C_PLAYER_WEIGHT_SETTINGS.md#dpt-05-c-q11) | NOT_RUN |

Agent-ID: AGT-PLN-0025
Task-ID: PLN-071
