# DPT-02 — 기대 검증 사례

v1.0 · AGT-PLN-0019 · PLN-066 · 2026-12-07 KST

기획 단계의 수용 기대 사례 60건이며 실행 0건이다. 모든 사례는 별도 활성화가 승인된 POST-MVP 환경을 가정하며, 인원·시간·비용 등의 예시값은 승인 설정값이 아니다. [통합 검토](DPT-02-G_INTEGRATION_REVIEW.md) · [결정 색인](DPT-02_DECISION_INDEX.md)

## DPT-02-A

| 기대 사례 ID | 정책 | 조건 | 기대 결과 | 실행 상태 |
| --- | --- | --- | --- | --- |
| DPT-02-TC-A-01 | [A-Q01](DPT-02-A_MANAGEMENT_APPOINTMENTS.md#dpt-02-a-q01) | 유효 주 소속 직원이 임명 적격성과 시간을 충족 | 한 명의 정식 관리직책으로 임명되며 권한은 별도 확인 | NOT_RUN |
| DPT-02-TC-A-02 | [A-Q01](DPT-02-A_MANAGEMENT_APPOINTMENTS.md#dpt-02-a-q01) | 다른 부서 직원에 적격 겸임을 명시적으로 승인 | 겸임 임명 가능, 대상의 주 소속·정원·존속 인원 증가 없음 | NOT_RUN |
| DPT-02-TC-A-03 | [A-Q01](DPT-02-A_MANAGEMENT_APPOINTMENTS.md#dpt-02-a-q01) | 이미 정식 부서장이 유효한 같은 부서에 별도 정식 부서장 임명 | 동일 직책의 두 번째 정식 임명 불성립 | NOT_RUN |
| DPT-02-TC-A-04 | [A-Q02](DPT-02-A_MANAGEMENT_APPOINTMENTS.md#dpt-02-a-q02) | 예정 휴직 및 적격 대행 사전 지정 | 시작 시점 전 미발효, 조건 충족 후 기간·범위 안에서만 발효 | NOT_RUN |
| DPT-02-TC-A-05 | [A-Q02](DPT-02-A_MANAGEMENT_APPOINTMENTS.md#dpt-02-a-q02) | 대행 효력 전 예정 휴직 취소 | 대행권 미발효, 기존 권한은 유효 상태에 따름 | NOT_RUN |
| DPT-02-TC-A-06 | [A-Q02](DPT-02-A_MANAGEMENT_APPOINTMENTS.md#dpt-02-a-q02) | 휴직 시작과 대행자 필수 자격 만료가 같은 시각 | 대행권 미발효, 대체 경로가 없으면 관리 업무 공백 | NOT_RUN |
| DPT-02-TC-A-07 | [A-Q03](DPT-02-A_MANAGEMENT_APPOINTMENTS.md#dpt-02-a-q03) | 권한 템플릿 불러오기 후 확정하지 않음 | 템플릿만으로 승인·배정 권한 미발효 | NOT_RUN |
| DPT-02-TC-A-08 | [A-Q02](DPT-02-A_MANAGEMENT_APPOINTMENTS.md#dpt-02-a-q02) · [A-Q03](DPT-02-A_MANAGEMENT_APPOINTMENTS.md#dpt-02-a-q03) | 유효한 대행 종료 시 종속 권한과 별도 독립 권한 보유 | 종속 권한 종료, 독립 권한은 자체 유효성을 별도 확인 | NOT_RUN |

## DPT-02-B

| 기대 사례 ID | 정책 | 조건 | 기대 결과 | 실행 상태 |
| --- | --- | --- | --- | --- |
| DPT-02-TC-B-01 | [B-Q01](DPT-02-B_SUBTEAM_LIFECYCLE.md#dpt-02-b-q01) | 상위 부서에 유효한 표준 팀 선택 및 팀 소속 조건 성립 | 실제 팀을 구성할 수 있고 자동으로 신규 권한·성과를 얻지 않음 | NOT_RUN |
| DPT-02-TC-B-02 | [B-Q01](DPT-02-B_SUBTEAM_LIFECYCLE.md#dpt-02-b-q01) · [B-Q02](DPT-02-B_SUBTEAM_LIFECYCLE.md#dpt-02-b-q02) | 허용 범위 내의 사용자 지정 팀을 생성 | 명칭과 유효 업무 범위를 설정하되 새 직무·자격·효과를 생성하지 않음 | NOT_RUN |
| DPT-02-TC-B-03 | [B-Q02](DPT-02-B_SUBTEAM_LIFECYCLE.md#dpt-02-b-q02) | 팀에 상위 부서 책임 바깥의 업무 영역 지정 시도 | 초과 범위 지정 불가 | NOT_RUN |
| DPT-02-TC-B-04 | [B-Q01](DPT-02-B_SUBTEAM_LIFECYCLE.md#dpt-02-b-q01) | 팀 아래에 별도의 정식 팀 생성 시도 | 정식 하위 팀의 중첩 설치 불가 | NOT_RUN |
| DPT-02-TC-B-05 | [B-Q03](DPT-02-B_SUBTEAM_LIFECYCLE.md#dpt-02-b-q03) | 마지막 유효 소속 직원이 이탈하고 최종 유효 소속 0명 | 팀 자동 폐쇄, 상위 부서 존속은 별도 판단 | NOT_RUN |
| DPT-02-TC-B-06 | [B-Q03](DPT-02-B_SUBTEAM_LIFECYCLE.md#dpt-02-b-q03) | 마지막 직원 이탈과 유효한 신규 배치가 동일 효력 시각 | 최종 인원이 1명이면 폐쇄하지 않음 | NOT_RUN |
| DPT-02-TC-B-07 | [B-Q04](DPT-02-B_SUBTEAM_LIFECYCLE.md#dpt-02-b-q04) | 유효 팀 소속은 남고 정식 팀장만 공석 | 팀 존속, 상위 부서장은 실제 권한·시간 범위에서만 수행 | NOT_RUN |
| DPT-02-TC-B-08 | [B-Q05](DPT-02-B_SUBTEAM_LIFECYCLE.md#dpt-02-b-q05) | 부서에 팀을 추가했지만 일부 직원은 직속 유지 | 직속 직원의 주 소속 유지, 팀 강제 배정이나 중복 계상 없음 | NOT_RUN |
| DPT-02-TC-B-09 | [B-Q06](DPT-02-B_SUBTEAM_LIFECYCLE.md#dpt-02-b-q06) · [B-Q07](DPT-02-B_SUBTEAM_LIFECYCLE.md#dpt-02-b-q07) | 적격 인계 및 소속·권한 변경이 포함된 팀 통합·분리 | 유효한 연계 변경을 함께 적용, 진행 업무 ID·비용·기한·이력 보존 | NOT_RUN |
| DPT-02-TC-B-10 | [B-Q08](DPT-02-B_SUBTEAM_LIFECYCLE.md#dpt-02-b-q08) | 팀별 서로 다른 완료 업무 60건·25건과 부서 직속 15건 | 부서 총계 100건, 팀 집계 재합산 없음 | NOT_RUN |

## DPT-02-C

| 기대 사례 ID | 정책 | 조건 | 기대 결과 | 실행 상태 |
| --- | --- | --- | --- | --- |
| DPT-02-TC-C-01 | [C-Q01](DPT-02-C_REPORTING_AND_AUTHORITY.md#dpt-02-c-q01) | 시설부 직원이 타 부서 프로젝트에 유효하게 지원 | 조직 보고와 업무 보고를 구분, 소속·권한 자동 변경 없음 | NOT_RUN |
| DPT-02-TC-C-02 | [C-Q02](DPT-02-C_REPORTING_AND_AUTHORITY.md#dpt-02-c-q02) | CEO가 적격성 또는 독립 검토 조건을 충족하지 못한 배정을 직접 시도 | CEO 권한만으로 조건을 우회하지 못함 | NOT_RUN |
| DPT-02-TC-C-03 | [C-Q03](DPT-02-C_REPORTING_AND_AUTHORITY.md#dpt-02-c-q03) | 관리자가 행위별 승인된 자율 범위 안팎의 결정을 시도 | 범위 내에서만 처리, 범위 밖은 유효한 별도 경로 필요 | NOT_RUN |
| DPT-02-TC-C-04 | [C-Q03](DPT-02-C_REPORTING_AND_AUTHORITY.md#dpt-02-c-q03) | 재위임이 명시되지 않은 관리 권한을 다시 위임 | 재위임 불성립 | NOT_RUN |
| DPT-02-TC-C-05 | [C-Q04](DPT-02-C_REPORTING_AND_AUTHORITY.md#dpt-02-c-q04) | 부서 일상 결과 집계에 대응 필요 예외가 존재 | 요약 및 예외를 구분하고 원본·미해결 기록을 보존 | NOT_RUN |
| DPT-02-TC-C-06 | [C-Q05](DPT-02-C_REPORTING_AND_AUTHORITY.md#dpt-02-c-q05) | 일상 결재와 독립 필수 검토가 있는 업무가 각각 발생 | 필요 경로만 사용하되 독립 필수 단계는 생략하지 않음 | NOT_RUN |
| DPT-02-TC-C-07 | [C-Q06](DPT-02-C_REPORTING_AND_AUTHORITY.md#dpt-02-c-q06) | 유효 안전 업무를 수행 중인 직원에게 상충 신규 배정 요청 | 기존 안전 업무 보존, 신규 충돌 배정 보류 및 유효 조정권자 확인 | NOT_RUN |
| DPT-02-TC-C-08 | [C-Q07](DPT-02-C_REPORTING_AND_AUTHORITY.md#dpt-02-c-q07) | 담당 상급자 부재 시 사전 지정한 유효 대행 경로 존재 | 대체 경로를 적용, 적격 대체가 없으면 자동 권한 부여 없이 대기 | NOT_RUN |
| DPT-02-TC-C-09 | [C-Q08](DPT-02-C_REPORTING_AND_AUTHORITY.md#dpt-02-c-q08) | 팀 통합 당시 대기 승인과 과거 완료 승인 존재 | 대기 승인과 열람·권한은 재검증, 완료 승인과 당시 기록 보존 | NOT_RUN |

## DPT-02-D

| 기대 사례 ID | 정책 | 조건 | 기대 결과 | 실행 상태 |
| --- | --- | --- | --- | --- |
| DPT-02-TC-D-01 | [D-Q01](DPT-02-D_STAFFING_CAPACITY.md#dpt-02-d-q01) | 부서 정원만 20석에서 30석으로 승인 | 실제 현원·고용·급여·업무 능력 자동 증가 없음 | NOT_RUN |
| DPT-02-TC-D-02 | [D-Q02](DPT-02-D_STAFFING_CAPACITY.md#dpt-02-d-q02) | 직무 지정 자리와 미지정 예비 정원을 함께 계획 | 총정원 안에서 구분하며 복수 직무로 동일 직원과 자리 중복 계상 없음 | NOT_RUN |
| DPT-02-TC-D-03 | [D-Q03](DPT-02-D_STAFFING_CAPACITY.md#dpt-02-d-q03) | 동일 직위에 유효 채용 수락 예약이 둘 이상 시도됨 | 한 개의 유효 예약만 인정, 효력 때 자리·정원·기타 조건 재검증 | NOT_RUN |
| DPT-02-TC-D-04 | [D-Q04](DPT-02-D_STAFFING_CAPACITY.md#dpt-02-d-q04) | 20석 부서에 팀 배분을 12석과 9석으로 설정 | 정원 배분 확정 불가, 미배분 운영 가능 | NOT_RUN |
| DPT-02-TC-D-05 | [D-Q05](DPT-02-D_STAFFING_CAPACITY.md#dpt-02-d-q05) | 현재 정원 20석에 미래 40석 증원 계획 | 효력 전 20석 유지, 예정 증원만으로 현재 자리 점유·예약 없음 | NOT_RUN |
| DPT-02-TC-D-06 | [D-Q06](DPT-02-D_STAFFING_CAPACITY.md#dpt-02-d-q06) | 현원 18명·유효 예약 2석에서 정원을 12석으로 명시 축소 | 기존 직원·유효 예약 유지, 초과 8석, 자동 해고·급여 삭감·예약 취소 없음 | NOT_RUN |
| DPT-02-TC-D-07 | [D-Q06](DPT-02-D_STAFFING_CAPACITY.md#dpt-02-d-q06) | 위 축소 전 채용 예약 1석을 동일 자리 입사로 전환, 다른 필수조건 충족 | 현원 19명·예약 1석, 총점유 20석 유지, 정원 초과만으로 전환 차단하지 않음 | NOT_RUN |
| DPT-02-TC-D-08 | [D-Q06](DPT-02-D_STAFFING_CAPACITY.md#dpt-02-d-q06) | 정원 초과 중 신규 점유 예약 또는 전입 시도 | 새 점유를 제한하고 기존 유효 점유를 임의로 취소하지 않음 | NOT_RUN |
| DPT-02-TC-D-09 | [D-Q08](DPT-02-D_STAFFING_CAPACITY.md#dpt-02-d-q08) | 인건비가 부족할 수 있는 미래 계획 정원을 설정 | 비용 예상·부족 안내와 계획 정원을 구분하고 채용은 EMP 조건을 검증 | NOT_RUN |
| DPT-02-TC-D-10 | [D-Q09](DPT-02-D_STAFFING_CAPACITY.md#dpt-02-d-q09) | 유효 주 소속의 휴직자와 외부 부서 겸임 지원자가 있는 부서 | 휴직자는 현원·정원 점유에 포함하되 가용은 별도, 타 부서 겸임자는 정원·존속 제외 | NOT_RUN |
| DPT-02-TC-D-11 | [D-Q10](DPT-02-D_STAFFING_CAPACITY.md#dpt-02-d-q10) | 예정된 정원 변경의 실제 효력이 지연됨 | 예정 및 실제 시점·전후 값·처리 이력을 구분하고 이전 기록 보존 | NOT_RUN |

## DPT-02-E

| 기대 사례 ID | 정책 | 조건 | 기대 결과 | 실행 상태 |
| --- | --- | --- | --- | --- |
| DPT-02-TC-E-01 | [E-Q01](DPT-02-E_ASSIGNMENT_AND_CONCURRENCY.md#dpt-02-e-q01) | 비공개 능력치만 다르고 확인 가능한 조건은 같은 후보들 | 비공개 정보로 차등 추천하지 않으며 자동 배치 없음 | NOT_RUN |
| DPT-02-TC-E-02 | [E-Q02](DPT-02-E_ASSIGNMENT_AND_CONCURRENCY.md#dpt-02-e-q02) | 전문 자격 없는 직원이 허용된 교육 자리와 전문 업무에 각각 배정 시도 | 교육·보조는 자체 조건 및 감독 충족 시 허용, 전문 업무 필수 자격은 완화하지 않음 | NOT_RUN |
| DPT-02-TC-E-03 | [E-Q03](DPT-02-E_ASSIGNMENT_AND_CONCURRENCY.md#dpt-02-e-q03) | 타 부서의 단일 업무를 유효하게 지원 | 지원 배정만 성립하며 겸임이나 주 소속 추가 없음 | NOT_RUN |
| DPT-02-TC-E-04 | [E-Q04](DPT-02-E_ASSIGNMENT_AND_CONCURRENCY.md#dpt-02-e-q04) | 겸임 수가 적어도 실제 가용시간이 부족한 직원 | 일반 고정 개수 대신 실제 조건으로 제한 | NOT_RUN |
| DPT-02-TC-E-05 | [E-Q05](DPT-02-E_ASSIGNMENT_AND_CONCURRENCY.md#dpt-02-e-q05) | 주 소속·겸임·JOB-19 계획 합계가 실제 가용시간을 초과 | 계획과 실제 구분, 초과를 실제 근무·성과·자동 초과근무로 인정하지 않음 | NOT_RUN |
| DPT-02-TC-E-06 | [E-Q06](DPT-02-E_ASSIGNMENT_AND_CONCURRENCY.md#dpt-02-e-q06) | 기술검토용 겸임에 자료 열람과 검토만 부여 | 대상과 범위 내에서만 권한 유효, 타 부서 인사·예산 권한 미부여 | NOT_RUN |
| DPT-02-TC-E-07 | [E-Q07](DPT-02-E_ASSIGNMENT_AND_CONCURRENCY.md#dpt-02-e-q07) | 한 직원의 급여를 두 부서의 업무에 귀속 | 급여는 기존 EMP 기준으로 지급, 부서 귀속으로 회사 총비용 중복 증가 없음 | NOT_RUN |
| DPT-02-TC-E-08 | [E-Q08](DPT-02-E_ASSIGNMENT_AND_CONCURRENCY.md#dpt-02-e-q08) | 지속형 겸임의 필수 조건을 상실 | 유효성 재검증, 지속형이라는 이유로 권한이나 수행 조건을 유지하지 않음 | NOT_RUN |
| DPT-02-TC-E-09 | [E-Q09](DPT-02-E_ASSIGNMENT_AND_CONCURRENCY.md#dpt-02-e-q09) | 겸임 종료 시 유효 후속 담당자가 없고 기존 작업이 진행 중 | 종속 권한 종료 및 책임 공백 기록, 진행률·기록 유지, 종료 효력 연장 없음 | NOT_RUN |
| DPT-02-TC-E-10 | [E-Q10](DPT-02-E_ASSIGNMENT_AND_CONCURRENCY.md#dpt-02-e-q10) | 4시간 지원 요청에 적격 잔여 3시간만 확인 | 업무 분할 가능하고 권한자가 승인하는 경우에만 최대 3시간 범위에서 부분 배정 | NOT_RUN |

## DPT-02-F

| 기대 사례 ID | 정책 | 조건 | 기대 결과 | 실행 상태 |
| --- | --- | --- | --- | --- |
| DPT-02-TC-F-01 | [F-Q01](DPT-02-F_TRANSFERS_AND_CONFLICTS.md#dpt-02-f-q01) | 효력 전 승인된 미래 전입과 관련 직책 변경 | 기존 유효 주 소속 및 권한 유지, 실제 효력에서 재검증 | NOT_RUN |
| DPT-02-TC-F-02 | [F-Q02](DPT-02-F_TRANSFERS_AND_CONFLICTS.md#dpt-02-f-q02) | 마지막 유효 주 소속 직원을 전출시키는 계획 | 조건부 자동 폐쇄 영향과 공백을 안내, 경고 자체는 실제 효력 아님 | NOT_RUN |
| DPT-02-TC-F-03 | [F-Q03](DPT-02-F_TRANSFERS_AND_CONFLICTS.md#dpt-02-f-q03) | 기존 채용 예약이 있는 직위에 내부 발령 예약 신청 | 중복 예약 불가, 예약은 대상의 신규 현원·존속 인원이 아님 | NOT_RUN |
| DPT-02-TC-F-04 | [F-Q03](DPT-02-F_TRANSFERS_AND_CONFLICTS.md#dpt-02-f-q03) · [F-Q09](DPT-02-F_TRANSFERS_AND_CONFLICTS.md#dpt-02-f-q09) | 정원 축소 뒤 내부 전입 예약이 효력 시 정원 조건 미충족 | 채용 보호 예외 미확대, 보류 또는 실패, 기존 유효 소속 유지 | NOT_RUN |
| DPT-02-TC-F-05 | [F-Q04](DPT-02-F_TRANSFERS_AND_CONFLICTS.md#dpt-02-f-q04) | 이동으로 강제 안전 조건만 또는 일반 업무의 인력만 부족한 두 경우 | 강제 위반 발령 제한, 일반 부족은 경고 후 권한자 판단 | NOT_RUN |
| DPT-02-TC-F-06 | [F-Q05](DPT-02-F_TRANSFERS_AND_CONFLICTS.md#dpt-02-f-q05) | 존속하는 기존 부서의 관리직책을 전입과 함께 겸임으로 전환 | 명시 승인 및 적격·권한·시간 충족 때만 유지, 폐쇄 시 불가 | NOT_RUN |
| DPT-02-TC-F-07 | [F-Q06](DPT-02-F_TRANSFERS_AND_CONFLICTS.md#dpt-02-f-q06) | 진행률 80% 업무의 담당자가 부서 이동하여 적격 후임에게 인계 | 업무 ID·진행률·비용·기한 보존, 담당과 주관 책임을 별도 확인 | NOT_RUN |
| DPT-02-TC-F-08 | [F-Q07](DPT-02-F_TRANSFERS_AND_CONFLICTS.md#dpt-02-f-q07) | 부서장이 다른 부서 직원의 전입을 요청만 함 | 유효 인사 승인·효력 전에는 소속이 바뀌지 않음 | NOT_RUN |
| DPT-02-TC-F-09 | [F-Q08](DPT-02-F_TRANSFERS_AND_CONFLICTS.md#dpt-02-f-q08) | 두 부서가 각각 10/10이며 양쪽 적격 직원의 맞교환을 명시적으로 연계 | 동시에 유효하다면 최종 현원 10/10씩 유지, 한쪽 필수 실패면 교환 전체 미적용 | NOT_RUN |
| DPT-02-TC-F-10 | [F-Q08](DPT-02-F_TRANSFERS_AND_CONFLICTS.md#dpt-02-f-q08) · [F-Q09](DPT-02-F_TRANSFERS_AND_CONFLICTS.md#dpt-02-f-q09) | 연계 발령의 한쪽 조건 실패 및 독립적으로 확정된 퇴사 | 연계만 보류 또는 실패, 독립 퇴사 발효 및 최종 존속 재판정 | NOT_RUN |
| DPT-02-TC-F-11 | [F-Q11](DPT-02-F_TRANSFERS_AND_CONFLICTS.md#dpt-02-f-q11) | 정비 수행자가 안전 부서로 이동한 뒤 자신의 작업에 독립 검토자로 지정 | 동일인 독립 검토 불가, 다른 적격 검토 경로 확인 | NOT_RUN |
| DPT-02-TC-F-12 | [F-Q10](DPT-02-F_TRANSFERS_AND_CONFLICTS.md#dpt-02-f-q10) · [F-Q12](DPT-02-F_TRANSFERS_AND_CONFLICTS.md#dpt-02-f-q12) | 소속·관리직책·업무 책임이 연계 변경됨 | 유효한 새 수행 범위를 확인하고 과거 당시 기록과 현재 열람권을 분리 | NOT_RUN |

Agent-ID: AGT-PLN-0019
Task-ID: PLN-066
