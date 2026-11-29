# PM-024 — W09 실행 계획 및 MVP 최종 인수 준비

## 현재 상태 — PM-026 / 2026-11-29 최종 인수

**현재 실행 상태는 [W09 최종 증거·잔여표](W09_FINAL_EVIDENCE_MATRIX.md)의 R01~10을 정본으로 사용한다.** 아래 최초 계획·미실행/권한 대기는 PM-024 작성 시점의 이력이다. PR #201 병합 이후 결과와 Owner 결정을 연결하며 초기 상태로 되돌리지 않는다.

| 행 | 현재 처리 |
| --- | --- |
| R01·02 | DEV-028 승인과 PR #205·#208 반영. 승인 역명12행 PRODUCT_APPLIED / DESIGN_LIMITED_ACCEPTED |
| R03 | REC-PM025-01·02 전부 OWNER_ADOPTED. 지정 PC/OS200%/관측 두 창 모드·현행 폰트/표현 범위와 원 한계 유지 |
| R04 | 현행 아트/Control 유지. #208 관측 경량화의 직접 영향은 R08, 추가 교체 채택 시만 후속 검증 |
| R05·06 | Windows 후보·성능3부하 각3/3 PASS·Design 한정 수용 유지. 같은 EXE/PCK Owner 플레이 ZIP 전달 완료(E08). 새 export/성능 재측정 NOT_RUN |
| R07 | **OWNER_DEFERRED / NOT_RUN / NON_BLOCKING_FOR_CURRENT_MVP**. 사람2명 섭외·일정·관찰과 사용성 과제 준비를 현재 필수에서 제외. MVP 개발 후 실제 프로토타입 준비 시 Design/HQ 재계획→Owner. 외부 수행/비용 미승인 |
| R08 | DEV 자동7종2,550개·Planning 의미 차이 NONE·Design #208 독립 GUI 한정 수용. 원시 QUERY NOT_VERIFIED와 기존 한계 유지 |
| R09 | MVP_OWNER_FINAL_ACCEPTED. #92 현재 MVP 범위 종료, [PM-026 최종 기록](PM-026_MVP_FINAL_ACCEPTANCE_AND_DELIVERY.md) |
| R10 | #139 승인 이월, NO_BACKUP_REPORTED / RESTORE_NOT_RUN / NOT_SCHEDULED 유지 |

