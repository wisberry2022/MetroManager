# MetroManager EMP-02 — 조직 및 직무 체계 통합 명세

- 문서 버전: v1.0 (Owner 승인 정책 게시본)
- 상태: OWNER_POLICY_APPROVED / OWNER_PUBLICATION_AND_MERGE_AUTHORIZED / REGISTRY_RECORD_PENDING / IMPLEMENTATION_NOT_AUTHORIZED
- 작성: AGT-PLN-0005 / Planning / 직원 및 인사관리 시스템 총괄 (Owner 확정, 등록부 후속 반영 대기)
- 기준 main: `5929e2e184b8a7b52f7c51d7d67ec2668f042abc`
- 적용: POST-MVP 범용 직원 시스템. 기존 MVP/C01 자동 적용 없음.
- 공식 PLN 티켓: [PLN-038](../tasks/PLN-038_EMPLOYEE_ORGANIZATION.md). 전역 결정 ID: EMP-DEC-0056~0092 ([결정 색인](EMP-02_DECISION_INDEX.md)).
- 승인 근거: Owner의 EMP-02-A~E 정책별 B안 채택 및 공식 게시·PR 병합 승인. 기존 EMP-00/01 승인 정책은 유지.

## 1. 승인 범위 및 세부 정본

EMP-02-A~E 37개 정책 모두 B안 채택. 기대 검증 66개. EMP-00/01 포함 누적 92개 게임 정책 및 176개 기대 검증 사례. 운영 원칙 6개는 별도. 세부 정책은 다음 문서를 따른다. 본 통합본의 예시와 분류는 별도 신규 게임 규칙이 아니다.

| 모듈 | 정본 | 승인 정책 | 기대 검증 |
| --- | --- | --- | --- |
| EMP-02-A | [조직 기본 구조](EMP-02-A_ORGANIZATION_STRUCTURE.md) | 7 | 9 |
| EMP-02-B | [직급·직위·직책 및 권한](EMP-02-B_GRADES_POSITIONS_AND_AUTHORITY.md) | 9 | 14 |
| EMP-02-C | [직무 및 자격](EMP-02-C_JOBS_AND_QUALIFICATIONS.md) | 10 | 17 |
| EMP-02-D | [조직 및 인사 변동](EMP-02-D_ORGANIZATIONAL_TRANSITIONS.md) | 9 | 18 |
| EMP-02-E | [통합 정합성 및 추가 정책](EMP-02-E_INTEGRATION_REVIEW.md) | 2 | 8 |

[결정 색인](EMP-02_DECISION_INDEX.md)

## 2. 통합 계약

- 회사 → 부서 → 선택적 하위 팀. 유효 직원의 주 소속 하나. 겸임(추가 소속), 겸직(복수 직위/직책), 복수 직무, 개별 업무 배정은 별개. 동일 인물과 이력 보존. 직접 고용과 외부 배정의 비용·평가·권한 분리.
- 부서 존재, 정원/직위, 실제 재직, 직급, 직책, 직무, 자격, 권한, 가용시간을 분리한다. 부서/직위 생성만으로 직원이나 권한·생산성·실적 자동 생성 금지. 공석과 대행 분리. 8개 표준 부서·19개 표준 직무 및 기본 배정표는 C/E 정본.
- 업무 적격성은 유효한 고용/배정·필수 자격·권한·실제 시간 등으로 확인한다. 관련 역량·지식·성격·경력과 생산성은 적격성의 대체가 아니다. 적격인 저적합 직원의 배정을 일률 금지하지 않는다. 기존 14 능력치, 32 성격, 28 전공 및 분야별 지식 보존. C의 관련성 표는 가중치가 아니다.
- 직접 결정·승인형·자율형 위임은 승인 콘텐츠 범위에서만; 실제 인력과 시간·권한·비용 필요. 기본 관리/업무 보고 분리, 지시 충돌 조정. 독립 검토가 필요한 업무에서는 동일 인물의 겸직으로 대체할 수 없다.
- 조직·인사 변동의 결정/예정/실제 효력/기록 시점 분리. 연결된 계획형 전환은 조건 미충족 시 보류; 독립 확정 퇴사·자격 만료는 자동 연장하지 않음. 진행 중인 업무의 유효한 책임 이전 및 실제 자료 접근 확인. 과거의 실적·기한·비용·권한·평가 이력 유지.
- EMP-01-E의 실제값/확인·관측/공개 및 현재 접근권한 분리. 추천·정렬의 숨은 값 활용 금지. 실제 업무·근무·비용·실적은 중복 집계하지 않는다. CEO 및 인사 담당자도 비공개 원시값 전수 접근 불가.

## 3. 기존 명세와의 경계

EMP-00/01 정본 6개 및 통합본·결정 색인은 인계 당시 blob과 일치. 회사 내부 상태값 설계서 v0.34 blob `2973004729309eaefb9bf72bc37da02bda129625`는 직전 검토 기준과 동일. 앞선 검토에서 v0.33 대비 직원 관련 §74~99, §140~173 60개 절 본문 일치를 확인했다. 기존 C01의 실제 직접 고용 6명, 운행/관제 필수 인력 및 자격, 실제 업무/휴식·임금·채용·종료·책임·인수인계 및 회사 평가의 정확한 내부 점수/산식 비공개를 변경하지 않는다. 기존 MVP 및 C01에 자동 적용하지 않는다. 범용 직원 개인 생산성·만족도와 기존 회사 평가를 자동 환산하지 않는다.

