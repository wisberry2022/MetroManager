# EMP-EXT-G · 통합 정합성 및 기대 검증

PLN-060 · AGT-PLN-0013 · v1.0. 승인 정책 0건. 문서 관계와 기존 승인 규칙을 대조했으며 제품 테스트는 시행하지 않았다.

## 기존 정책과의 정합성

| 경계 | 원본 | 적용 결과 |
|---|---|---|
| 도입·자정·승계 | [EMP-09-A](EMP-09-A_SCENARIO_TRANSITION.md), EMP-DEC-0300~0302 | 시나리오 승인·필수 선행 기능·실제 근거 모두 필요. 중복 귀속이 불명확한 묶음은 보류한다. 다음 날 00:00까지 기존 규칙 유지. 효력 전 시작한 공고·교섭·약정은 해당 건 종결까지 종전 규칙, 효력 이후 새 건부터 새 규칙. 기존 지급기한·의무·예약·완료 거래 보존. |
| 비용과 이력 복구 | [EMP-09-B](EMP-09-B_EVENT_RECOVERY.md), EMP-DEC-0303~0305 | 근거가 있는 사건·대상·효과별로 구분. 원래 지출·예약을 보호하고 승인된 경합 처리 유지. 이미 지급했다면 누락 기록만 복구하고 중복 송금·재추첨·재투표 없음. 미확인 지급 보류. 원본 보고를 보존하고 발생·효력 및 확인·정정 시각을 구분한다. |
| 만족도 집계와 공개 | [EMP-04-E-Q02](EMP-04-E_AGGREGATION_AND_DISCLOSURE.md), Q07~Q10 | 실제 유효값·승인 초기 0은 유효. 승인 N/A는 분모 제외, 승인된 단계 미적용만 분모 유지·효과 미반영(가상 0 금지), 필수값 미확인은 보류. 전부 제외·미도입이면 S 없음. 관측 부재·열람 권한과 내부 계산을 분리. |
| 채용 경로·실제 운영 | [EMP-05-A](EMP-05-A_EMPLOYMENT_RELATIONSHIPS.md) EMP-DEC-0198~0200 · [EMP-05-B](EMP-05-B_RECRUITMENT.md) · [EMP-05-C](EMP-05-C_SELECTION_AND_ENTRY.md) | 시철·국철은 정규·기간·무기계약 공채/특채가 가능. 사철은 정규·기간 공채/특채/내부소개 수시채용만 가능. 실제 추천인·권한·자리·자격이 필요하다. |
| 위임과 비용 | [EMP-06-E](EMP-06-E_DELEGATION_AND_COUNSELING.md), EMP-DEC-0259 | 신규 초봉·승진 급여 변경·고지 전 성과급안에 한해 자율집행 검토는 두 유효 권한자(인사 10분+재무 5분). 직접비 0이 실제 임금 0이라는 뜻은 아니다. 조건 불충족이면 승인된 CEO·유효 담당 경로. |
| 노조 설치와 해제 | [EMP-08-A](EMP-08-A_UNION_PETITION.md) · [EMP-08-B](EMP-08-B_VOTING_AND_DISSOLUTION.md), EMP-DEC-0286 | 기능 상태와 설치 상태를 분리. 해산은 실제 선거인 전체 2/3 이상 찬성의 마감 효력. 성장·예산 하락과 토글은 해산이 아니고 기존 채무·채권·합의는 보존한다. |
| C01·MVP | [Gate 2 최종 승인](../PLN-001_GATE2_FINAL_APPROVAL.md) · [C01 배치·인계](C01_EMP_SHIFT_AND_HANDOVER.md) · [조건부 구내식당](C01_EMP_CAFETERIA.md) · [C01 A~AA 진입점](README.md) | 쉬움·시철·단일 가상 도시 MVP 및 C01 직접고용 6명(운행 3·관제 3), 동시 필요 업무의 별도 적격 운행·관제 인원 각 1명, 구내식당과 기존 인사·임금·운영 규칙을 보존한다. 승인 전 신규 묶음 없음. |

대조용 정적 예시(신규 설정값 아님). T=6, J=3, N=−3에서 V가 승인된 단계 미적용이면 S=1.5, 승인 N/A이면 S=2.0, 필수값 미확인이면 보류다. 고정 선거인 80명의 해산 찬성은 53표 부결, 54표 가결이며 마감 시 효력이다. 12일 15:20 확인에서 다음 날 자정까지 520게임분이다. 실제 게임이나 세이브로 검증한 결과가 아니다.