[OD-PM025-01·#92](https://github.com/wisberry2022/MetroManager/issues/92#issuecomment-7254800267), [결정·지원 권고](PM-025_W09_REVIEW_AND_SUPPORT_RECOMMENDATION.md), [PM-025 승인](tasks/PM-025_W09_REVIEW_CLOSEOUT.md). 사용성 이월은 게임 MUST/실제 결함 면제가 아니다. 기존 Stage1~3·DI-03·DEV-027·S3-11/12 수용을 유지한다. PM-025 권고 제출 이후 Owner가 지원안 전부 채택·MVP 최종 인수를 결정했다. 이번 기록·이슈 종료·Commit·Push·PR·main 병합은 PM-026 승인 범위다.

## PM-024 최초 계획 — 실행 경과는 위 현재 상태에 연결

- 담당: HQ / AGT-PM-0002 / 2026-11-29 KST. 기준 main `6f23cb80b05fa10118d9644e1e58e0bf1d6ed144`.
- 상태: **STAGE3_DONE / W09_EXECUTION_PLAN_REVIEW / MVP_FINAL_ACCEPTANCE_PENDING**.
- Owner 승인: Stage 3 결과의 HQ 반영, W09 계획·부서 요청 작성 및 본 HQ 작업의 Commit·Push·PR. 이 문서의 새 제품 실행·목표 수치·타 부서 Git·병합·배포 권한은 각각 기존 유효 승인 또는 후속 결정으로 확인한다.
- [Stage 3 종료 기록](PM-024_STAGE3_CLOSEOUT.md), [부서별 요청서](requests/PM-024_W09_DEPARTMENT_REQUESTS.md), [#92 후속 정본](https://github.com/wisberry2022/MetroManager/issues/92#issuecomment-7250742036), [작업 티켓](tasks/PM-024_STAGE3_CLOSEOUT_W09_PLAN.md).

## 1. 목표와 기준

이미 수용한 기능을 **합의된 Windows 환경에서 실제로 실행·열람·조작할 수 있는 MVP 후보**로 준비한다. 승인 이름의 제품 적용, F-08 지원·표현 규격, Windows export와 실행, 성능·사용성 및 통합 증거를 갖춰 Owner에게 전체 MVP 인수를 상정한다. W09는 [DEV-006 WBS](../engineering/gate3/DEV-006_DEVELOPMENT_PLAN.md)의 대상 기기·표현 예산·빌드 작업이며 새 Stage 번호나 DEV 티켓 번호를 선점하지 않는다.

기준 순서는 Owner 결정 → 승인 명세 → 실제 실행 티켓이다. [Gate 2 최종 승인 §7](../planning/PLN-001_GATE2_FINAL_APPROVAL.md), [OD-PM023-01~03](https://github.com/wisberry2022/MetroManager/issues/186#issuecomment-7249906985), [Stage 3 최종 인수](https://github.com/wisberry2022/MetroManager/issues/186#issuecomment-7250711796)를 사용한다. C/D/DATA의 기존 승인, DI-03 A1+B1·DEV-027 DONE·S3-12, Stage 1/2/3 및 Track A/B의 원 판정은 유지한다.

**포함:** F03 승인12행의 실제 공급 계약·제품 연결, 채택 환경/폰트/배치의 직접 영향 수용, 내부 검토용 Windows 실행 후보, 합의 조건의 성능·사용성 증거, AC/VP/11 MUST의 기존 증거+변경 영향 취합, 최종 Owner 판단.

**현재 제외:** POST-MVP 회사 상태·조직/공공 주주/협력 업무(PLN-025/026), 플레이어 역명 등록 PLN-IDEA-010, 저장/불러오기 SHOULD의 MUST 승격, 전면 리팩터링·대량 아트 교체, 두 번째 실제 수주·빠른 공사 전체 E2E 추가, 외부 배포/설치·모집·비용 집행의 무승인 실행. 제외는 기존 승인 범위를 보존하며 새로운 제품 요구를 취소하는 결정이 아니다.

## 2. 출발점 — 완료를 다시 열지 않는다

| 항목 | 현재 확정 | 실제 남은 범위 |
| --- | --- | --- |
| S3-11·Stage 3 | Owner 최종 수용, #186 CLOSED | 전체 MVP·W09 별도 인수 |
| DEV-027·DI-03·S3-12 | DONE / OWNER_ACCEPTED | 관련 변경 영향이 있을 때만 해당 행 회귀 |
| F03 콘텐츠 | [PLN-024 승인 정본](../planning/PLN-024_MVP_STATION_NAMES_APPROVED.md), `2026.11.29-approved.1 / ko-KR`,12행 공급·[#97 Design 정적 PASS](https://github.com/wisberry2022/MetroManager/issues/97#issuecomment-7250273323) | PRODUCT_NOT_APPLIED. 실제 payload/loader·화면·키보드 열람 검증. schema의 DRAFT 문자열은 콘텐츠 승인 대기가 아님 |
| F01 | 현재 Windows PC·내부 검토 지정, 주 디스플레이 OS200% 확인, 현행 기본/fallback 유지 | 실효 DPI·실제 client/viewport·지원 범위 및 채택 자원/표현 규격, 실제 Windows 실행 품질 |
| F02/F04 | 현행 아트·Control·구조 재사용, 새 필수 이미지0, 성능 목표 결정 시점 이월 승인 | 채택 변경만 제품 적용. 성능 인수 전 실제 목표/환경·부하/기간 합의와 측정 |
| 관측·보관 | #104·#139 현 단계 종료, 한계와 백업/복구 의무 존치 | C01~05 조건부 재개, F12-03 승인 이월. Stage 재개방 사유로 일괄 전환하지 않음 |

## 3. 실행 순서와 차단 시점

| 순서 | 작업·선행 | 완료 신호·병행 가능한 일 |
| --- | --- | --- |
| P0 | DEV가 자기 실행 티켓·경로·기존 승인과 부족한 승인 범위, F03 계약·F01 환경·빌드/측정안을 정리. Design은 기존 기준으로 영향 행, Planning은 실제 의미 차이만 대조 | W09-R01 준비 회신. F03 콘텐츠 승인 재요청 없음. 기초 읽기/계획은 다른 목표 결정 대기로 일괄 차단하지 않음 |
| P1-A | F03 실제 공급 계약 → Design 해당 L2 → 승인 범위 제품 연결 → 자동/로드·국소 GUI 수용 | W09-R02. **Stage 3 이후·MVP 인수 전** 적용. 환경 결정 작업과 병행 가능. 폰트/배치가 바뀌면 그 영향만 후속 연결 |
| P1-B | DEV 환경 실측·지원 대안/폰트 구성 → Design 가독성/접근 대조 → HQ 통합·Owner 구체 채택 | W09-R03. **W09 품질·배포 준비부터 MVP 인수 전**. 채택할 환경·자원에 종속되는 최종 합격 판정 전에 결정 |
| P2 | 합의한 제품·환경의 Windows export/실행, 부하·성능 측정, 승인된 사용성 검증 | W09-R05~07. export template·설정·출력의 정확한 SHA/해시·실제 실행 증거. Debug/headless 결과로 대체하지 않음 |
| P3 | 변경 영향 회귀·부서 수용·필수 CI·잔여 처분 취합 → Owner MVP 최종 결정 | W09-R08~09. 공개 배포/릴리스는 별도 승인. 같은 수용 GUI 전면 반복 없음 |
| 병행 | 원본·정정·백업 이월 연결 | W09-R10. 정해진 대상/접근/일정이 있을 때 실제 복구; 새 공통 차단 없음 |

각 부서의 첫 회신에서 실행 단위·선행 의존성·공수/가능 시점·권한을 받는다. 현재 공수 **NOT_ESTIMATED**, 달력 일정 **NOT_SCHEDULED**이며 승인된 마일스톤 창은 유지한다. HQ가 병목과 실제 차단만 묶어 다음 작업 순서를 갱신한다.

## 4. W09 인수·잔여표

이 표의 필수는 W09/MVP 상정 시 요구되는 결과 또는 명시적 Owner 범위 처분을 뜻한다. 현재 실행 완료를 뜻하지 않는다. 실제 검증 결과는 행 ID·시험 SHA·증거·담당·잔여·적용 시점으로 회신한다.

| ID / 필수 여부 | 현재 상태·담당 | 최소 작업·수용 증거 | 차단·적용 시점 |
| --- | --- | --- | --- |
| W09-R01 / 실행 전 필수 | PLAN_REVIEW, DEV·HQ | 실제 부서 티켓, 기준 SHA, 파일/명령/실행 범위, 기존 유효 승인 원문, 필요한 추가 범위만 구분. Design 담당·L2/GUI 주체와 같은 패킷 사용 계획 | 승인 없는 종속 실행만 차단. 본 HQ PR 권한을 DEV/DSG Git 권한으로 쓰지 않음 |
| W09-R02 / MVP 필수 | CONTENT_APPROVED / PRODUCT_NOT_APPLIED, DEV·Design | F03 payload/버전/locale/승인 참조·ID/순서·오류 전체 거부/fallback·읽기/편집·갱신/Session 계약. 승인12행 제품 반영, 전체 이름/키보드 도달·동명/긴 문자열 TEST_ONLY·선택/잠금/복귀·읽기 무효과의 직접 영향 자동/GUI 판정 | Stage 3 이후·MVP 인수 전. S01 지도·후보/계획 목록·읽기 기본. 제안 화면 확대는 정확한 View/검사 경로 특정 후 승인 |
| W09-R03 / 지원 규격 필수, 새 폰트 조건부 | FINAL_SPEC_PENDING, DEV·Design→HQ/Owner | 지정 PC OS build·CPU/GPU/driver/renderer·RAM 등 필요한 기술 환경, OS배율·실효 DPI·client/viewport 구분, 최소/최대 창·지원 배율·글리프/금액 끝자리/긴 사유·필수 행동 도달. 폰트 변경 제안 시 실물·버전/해시·권리/고지·fallback·export 포함 근거 | W09 준비~MVP 인수 전. OS200%·1280×720/root1배 실험 기준을 최종 지원 규격으로 단정하지 않음. 현행 폰트 유지도 구체 지원 검토 후 처분 가능 |
| W09-R04 / 변경 채택 시 필수 | CURRENT_REUSE / CONDITIONAL, DEV·Design | F02 아트/필터 교체 시 원본/export·권리·치수·위상·필터·hit/focus/겹침·입력 영향. F04 구조 변경 시 경로/계약과 정보·행동 권위/복귀 영향. 현행 유지 시 변경0과 사유 기록 | 신규 이미지·전면 구조개편 의무 없음. B/반응형 채택 시에만 해당 포커스·선택·스크롤 행 검증 |
| W09-R05 / MVP 필수 | EXPORT_NOT_RUN, DEV·Design | Godot 버전과 맞는 export template·preset·renderer, 소스 SHA/자원 해시·내부 후보 산출물 해시·명령/로그·exit. 지정 Windows PC에서 에디터와 구분한 실제 실행/종료·필수 화면/자원·입력·보고 접근, 제품 데이터/TEST_ONLY 혼입 여부 확인. UI/자원 변경이 영향을 준 경로만 추가 관측 | 내부 검토용 범위. 외부 전송·설치·릴리스는 별도 권한. 최종 배포 메타데이터/지원 문구는 실제 목적에 맞춰 제안 |
| W09-R06 / 성능 인수 필수 | TARGET_PENDING / MEASUREMENT_NOT_RUN, DEV→HQ/Owner·Design | 합의 PC·표현량/부하·대표/최대 장면·워밍업/기간·VSync·Debug/export·계측 오버헤드와 목표(FPS/프레임시간 등)를 먼저 제시. 동일 조건의 실제 측정·병목/잔여·선택 목표 대비 결과, 조작/표시 보존 | 합격선 확정·성능 인수 전에 Owner 목표 결정. 기존 DEV-025 Debug 참고를 제품 성능 PASS로 전용하지 않음 |
| W09-R07 / 사용성 범위 결정·합의 검증 필수 | SCOPE_DECISION_PENDING / NOT_RUN, Design·HQ/Owner·DEV | 이해/행동 과제·표본·관찰/합격 기준·도움 허용·비용/자료 보관·내부/외부 구분을 제안. 승인 범위에서 실제 관측·문제/영향·조치/재검수 기록. 내부 Owner 검토를 외부 사용자 증거로 대체하지 않음 | 외부 참가자 모집·비용 집행 전 Owner 승인. 외부 수행을 생략/이월하려면 명시적 Owner 범위 처분과 남은 의무를 기록; HQ가 임의 면제하지 않음 |
| W09-R08 / MVP 필수 | EXISTING_EVIDENCE_REUSE / NEW_IMPACT_NOT_RUN, DEV·Design·HQ | 최종 후보의 변경 파일→AC/VP/MUST 영향표, 필요한 회귀/로드·GUI/빌드·필수 policy/department-policy와 부서 판정. Stage 3 M01~19 및 두 VP 자연/자동/fixture의 역할·한계 그대로 재사용 | 변경/결함/신뢰성 문제가 있는 행만 보완. SHA 진전·문서 정정만으로 자연 VS 전체 반복 금지 |
| W09-R09 / MVP 최종 필수 | OWNER_FINAL_ACCEPTANCE_PENDING, HQ→Owner | R01~08 증거·결함의 영향/처분·조건부 N/A/이월·지원 규격·후속 담당을 하나의 MVP 인수 패킷으로 제출. 미해결 필수는 완료 또는 Owner의 명시적 범위 처리 | W09 문서/PR·CI 성공만으로 MVP DONE 아님. Owner 최종 결정·공식 기록, 릴리스는 별도 |
| W09-R10 / 병행 운영 이월 | NO_BACKUP_REPORTED / RESTORE_NOT_RUN / NOT_SCHEDULED, Owner·INF·HQ | #139 F12-03 원본+정정 보존. 대상/위치/접근/일정 지정 후 보관 담당 비파괴 복구·해시 대조, INF 지원. 다음 재사용·인계 시 이월 상태 연결 | #139 종료로 의무 삭제 없음. 원본 손상/필수 증거 소실이 실제 발견되면 의존 행만 즉시 영향 평가 |

## 5. 아직 필요한 Owner 결정과 준비 책임

완료된 O-01~07·S1/E1/F1/N1/A1/P1, 현용 PC·내부 검토·OS200% 확인, 이름 콘텐츠·담당/공급 창구·적용 시점은 재승인 목록에 넣지 않는다.

| 결정 입력 | 준비 책임·권고 | 결정이 필요한 시점 |
| --- | --- | --- |
| 실제 제품 적용·실행 권한의 차이 | DEV가 기존 승인과 선택 경로/명령을 대조. 유효 범위는 재사용하고 실제 부족분만 Owner에 제시. 제안 화면 확장은 기본 범위와 분리 | 해당 추가 실행/Git 전. 이번 HQ PR 병합도 별도 승인 |
| 최종 지원 환경·폰트/배치 채택 | DEV 환경·자원과 Design 영향표를 근거로 현행 유지안을 우선 비교. 새 폰트/배치는 실제 필요가 확인된 대상만 채택 제안 | 규격 종속 제품 적용·최종 가독성/지원 인수 전 |
| 성능 목표·표현 예산 | DEV가 지정 PC의 대표/최대 장면·기간·실행 형태·목표 대안을 제시하고 Design이 표현·입력 영향 의견 | 성능 합격 판정 전 |
| 사용성 표본·기준·비용/실행 범위 | Design/HQ가 내부·외부 목적을 구분해 최소 계획 제출. 외부 생략/이월도 별도 명시 결정 | 모집·집행 전, MVP 최종 상정 전에 처리 |
| 신규 전문 디자인 담당 범위 | 현재 F03·기능/표현 후속 창구는 AGT-DSG-0005. 전 Track B 독립 역할은 RETIRED이며 전체 권한 자동 승계 없음. 현재 담당의 유효 범위 밖 전문 규격/아트 작업이 필요하면 HQ가 정확한 역할만 Owner 지정에 올림 | 해당 미배정 전문 작업 시작 전. 기존 F03 정적 판정과 유효 범위의 준비를 일괄 차단하지 않음 |

외부 배포/설치·릴리스는 내부 검토 승인에 포함되지 않는다. 실제 배포 요청이 생길 때 대상·경로·버전·권리/고지·지원·잔여를 묶어 별도로 결정한다.

## 6. 증거와 검수 운영

공동 패킷에는 작업/행 ID, 시험 SHA 또는 base+변경 파일 해시, 환경·자원 버전, 입력→기대→실제, 로그/화면·실제 종료코드·원본 해시, 실행자/심사자·부서 판정·한계를 담는다. 자동검사 / Godot 로드 / DEV GUI / 독립 GUI / 자연 플레이 / Windows export·실행 / 성능 / 사용성 / 복구를 구분한다. 미실행은 NOT_RUN, 확인하지 않은 연결은 NOT_VERIFIED, 포착하지 않은 과거 자료는 NOT_CAPTURED다.

DEV 자체 검증과 Design 독립 수용을 구분하고 같은 패킷으로 기능·입력 효과·문맥과 표현·RP/EX를 심사한다. 독립 주체/권한은 실제 실행 전 확인한다. [GUI 검수 지침](GUI_REVIEW_PROTOCOL.md)과 기존 영향 행 원칙을 적용하며 전 상태×키×배율×창 조합을 기본 의무로 추가하지 않는다. 변경 영향·새 결함·증거 신뢰성 문제가 있을 때만 해당 행을 재개한다.

현재 이 문서의 제품 자동·로드·GUI·export·성능·사용성·복구는 모두 **NOT_RUN**. 문서 게시가 부서 세션의 수신/숙지·착수 또는 실제 실행 승인을 증명하지 않는다. 부서 요청서는 다음 회신을 받기 위한 구체 입력이며 수신 여부는 실제 전달 후 기록한다.