## 4. 미결 및 후속 모듈 인계

| 담당 | 이월 사항 |
| --- | --- |
| EMP-03 | 직무별 적합성·생산성(양/음/0 및 대표값), 관련 역량·전문지식 가중치·성격 효과, 실제 업무량·병행·시간·위험·품질·결과, 평가/학습 원천, 겸임 부담 |
| EMP-04 | 개인 만족도·상하관계·조직/직무 변동·협업 상성의 실제 효과 및 정보 공개 |
| EMP-05 | 최초 직접 채용(인사부서 부재), 채용 필수/대체조건 및 공고·경력 확인·선별, 정원/채용 제한, 고용 효력·외부 배정·종료·재입사 |
| EMP-06 | 표준 직급 명칭 및 구성 변경, 승진·급여·직책 수당·경력 인정, 평가·교육·자격 취득 및 검증 |
| EMP-07 | 복지 및 필요 조직/직무 확장 |
| EMP-08 | 노사관계·구조조정·노조 및 협의 권한 |
| EMP-09 | 조직 설치/유지비·장기 밸런스, T0·자정/동시 사건·늦은 정정·세이브/시나리오 호환, 기존 회사 평가 연계 |

직책 명칭·세부 직책 목록 및 권한 유형의 세부 사전은 제안 후보이며 업무별 승인으로 구체화한다. 신규 필수 자격 및 독립 검토 대상 업무의 실제 적용은 해당 콘텐츠 승인에서 확정한다. 특정 직급·자격의 실제 취득/필수 학력/대체 경력 문턱을 임의로 확정하지 않는다. 새 정책 변경이 필요하면 RFC 또는 별도 Owner 결정으로 처리한다.

원안 미결 EMP-Q06은 관련성·조건 분리 완료, 콘텐츠별 실제 필수/대체조건 및 효과는 EMP-03/05/06. EMP-Q09의 조직·보고·관리책임 완료, 겸임 업무량·시간·대표 생산성은 EMP-03. EMP-Q15의 접근 및 평가 책임 구분 완료, 실제 평가 콘텐츠와 생산성/만족도 공개는 EMP-03/04/05/06. 그 외 미결의 소관은 기존 OPEN_QUESTIONS를 유지.

## 5. 검증 및 제출 경계

- 정책 결정 37/37, A~E 기대 검증 66개, 정적 검토 12개. 실제 Godot 로드·게임 플레이·자동 테스트·GUI·세이브·Windows 빌드·밸런스/성능·로컬 훅 NOT_RUN. CI는 실제 PR head 결과를 확인한다. 개발/디자인 검토 NOT_SENT.
- Owner가 공식 게시 및 PR을 통한 main 병합까지 승인하고 Agent-ID AGT-PLN-0005를 명시적으로 확정했다. 효력 2026-11-29T20:52:00+09:00, 전임 AGT-PLN-0004, generation 2. 등록부 후속 반영은 INF 소관으로 REGISTRY_RECORD_PENDING. 기존 55개 결정/승인 원본을 보존한다. main 직접 쓰기/릴리스 금지. 승인된 PR의 squash 병합은 필수 CI 및 최신 base/head 확인 후에만 수행한다. 실제 제출·병합 상태는 [PLN-038 결과](../tasks/PLN-038_RESULT.md) 및 PR을 확인한다.
- 본 문서는 승인 대화의 정책 및 경계를 재구성한 공식 게시용 체크포인트다. 예시와 시각화는 별도 구현/디자인 명세가 아니다.

## 6. 원본 근거

- [EMP-00](https://github.com/wisberry2022/MetroManager/blob/5929e2e184b8a7b52f7c51d7d67ec2668f042abc/docs/planning/employee/EMP-00_FOUNDATION.md)
- [EMP-01](https://github.com/wisberry2022/MetroManager/blob/5929e2e184b8a7b52f7c51d7d67ec2668f042abc/docs/planning/employee/EMP-01_ATTRIBUTES.md)
- [회사 상태값 설계서 v0.34](https://github.com/wisberry2022/MetroManager/blob/5929e2e184b8a7b52f7c51d7d67ec2668f042abc/docs/planning/PLN-004_POST_MVP_COMPANY_STATE_V0_7.md)
- [기존 결정 색인](https://github.com/wisberry2022/MetroManager/blob/5929e2e184b8a7b52f7c51d7d67ec2668f042abc/docs/planning/employee/DECISIONS.md)
- [기존 미결](https://github.com/wisberry2022/MetroManager/blob/5929e2e184b8a7b52f7c51d7d67ec2668f042abc/docs/planning/employee/OPEN_QUESTIONS.md)
- [기존 의존 관계](https://github.com/wisberry2022/MetroManager/blob/5929e2e184b8a7b52f7c51d7d67ec2668f042abc/docs/planning/employee/DEPENDENCIES.md)