## 통합 기대 검증 24건

전 항목 **NOT_RUN**. 아래 기대 결과는 승인 명세에 근거한 검증 계약이며 실제 통과를 뜻하지 않는다.

| 검증 ID | 입력·행동 | 기대 결과 | EMP-EXT 정책 | 승인 원본 |
|---|---|---|---|---|
| EMP-EXT-G-V01 | C01 세이브를 별도 확대 승인 없이 로드 | 신규 묶음 0, 기존 고용·운행·임금·급식 유지 | [EMP-EXT-A-Q01](EMP-EXT-A.md#emp-ext-a-q01) · [EMP-EXT-B-Q02](EMP-EXT-B.md#emp-ext-b-q02) | [C01-SHIFT](C01_EMP_SHIFT_AND_HANDOVER.md) · [EMP-09-A](EMP-09-A_SCENARIO_TRANSITION.md) |
| EMP-EXT-G-V02 | 후보 3개 중 2개만 모두 적격 | 승인·선행·실제 자료를 모두 갖춘 2개만 전환 가능, 나머지 보류 사유 표시 | [EMP-EXT-A-Q01](EMP-EXT-A.md#emp-ext-a-q01) · [EMP-EXT-B-Q02](EMP-EXT-B.md#emp-ext-b-q02) · [EMP-EXT-B-Q04](EMP-EXT-B.md#emp-ext-b-q04) | [EMP-09-A](EMP-09-A_SCENARIO_TRANSITION.md) |
| EMP-EXT-G-V03 | 필수 개별 기능 누락 | 해당 묶음 보류, 가상 선행 기능·기본값 없음 | [EMP-EXT-B-Q02](EMP-EXT-B.md#emp-ext-b-q02) · [EMP-EXT-B-Q03](EMP-EXT-B.md#emp-ext-b-q03) · [EMP-EXT-F-Q03](EMP-EXT-F.md#emp-ext-f-q03) | [EMP-09-A](EMP-09-A_SCENARIO_TRANSITION.md) |
| EMP-EXT-G-V04 | 두 묶음의 공통 비용 귀속 불명확 | 영향받는 묶음을 보류하고 중복 비용을 계상하지 않음 | [EMP-EXT-B-Q03](EMP-EXT-B.md#emp-ext-b-q03) | [EMP-09-A](EMP-09-A_SCENARIO_TRANSITION.md) · [EMP-09-B](EMP-09-B_EVENT_RECOVERY.md) |
| EMP-EXT-G-V05 | 활성화 뒤 성장 조건 하락 | 묶음 활성 유지, 실제 운영 요건은 별도 확인 | [EMP-EXT-A-Q02](EMP-EXT-A.md#emp-ext-a-q02) · [EMP-EXT-B-Q05](EMP-EXT-B.md#emp-ext-b-q05) · [EMP-EXT-C-Q03](EMP-EXT-C.md#emp-ext-c-q03) | [EMP-09-A](EMP-09-A_SCENARIO_TRANSITION.md) |
| EMP-EXT-G-V06 | 업무 수행 필수 자격을 가진 실제 인력 부족 | 기존 배치·운영 제한 적용, 가상 인력 생성 없음 | [EMP-EXT-B-Q05](EMP-EXT-B.md#emp-ext-b-q05) · [EMP-EXT-C-Q04](EMP-EXT-C.md#emp-ext-c-q04) | [EMP-02](EMP-02_ORGANIZATION.md) · [EMP-03](EMP-03_PRODUCTIVITY.md) |
| EMP-EXT-G-V07 | 쉬움과 극한에서 같은 실제 생산성 입력 | 공통 산식 결과 동일, 난이도 배수 없음 | [EMP-EXT-C-Q01](EMP-EXT-C.md#emp-ext-c-q01) · [EMP-EXT-C-Q04](EMP-EXT-C.md#emp-ext-c-q04) | [EMP-01](EMP-01_ATTRIBUTES.md) · [EMP-03](EMP-03_PRODUCTIVITY.md) |
| EMP-EXT-G-V08 | 같은 실제 S와 p0로 유효 퇴사 판정 | 난이도가 달라도 같은 보정 확률, 퇴사 확정이나 재추첨 아님 | [EMP-EXT-C-Q01](EMP-EXT-C.md#emp-ext-c-q01) · [EMP-EXT-C-Q05](EMP-EXT-C.md#emp-ext-c-q05) | [EMP-04-E](EMP-04-E_AGGREGATION_AND_DISCLOSURE.md) · [EMP-05](EMP-05_EMPLOYMENT.md) |
| EMP-EXT-G-V09 | 사철에서 신규 무기계약직 공고 작성 | 해당 고용 형태로 공고 불가 | [EMP-EXT-D-Q01](EMP-EXT-D.md#emp-ext-d-q01) · [EMP-EXT-E-Q06](EMP-EXT-E.md#emp-ext-e-q06) | [EMP-05-A](EMP-05-A_EMPLOYMENT_RELATIONSHIPS.md) |
| EMP-EXT-G-V10 | 동일 법적 실체의 시철→국철 전환 | 직원·고용·근속·채무 보존, 퇴사·입사·재정산 없음 | [EMP-EXT-D-Q05](EMP-EXT-D.md#emp-ext-d-q05) | [EMP-05](EMP-05_EMPLOYMENT.md) · [EMP-06](EMP-06_HR_AND_COMPENSATION.md) · [EMP-09-A](EMP-09-A_SCENARIO_TRANSITION.md) |
| EMP-EXT-G-V11 | 국철 신규 지역에 실제 조직·자리가 없음 | 직원·부서·권한 자동 생성 없음 | [EMP-EXT-D-Q04](EMP-EXT-D.md#emp-ext-d-q04) · [EMP-EXT-D-Q05](EMP-EXT-D.md#emp-ext-d-q05) | [EMP-02](EMP-02_ORGANIZATION.md) · [EMP-03](EMP-03_PRODUCTIVITY.md) |
| EMP-EXT-G-V12 | 지역 전보 대상이 필수 자격 미충족 | 해당 배치 효력 보류, 유형 전환과 독립 | [EMP-EXT-D-Q06](EMP-EXT-D.md#emp-ext-d-q06) | [EMP-02](EMP-02_ORGANIZATION.md) · [EMP-03](EMP-03_PRODUCTIVITY.md) · [EMP-05](EMP-05_EMPLOYMENT.md) |
| EMP-EXT-G-V13 | 직원 0명의 사철에서 내부 소개 시도 | 소개 경로 불가, 승인된 다른 모집 및 CEO 행동은 별도 | [EMP-EXT-E-Q06](EMP-EXT-E.md#emp-ext-e-q06) | [EMP-05-A](EMP-05-A_EMPLOYMENT_RELATIONSHIPS.md) · [EMP-05-B](EMP-05-B_RECRUITMENT.md) · [EMP-05-C](EMP-05-C_SELECTION_AND_ENTRY.md) |
| EMP-EXT-G-V14 | 고정·생성 직원이 섞인 시작 세이브 재로딩 | 확정된 직원과 초기 속성 유지, 재추첨 없음 | [EMP-EXT-E-Q03](EMP-EXT-E.md#emp-ext-e-q03) | [EMP-01](EMP-01_ATTRIBUTES.md) · [EMP-09-B](EMP-09-B_EVENT_RECOVERY.md) |
| EMP-EXT-G-V15 | 기존 회사 승인 시작 체불 500 | 잔액 500과 기존 지급 근거·기일 유지, 신규 채용 처리 없음. 500은 사례 입력 | [EMP-EXT-E-Q04](EMP-EXT-E.md#emp-ext-e-q04) | [EMP-05](EMP-05_EMPLOYMENT.md) · [EMP-06](EMP-06_HR_AND_COMPENSATION.md) · [EMP-09-B](EMP-09-B_EVENT_RECOVERY.md) |
| EMP-EXT-G-V16 | 기존 직원의 관계 이력 누락 | 가상 경험·관계·승인되지 않은 초기값 없이 확인 대기 | [EMP-EXT-E-Q05](EMP-EXT-E.md#emp-ext-e-q05) · [EMP-EXT-E-Q08](EMP-EXT-E.md#emp-ext-e-q08) | [EMP-04](EMP-04_SATISFACTION.md) · [EMP-04-E](EMP-04-E_AGGREGATION_AND_DISCLOSURE.md) |
| EMP-EXT-G-V17 | 회복 시작에서 실제 운영 인력 부족 | 가상 인력 없음, 기존 자격·운영 규칙 적용 | [EMP-EXT-E-Q01](EMP-EXT-E.md#emp-ext-e-q01) · [EMP-EXT-E-Q02](EMP-EXT-E.md#emp-ext-e-q02) | [EMP-02](EMP-02_ORGANIZATION.md) · [EMP-03](EMP-03_PRODUCTIVITY.md) |
| EMP-EXT-G-V18 | 기존 노조 및 유효 합의가 있는 시작 | 실제 설치와 합의를 보존하고 기존 기일·의무를 지킴 | [EMP-EXT-E-Q07](EMP-EXT-E.md#emp-ext-e-q07) | [EMP-08](EMP-08_LABOR_RELATIONS.md) · [EMP-09-A](EMP-09-A_SCENARIO_TRANSITION.md) |
| EMP-EXT-G-V19 | 간편 인피니트에서 필수 배치·운영 기능 끄기 | 필수 최소 기능은 해제 불가 | [EMP-EXT-F-Q01](EMP-EXT-F.md#emp-ext-f-q01) · [EMP-EXT-F-Q02](EMP-EXT-F.md#emp-ext-f-q02) | [EMP-02](EMP-02_ORGANIZATION.md) · [EMP-03](EMP-03_PRODUCTIVITY.md) |
| EMP-EXT-G-V20 | 복지 선택에 필수 선행 자료 누락 | 누락 설명, 명시 동의 및 실제 충족 경로 또는 철회·보류. 가상 자료 없음 | [EMP-EXT-F-Q03](EMP-EXT-F.md#emp-ext-f-q03) | [EMP-07](EMP-07_EMPLOYEE_WELFARE.md) · [EMP-09-A](EMP-09-A_SCENARIO_TRANSITION.md) |
| EMP-EXT-G-V21 | 12일 15:20 확인 후 저장·로드 | 520게임분 뒤 13일 00:00 효력 유지, 전환 한 번 | [EMP-EXT-A-Q02](EMP-EXT-A.md#emp-ext-a-q02) · [EMP-EXT-F-Q06](EMP-EXT-F.md#emp-ext-f-q06) | [EMP-09-A](EMP-09-A_SCENARIO_TRANSITION.md) · [EMP-09-B](EMP-09-B_EVENT_RECOVERY.md) |
| EMP-EXT-G-V22 | 존속 노조가 있는 회사에서 노사 묶음 해제 | 해제 불가, 설정으로 해산·의무 삭제 불가 | [EMP-EXT-F-Q07](EMP-EXT-F.md#emp-ext-f-q07) | [EMP-08-B](EMP-08-B_VOTING_AND_DISSOLUTION.md) · [EMP-09-A](EMP-09-A_SCENARIO_TRANSITION.md) |
| EMP-EXT-G-V23 | 비활성 기간에 자격 만료 후 재활성화 | 만료 유지, 경과 시간 반영·소급 갱신 없음 | [EMP-EXT-F-Q08](EMP-EXT-F.md#emp-ext-f-q08) | [EMP-02](EMP-02_ORGANIZATION.md) · [EMP-06](EMP-06_HR_AND_COMPENSATION.md) · [EMP-09-B](EMP-09-B_EVENT_RECOVERY.md) |
| EMP-EXT-G-V24 | 파산 게임 종료 OFF이며 미지급 임금 존재 | 게임 종료 설정만 적용, 체불 및 원래의 종료·정산 의무 유지 | [EMP-EXT-F-Q10](EMP-EXT-F.md#emp-ext-f-q10) | [EMP-05](EMP-05_EMPLOYMENT.md) · [EMP-06](EMP-06_HR_AND_COMPENSATION.md) · [EMP-08](EMP-08_LABOR_RELATIONS.md) · [EMP-09-B](EMP-09-B_EVENT_RECOVERY.md) |

[공식 의존성](DEPENDENCIES.md#emp-ext-도입-의존성) · [미결 목록](OPEN_QUESTIONS.md#emp-ext-미결-10건)

Agent-ID: AGT-PLN-0013
Task-ID: PLN-060
