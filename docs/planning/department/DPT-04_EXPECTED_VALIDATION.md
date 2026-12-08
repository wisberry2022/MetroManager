# DPT-04 기대 검증

v1.0 · AGT-PLN-0022 · PLN-069 · 2026-12-08 KST

OWNER_POLICY_APPROVED / PLANNING_INTEGRATION_REVIEW_COMPLETE / IMPLEMENTATION_NOT_AUTHORIZED

[통합 명세](DPT-04_DEPARTMENT_EFFECTS.md) · [결정 색인](DPT-04_DECISION_INDEX.md) · [기대 검증](DPT-04_EXPECTED_VALIDATION.md) · [공식 티켓](../tasks/PLN-069_DPT04_DEPARTMENT_EFFECTS.md)

A~F의 설계 기대 사례는 각각 8·10·16·16·18·20건, 합계 88건이다. G의 12개는 이 사례를 교차 적용하는 검증 묶음이며 독립 테스트 수에 합산하지 않는다. 모두 `NOT_RUN`이다. 코드·Godot 로드·플레이·Windows 빌드·실제 장기 밸런스·저장 호환 검증 실행 기록이 아니다.

## A — 부서 효과의 기본 체계

| 검증 ID | 근거 | 상황 | 기대 결과 | 제품 상태 |
| --- | --- | --- | --- | --- |
| DPT-04-A-V01 | [A-Q03](DPT-04-A_FOUNDATION.md#dpt-04-a-q03) | 부서 설치 후 업무 미수행 | 신규 업무 효과 없음 | `NOT_RUN` |
| DPT-04-A-V02 | [A-Q04](DPT-04-A_FOUNDATION.md#dpt-04-a-q04) | DP +10이나 유효 결과 없음 | 회사 상태값 자동 상승 없음 | `NOT_RUN` |
| DPT-04-A-V03 | [A-Q01](DPT-04-A_FOUNDATION.md#dpt-04-a-q01) · [A-Q04](DPT-04-A_FOUNDATION.md#dpt-04-a-q04) | 같은 업무의 독립 결과 2개 | 승인 경로에 따라 개별 관리 | `NOT_RUN` |
| DPT-04-A-V04 | [A-Q03](DPT-04-A_FOUNDATION.md#dpt-04-a-q03) | 완료 전 승인된 독립 결과 성립 | 해당 결과만 인정 | `NOT_RUN` |
| DPT-04-A-V05 | [A-Q07](DPT-04-A_FOUNDATION.md#dpt-04-a-q07) | 이미 반영한 결과 재조회 | 추가 반영 없음 | `NOT_RUN` |
| DPT-04-A-V06 | [A-Q06](DPT-04-A_FOUNDATION.md#dpt-04-a-q06) · [A-Q07](DPT-04-A_FOUNDATION.md#dpt-04-a-q07) | 유효 결과가 기존 평가 주기를 기다림 | 평가 대기 유지 | `NOT_RUN` |
| DPT-04-A-V07 | [A-Q08](DPT-04-A_FOUNDATION.md#dpt-04-a-q08) | EMP와 DPT가 동일 지원을 처리 | 동일 효과 한 번만 반영 | `NOT_RUN` |
| DPT-04-A-V08 | [A-Q08](DPT-04-A_FOUNDATION.md#dpt-04-a-q08) | 미승인 독립 조직 효과 요청 | 신규 효과 미반영 | `NOT_RUN` |

## B — 회사 상태값 및 객체 운영 지표 연계

| 검증 ID | 근거 | 상황 | 기대 결과 | 제품 상태 |
| --- | --- | --- | --- | --- |
| DPT-04-B-V01 | [B-Q01](DPT-04-B_TARGET_MAPPING.md#dpt-04-b-q01) · [B-Q03](DPT-04-B_TARGET_MAPPING.md#dpt-04-b-q03) | 이름은 같지만 측정 의미가 다름 | 자동 매핑 없음 | `NOT_RUN` |
| DPT-04-B-V02 | [B-Q02](DPT-04-B_TARGET_MAPPING.md#dpt-04-b-q02) | 신규 후보의 의미가 기존 지표와 같음 | 기존 승인 지표를 먼저 검토 | `NOT_RUN` |
| DPT-04-B-V03 | [B-Q04](DPT-04-B_TARGET_MAPPING.md#dpt-04-b-q04) | 신규 회사 지표 후보 | 별도 승인 전 비활성 | `NOT_RUN` |
| DPT-04-B-V04 | [B-Q05](DPT-04-B_TARGET_MAPPING.md#dpt-04-b-q05) · [B-Q06](DPT-04-B_TARGET_MAPPING.md#dpt-04-b-q06) | 상위 지표만 지정 | 승인된 말단 경로 확인 전 보류 | `NOT_RUN` |
| DPT-04-B-V05 | [B-Q07](DPT-04-B_TARGET_MAPPING.md#dpt-04-b-q07) | 규모형 활동 범위 증가 | 평가형 점수 자동 상승 없음 | `NOT_RUN` |
| DPT-04-B-V06 | [B-Q08](DPT-04-B_TARGET_MAPPING.md#dpt-04-b-q08) | 업무 결과는 유효하나 평가 표본 부족 | 기존 미관측·보류·과거값 규칙 적용 | `NOT_RUN` |
| DPT-04-B-V07 | [B-Q09](DPT-04-B_TARGET_MAPPING.md#dpt-04-b-q09) | 실제 시설 보수 완료 | 객체 소유 시스템의 승인 경로 사용 | `NOT_RUN` |
| DPT-04-B-V08 | [B-Q10](DPT-04-B_TARGET_MAPPING.md#dpt-04-b-q10) | 보수 후 정상 운행 성과 발생 | 승인 평가 근거 충족 시 간접 영향 | `NOT_RUN` |
| DPT-04-B-V09 | [B-Q11](DPT-04-B_TARGET_MAPPING.md#dpt-04-b-q11) | 하나의 결과가 복수 지표를 설명 | 대상별 독립 조건 확인 및 중복 금지 | `NOT_RUN` |
| DPT-04-B-V10 | [B-Q12](DPT-04-B_TARGET_MAPPING.md#dpt-04-b-q12) | 대상 폐쇄 또는 지표 개편 | 원본 이력 유지, 임의 재매핑 없음 | `NOT_RUN` |

## C — 부서 유형별 효과 및 영향량

| 검증 ID | 근거 | 상황 | 기대 결과 | 제품 상태 |
| --- | --- | --- | --- | --- |
| DPT-04-C-V01 | [C-Q01](DPT-04-C_DEPARTMENT_EFFECT_PROFILES.md#dpt-04-c-q01) | 인사관리부의 실제 교육 결과 | 승인된 직원 역량 경로 사용 | `NOT_RUN` |
| DPT-04-C-V02 | [C-Q02](DPT-04-C_DEPARTMENT_EFFECT_PROFILES.md#dpt-04-c-q02) | 시설관리부의 보수 완료 | 승인된 객체 운영 경로로 반영 | `NOT_RUN` |
| DPT-04-C-V03 | [C-Q03](DPT-04-C_DEPARTMENT_EFFECT_PROFILES.md#dpt-04-c-q03) | 전산부의 장애 복구 | 실제 영향 대상의 기능을 소유 규칙에 따라 재판정 | `NOT_RUN` |
| DPT-04-C-V04 | [C-Q04](DPT-04-C_DEPARTMENT_EFFECT_PROFILES.md#dpt-04-c-q04) | 회계총무부의 회계 검토 | 재정투명성 자동 신설 없음 | `NOT_RUN` |
| DPT-04-C-V05 | [C-Q05](DPT-04-C_DEPARTMENT_EFFECT_PROFILES.md#dpt-04-c-q05) | 경영기획부의 수요분석 완료 | 실제 수요 자동 증가 없음 | `NOT_RUN` |
| DPT-04-C-V06 | [C-Q06](DPT-04-C_DEPARTMENT_EFFECT_PROFILES.md#dpt-04-c-q06) | 사업관리부의 기관 접점 | 승인된 연계 근거만 인정 | `NOT_RUN` |
| DPT-04-C-V07 | [C-Q07](DPT-04-C_DEPARTMENT_EFFECT_PROFILES.md#dpt-04-c-q07) | 건설관리부의 공정 검토 | 실제 시공 실적과 구분 | `NOT_RUN` |
| DPT-04-C-V08 | [C-Q08](DPT-04-C_DEPARTMENT_EFFECT_PROFILES.md#dpt-04-c-q08) | 철도운영부의 운행계획 수립 | 실제 운행 성과와 구분 | `NOT_RUN` |
| DPT-04-C-V09 | [C-Q09](DPT-04-C_DEPARTMENT_EFFECT_PROFILES.md#dpt-04-c-q09) | 안전관리부의 독립 검토 | 안전·자격·독립 조건 유지 | `NOT_RUN` |
| DPT-04-C-V10 | [C-Q10](DPT-04-C_DEPARTMENT_EFFECT_PROFILES.md#dpt-04-c-q10) | 홍보부의 실제 활동 | 인지도와 평판 근거 별도 평가 | `NOT_RUN` |
| DPT-04-C-V11 | [C-Q11](DPT-04-C_DEPARTMENT_EFFECT_PROFILES.md#dpt-04-c-q11) · [C-Q14](DPT-04-C_DEPARTMENT_EFFECT_PROFILES.md#dpt-04-c-q14) | 플레이어가 표준 효과 가중치 수정 요청 | 임의 수정 불가 | `NOT_RUN` |
| DPT-04-C-V12 | [C-Q13](DPT-04-C_DEPARTMENT_EFFECT_PROFILES.md#dpt-04-c-q13) | 개인 생산성이 이미 반영됨 | 동일 근거 추가 적용 없음 | `NOT_RUN` |
| DPT-04-C-V13 | [C-Q15](DPT-04-C_DEPARTMENT_EFFECT_PROFILES.md#dpt-04-c-q15) | 신규 독립 효과 프로필 누락 | 기존 업무 정상 처리, 신규 경로 보류 | `NOT_RUN` |
| DPT-04-C-V14 | [C-Q16](DPT-04-C_DEPARTMENT_EFFECT_PROFILES.md#dpt-04-c-q16) | 필수 부서 부재와 기능 공백 | 실제 결과에 따른 불이익만 반영 | `NOT_RUN` |
| DPT-04-C-V15 | [C-Q11](DPT-04-C_DEPARTMENT_EFFECT_PROFILES.md#dpt-04-c-q11) | 같은 유형을 복수 설치 | 설치 자체의 효과 없음 | `NOT_RUN` |
| DPT-04-C-V16 | [C-Q12](DPT-04-C_DEPARTMENT_EFFECT_PROFILES.md#dpt-04-c-q12) · [C-Q13](DPT-04-C_DEPARTMENT_EFFECT_PROFILES.md#dpt-04-c-q13) · [C-Q14](DPT-04-C_DEPARTMENT_EFFECT_PROFILES.md#dpt-04-c-q14) | 독립 효과 산정 조건 충족 | 승인된 산식·단위·계수 사용 | `NOT_RUN` |

## D — 복수 효과 중첩·상한·체감효과

| 검증 ID | 근거 | 상황 | 기대 결과 | 제품 상태 |
| --- | --- | --- | --- | --- |
| DPT-04-D-V01 | [D-Q01](DPT-04-D_STACKING_AND_LIMITS.md#dpt-04-d-q01) | 업무 하나에 독립 결과 2개 | 임의로 중복 제거하지 않음 | `NOT_RUN` |
| DPT-04-D-V02 | [D-Q02](DPT-04-D_STACKING_AND_LIMITS.md#dpt-04-d-q02) | 3개 부서가 장애 하나 복구 | 공통 완료 한 번, 개별 기여 보존 | `NOT_RUN` |
| DPT-04-D-V03 | [D-Q03](DPT-04-D_STACKING_AND_LIMITS.md#dpt-04-d-q03) | 동일 유형 부서를 복수 설치 | 자동 설치 보너스 없음 | `NOT_RUN` |
| DPT-04-D-V04 | [D-Q04](DPT-04-D_STACKING_AND_LIMITS.md#dpt-04-d-q04) | EMP에 이미 반영된 지원 | 같은 지원을 추가 가산하지 않음 | `NOT_RUN` |
| DPT-04-D-V05 | [D-Q05](DPT-04-D_STACKING_AND_LIMITS.md#dpt-04-d-q05) | 기존 회사 상태값 평가 | 기존 승인 산식 유지 | `NOT_RUN` |
| DPT-04-D-V06 | [D-Q06](DPT-04-D_STACKING_AND_LIMITS.md#dpt-04-d-q06) | 복수 부서가 동일 대상에 보정 제공 | 승인된 공동 상한 적용 | `NOT_RUN` |
| DPT-04-D-V07 | [D-Q07](DPT-04-D_STACKING_AND_LIMITS.md#dpt-04-d-q07) | 비대칭 양방향 한계 지정 | 각 승인 한계 적용 | `NOT_RUN` |
| DPT-04-D-V08 | [D-Q08](DPT-04-D_STACKING_AND_LIMITS.md#dpt-04-d-q08) · [D-Q09](DPT-04-D_STACKING_AND_LIMITS.md#dpt-04-d-q09) | 긍정 보정과 미해결 안전 결함 공존 | 안전 제한 유지 | `NOT_RUN` |
| DPT-04-D-V09 | [D-Q09](DPT-04-D_STACKING_AND_LIMITS.md#dpt-04-d-q09) | 신규 보정이 크지만 필수 자격 없음 | 자격 우회 불가 | `NOT_RUN` |
| DPT-04-D-V10 | [D-Q10](DPT-04-D_STACKING_AND_LIMITS.md#dpt-04-d-q10) · [D-Q11](DPT-04-D_STACKING_AND_LIMITS.md#dpt-04-d-q11) | 반복 독립 효과 누적 | 승인된 경로에서만 체감효과 적용 | `NOT_RUN` |
| DPT-04-D-V11 | [D-Q10](DPT-04-D_STACKING_AND_LIMITS.md#dpt-04-d-q10) | 실제 보수 건수 증가 | 체감효과로 실적을 줄이지 않음 | `NOT_RUN` |
| DPT-04-D-V12 | [D-Q12](DPT-04-D_STACKING_AND_LIMITS.md#dpt-04-d-q12) | 동일 부서 대량 설치 | 부서 수만으로 상한 확대 금지 | `NOT_RUN` |
| DPT-04-D-V13 | [D-Q13](DPT-04-D_STACKING_AND_LIMITS.md#dpt-04-d-q13) | 동일 시각 입력의 등록 순서 교체 | 같은 입력이면 같은 결과 | `NOT_RUN` |
| DPT-04-D-V14 | [D-Q14](DPT-04-D_STACKING_AND_LIMITS.md#dpt-04-d-q14) | 효과량 상한 초과 | 초과분 자동 이월 금지 | `NOT_RUN` |
| DPT-04-D-V15 | [D-Q05](DPT-04-D_STACKING_AND_LIMITS.md#dpt-04-d-q05) · [D-Q11](DPT-04-D_STACKING_AND_LIMITS.md#dpt-04-d-q11) | 결합 프로필 미승인 | 신규 경로 반영 보류 | `NOT_RUN` |
| DPT-04-D-V16 | [D-Q01](DPT-04-D_STACKING_AND_LIMITS.md#dpt-04-d-q01) · [D-Q13](DPT-04-D_STACKING_AND_LIMITS.md#dpt-04-d-q13) · [D-Q14](DPT-04-D_STACKING_AND_LIMITS.md#dpt-04-d-q14) | 처리 결과 재조회 | 새 효과 없음 | `NOT_RUN` |

## E — 효과 지속·감쇠·전달 지연

| 검증 ID | 근거 | 상황 | 기대 결과 | 제품 상태 |
| --- | --- | --- | --- | --- |
| DPT-04-E-V01 | [E-Q01](DPT-04-E_DURATION_AND_DECAY.md#dpt-04-e-q01) | 일회성 효과 재조회 | 추가 반영 없음 | `NOT_RUN` |
| DPT-04-E-V02 | [E-Q02](DPT-04-E_DURATION_AND_DECAY.md#dpt-04-e-q02) | 시설 보수 이후 독립 효과 만료 | 시설 상태를 임의로 되돌리지 않음 | `NOT_RUN` |
| DPT-04-E-V03 | [E-Q02](DPT-04-E_DURATION_AND_DECAY.md#dpt-04-e-q02) · [E-Q13](DPT-04-E_DURATION_AND_DECAY.md#dpt-04-e-q13) | 교육 완료 후 인사부 폐쇄 | 승인된 역량 변화와 이력 유지 | `NOT_RUN` |
| DPT-04-E-V04 | [E-Q03](DPT-04-E_DURATION_AND_DECAY.md#dpt-04-e-q03) · [E-Q04](DPT-04-E_DURATION_AND_DECAY.md#dpt-04-e-q04) | 전달 지연 미충족 | 적용 대기 | `NOT_RUN` |
| DPT-04-E-V05 | [E-Q05](DPT-04-E_DURATION_AND_DECAY.md#dpt-04-e-q05) · [E-Q06](DPT-04-E_DURATION_AND_DECAY.md#dpt-04-e-q06) | 적용 가능 시각과 평가 시각 불일치 | 대상 주기를 그대로 적용 | `NOT_RUN` |
| DPT-04-E-V06 | [E-Q07](DPT-04-E_DURATION_AND_DECAY.md#dpt-04-e-q07) | 정확히 종료 시각에 신규 지속 효과 확인 | 기본 활성 구간에서 제외, 기존 대상 경계 우선 | `NOT_RUN` |
| DPT-04-E-V07 | [E-Q08](DPT-04-E_DURATION_AND_DECAY.md#dpt-04-e-q08) | 승인된 선형 감쇠 구간 종료 | 해당 경로 잔존량 0 | `NOT_RUN` |
| DPT-04-E-V08 | [E-Q09](DPT-04-E_DURATION_AND_DECAY.md#dpt-04-e-q09) | 지수 감쇠 종료 임계값 도달 | 내부값으로 승인 종료 조건 적용 | `NOT_RUN` |
| DPT-04-E-V09 | [E-Q10](DPT-04-E_DURATION_AND_DECAY.md#dpt-04-e-q10) | 발생 시점이 다른 효과 중첩 | 개별 잔존량을 계산한 뒤 승인 결합 적용 | `NOT_RUN` |
| DPT-04-E-V10 | [E-Q11](DPT-04-E_DURATION_AND_DECAY.md#dpt-04-e-q11) | 새로 성립한 반복 업무 | 승인된 대체·중첩·기간 갱신 적용 | `NOT_RUN` |
| DPT-04-E-V11 | [E-Q11](DPT-04-E_DURATION_AND_DECAY.md#dpt-04-e-q11) | 동일 결과 재전송 | 기간 자동 갱신 없음 | `NOT_RUN` |
| DPT-04-E-V12 | [E-Q12](DPT-04-E_DURATION_AND_DECAY.md#dpt-04-e-q12) | 지원 유지 조건 상실 | 효력 시점부터 이후 효과 재판정 | `NOT_RUN` |
| DPT-04-E-V13 | [E-Q13](DPT-04-E_DURATION_AND_DECAY.md#dpt-04-e-q13) | 원천 부서 폐쇄 | 과거 결과 유지, 이후 지속은 프로필로 판정 | `NOT_RUN` |
| DPT-04-E-V14 | [E-Q14](DPT-04-E_DURATION_AND_DECAY.md#dpt-04-e-q14) | 전달 대기 중 대상 객체 폐쇄 | 이력 보존, 임의 재매핑 금지 | `NOT_RUN` |
| DPT-04-E-V15 | [E-Q15](DPT-04-E_DURATION_AND_DECAY.md#dpt-04-e-q15) | 게임 일시정지 | 시간 경과만으로 인한 감쇠 없음 | `NOT_RUN` |
| DPT-04-E-V16 | [E-Q15](DPT-04-E_DURATION_AND_DECAY.md#dpt-04-e-q15) | 같은 게임시간·사건을 다른 배속으로 처리 | 잔존량과 결과 동일 | `NOT_RUN` |
| DPT-04-E-V17 | [E-Q15](DPT-04-E_DURATION_AND_DECAY.md#dpt-04-e-q15) · [E-Q16](DPT-04-E_DURATION_AND_DECAY.md#dpt-04-e-q16) | 효과 반영 후 저장·로드 | 중복 생성과 기간 초기화 없음 | `NOT_RUN` |
| DPT-04-E-V18 | [E-Q16](DPT-04-E_DURATION_AND_DECAY.md#dpt-04-e-q16) | 과거 효과 근거 오류 확인 | 원본 유지, 확인된 오류는 승인 경로로 정정 | `NOT_RUN` |

## F — 부서 간 상호 영향 및 순환 안정성

| 검증 ID | 근거 | 상황 | 기대 결과 | 제품 상태 |
| --- | --- | --- | --- | --- |
| DPT-04-F-V01 | [F-Q01](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q01) | 조직 설치만 완료 | 부서 간 신규 효과 없음 | `NOT_RUN` |
| DPT-04-F-V02 | [F-Q02](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q02) | 기존 EMP 지원 효과 발생 | 기존 수치·상한 유지 | `NOT_RUN` |
| DPT-04-F-V03 | [F-Q03](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q03) | 부서 DP 직접 전달 요청 | 다른 부서 DP에 직접 가산하지 않음 | `NOT_RUN` |
| DPT-04-F-V04 | [F-Q04](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q04) | 의존성이 없는 업무 | 지원 효과 제외 | `NOT_RUN` |
| DPT-04-F-V05 | [F-Q05](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q05) | 독립된 유효 결과가 연속으로 성립 | 승인 경로에서 연쇄 영향 인정 | `NOT_RUN` |
| DPT-04-F-V06 | [F-Q05](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q05) · [F-Q06](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q06) | 효과 단순 수신 | 신규 업무 결과로 인정하지 않음 | `NOT_RUN` |
| DPT-04-F-V07 | [F-Q06](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q06) · [F-Q07](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q07) | 동일 원천 효과가 원래 부서에 반환 | 재귀적 재적용 없음 | `NOT_RUN` |
| DPT-04-F-V08 | [F-Q07](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q07) | 새 독립 결과가 기존 원천에 영향 | 승인 조건 충족 시 인정 | `NOT_RUN` |
| DPT-04-F-V09 | [F-Q08](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q08) | 기능 공백으로 의존 업무 지연 | 실제 지연 인정, 동일 손실 중복 없음 | `NOT_RUN` |
| DPT-04-F-V10 | [F-Q11](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q11) | 같은 원천이 여러 경로로 도달 | 동일 효과 한 번, 독립 효과만 결합 | `NOT_RUN` |
| DPT-04-F-V11 | [F-Q09](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q09) · [F-Q15](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q15) | 순환 자동 경로 미승인 | 신규 경로 보류, 기존 업무 유지 | `NOT_RUN` |
| DPT-04-F-V12 | [F-Q10](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q10) | 장기 누적 증폭이 나타나는 설정 | 전체 순환 안정성 검토 대상 | `NOT_RUN` |
| DPT-04-F-V13 | [F-Q10](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q10) · [F-Q16](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q16) | 효과가 상한 안에서 반복 진동 | 범위만으로 안정성 통과 처리 금지 | `NOT_RUN` |
| DPT-04-F-V14 | [F-Q12](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q12) | 새로운 원천 활동 중단 | 승인된 지속·감쇠·종료 조건 적용 | `NOT_RUN` |
| DPT-04-F-V15 | [F-Q12](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q12) | 실제 기능 복구·적격 인력 확보 | 이후 수행 가능성을 재판정 | `NOT_RUN` |
| DPT-04-F-V16 | [F-Q13](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q13) | 동일 평가 때 부서 평가 순서를 바꿈 | 유효 입력이 같으면 같은 결과 | `NOT_RUN` |
| DPT-04-F-V17 | [F-Q14](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q14) | 대상별 평가 주기가 다름 | 기존 대상별 주기·지연 유지 | `NOT_RUN` |
| DPT-04-F-V18 | [F-Q15](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q15) | 신규 효과 경로 중복 | 해당 경로만 제한하고 이력 보존 | `NOT_RUN` |
| DPT-04-F-V19 | [F-Q16](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q16) | 장기 진행 중 배속 변경 | 동일 시각·사건 조건에서 일관된 결과 | `NOT_RUN` |
| DPT-04-F-V20 | [F-Q13](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q13) · [F-Q16](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q16) | 순환 영향 중 저장·로드 | 중복 생성 및 임의 재계산 없음 | `NOT_RUN` |

## G — 통합 정합성 검토

| 검증 ID | 근거 | 상황 | 기대 결과 | 제품 상태 |
| --- | --- | --- | --- | --- |
| DPT-04-G-V01 | [A-Q03](DPT-04-A_FOUNDATION.md#dpt-04-a-q03) · [D-Q03](DPT-04-D_STACKING_AND_LIMITS.md#dpt-04-d-q03) · [F-Q01](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q01) | 필수 부서 설치 후 실제 업무 없음 | 신규 효과 없음 | `NOT_RUN` |
| DPT-04-G-V02 | [A-Q04](DPT-04-A_FOUNDATION.md#dpt-04-a-q04) · [C-Q13](DPT-04-C_DEPARTMENT_EFFECT_PROFILES.md#dpt-04-c-q13) · [C-Q16](DPT-04-C_DEPARTMENT_EFFECT_PROFILES.md#dpt-04-c-q16) · [F-Q03](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q03) | 높은 DP와 낮은 실제 성과가 동시에 관측됨 | 효과는 승인 경로의 실제 결과로 판정 | `NOT_RUN` |
| DPT-04-G-V03 | [A-Q01](DPT-04-A_FOUNDATION.md#dpt-04-a-q01) · [D-Q01](DPT-04-D_STACKING_AND_LIMITS.md#dpt-04-d-q01) · [D-Q02](DPT-04-D_STACKING_AND_LIMITS.md#dpt-04-d-q02) · [F-Q11](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q11) | 복수 부서가 공동 장애를 복구 | 공통 결과 한 번, 개별 기여 보존 | `NOT_RUN` |
| DPT-04-G-V04 | [B-Q05](DPT-04-B_TARGET_MAPPING.md#dpt-04-b-q05) · [B-Q09](DPT-04-B_TARGET_MAPPING.md#dpt-04-b-q09) · [B-Q10](DPT-04-B_TARGET_MAPPING.md#dpt-04-b-q10) · [C-Q02](DPT-04-C_DEPARTMENT_EFFECT_PROFILES.md#dpt-04-c-q02) | 실제 보수 후 정상 운행 성과 | 객체 처리와 운행 평가를 구분하고 승인 간접 경로만 사용 | `NOT_RUN` |
| DPT-04-G-V05 | [D-Q05](DPT-04-D_STACKING_AND_LIMITS.md#dpt-04-d-q05) · [D-Q06](DPT-04-D_STACKING_AND_LIMITS.md#dpt-04-d-q06) · [E-Q07](DPT-04-E_DURATION_AND_DECAY.md#dpt-04-e-q07) · [E-Q10](DPT-04-E_DURATION_AND_DECAY.md#dpt-04-e-q10) | 서로 다른 시작 시각의 지속 효과가 중첩 | 현재 유효한 개별 잔존량만 결합·제한 | `NOT_RUN` |
| DPT-04-G-V06 | [C-Q09](DPT-04-C_DEPARTMENT_EFFECT_PROFILES.md#dpt-04-c-q09) · [D-Q08](DPT-04-D_STACKING_AND_LIMITS.md#dpt-04-d-q08) · [D-Q09](DPT-04-D_STACKING_AND_LIMITS.md#dpt-04-d-q09) | 긍정 보정과 미해결 안전 결함 공존 | 보정과 별도로 안전 제한 유지 | `NOT_RUN` |
| DPT-04-G-V07 | [B-Q12](DPT-04-B_TARGET_MAPPING.md#dpt-04-b-q12) · [E-Q13](DPT-04-E_DURATION_AND_DECAY.md#dpt-04-e-q13) · [E-Q14](DPT-04-E_DURATION_AND_DECAY.md#dpt-04-e-q14) | 전달 대기 중 폐쇄하고 같은 이름으로 재설치 | 원본 보존, 신규 조직으로 자동 이전·재생성 없음 | `NOT_RUN` |
| DPT-04-G-V08 | [D-Q01](DPT-04-D_STACKING_AND_LIMITS.md#dpt-04-d-q01) · [F-Q06](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q06) · [F-Q07](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q07) · [F-Q11](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q11) | 같은 원천이 다중 경로·순환을 거쳐 도달 | 중복·재귀 적용 없음 | `NOT_RUN` |
| DPT-04-G-V09 | [F-Q05](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q05) · [F-Q07](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q07) · [F-Q13](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q13) | 지원 후 독립 업무가 성립해 원천 부서가 수혜 | 기존 지원과 분리된 승인 효과만 다음 유효 평가에서 처리 | `NOT_RUN` |
| DPT-04-G-V10 | [C-Q16](DPT-04-C_DEPARTMENT_EFFECT_PROFILES.md#dpt-04-c-q16) · [F-Q08](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q08) · [F-Q12](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q12) | 실제 장애·지연 후 허용된 복구 | 과거 손실을 유지하고 이후 기능만 재판정 | `NOT_RUN` |
| DPT-04-G-V11 | [D-Q13](DPT-04-D_STACKING_AND_LIMITS.md#dpt-04-d-q13) · [E-Q15](DPT-04-E_DURATION_AND_DECAY.md#dpt-04-e-q15) · [F-Q13](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q13) · [F-Q16](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q16) | 평가 처리 순서·배속·저장 방식의 변경 | 같은 유효 입력·게임시간·사건 순서에 같은 결과 | `NOT_RUN` |
| DPT-04-G-V12 | [A-Q07](DPT-04-A_FOUNDATION.md#dpt-04-a-q07) · [E-Q16](DPT-04-E_DURATION_AND_DECAY.md#dpt-04-e-q16) · [F-Q15](DPT-04-F_INTERDEPARTMENT_EFFECTS.md#dpt-04-f-q15) | 확정 후 효과 근거 오류 또는 처리 기록 누락 발견 | 원본 보존, 확인된 누락·오류만 승인 경로로 처리 | `NOT_RUN` |

Agent-ID: AGT-PLN-0022
Task-ID: PLN-069
