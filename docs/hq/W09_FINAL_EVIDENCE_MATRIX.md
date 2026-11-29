# W09 — MVP 최종 인수 증거·잔여표

- PM-025 증거 / PM-026 최종 반영 / HQ·AGT-PM-0002 / 2026-11-29 KST.
- 증거 작성 기준 main: 1f48c3bc287efe9ac50c7b56ca3e417f7a9d9aa5. 최종 반영 기준: 841aa2473536d32e3b3b3dabd8a9c51394cb3aab. 원 시험 SHA는 보존한다.
- 상태: **SUPPORT_SPEC_OWNER_ADOPTED / MVP_OWNER_FINAL_ACCEPTED / OWNER_PLAY_PACKAGE_DELIVERED**. 사용성/보관 승인 이월 유지.
- [결정·권고안](PM-025_W09_REVIEW_AND_SUPPORT_RECOMMENDATION.md), [Owner 최종 결정·#92](https://github.com/wisberry2022/MetroManager/issues/92#issuecomment-7255242215), [Stage 3 최종 증거](STAGE3_FINAL_EVIDENCE_MATRIX.md). 이후 Owner가 지원 권고 전부와 MVP 최종 인수를 승인했다. [PM-026 최종 결정·패키지·이월](PM-026_MVP_FINAL_ACCEPTANCE_AND_DELIVERY.md)을 현재 정본으로 사용한다.

## 1. 현재 R01~10

| 행 | 현재 상태 | 근거/남은 범위·담당 |
| --- | --- | --- |
| R01 실행·권한 | EXECUTED_IN_AUTHORIZED_SCOPE | DEV-028 티켓, PR #205·#208과 개별 승인 기록. 이번 HQ Git 권한은 PM-026 티켓. 타 부서 포괄 Git 권한 없음 |
| R02 이름 제품 | PRODUCT_APPLIED / DESIGN_LIMITED_ACCEPTED | E01. 승인12행·자동·F03 한정 GUI 유지. 콘텐츠 재승인/재구현 불필요 |
| R03 지원 규격 | SUPPORT_SPEC_OWNER_ADOPTED | E03·E04·E05, REC-PM025-01·02 전부 채택. 지정 PC/내부 목적/OS200%/관측 창 모드·현행 폰트와 표현 범위. 원 관측 한계 유지 |
| R04 아트·구조 | CURRENT_REUSE / CHANGE_CONDITIONAL | 새 필수 이미지0. PR #208 관측 경량화의 실제 구조 영향은 E02~05로 연결. 추가 교체/반응형 채택 시 그 영향만 검증 |
| R05 Windows 후보 | OWNER_PLAY_PACKAGE_DELIVERED / DEV_EXECUTION_PASS | E02~05·E08. 같은 검증 EXE/PCK를 재포장해 Owner에게 전달. DEV 추출 사본4회 exit0, HQ 해시 대조. 새 export NOT_RUN, Owner 실제 플레이 NOT_VERIFIED |
| R06 성능 | DEV_MEASUREMENT_PASS / ACCESS_LIMITED_ACCEPTED | E03·E04·E05. 합의3부하 각3/3. Design 신규 성능 계측 NOT_RUN, 원 DEV 표본 재사용 |
| R07 사용성 | OWNER_DEFERRED / NOT_RUN / NON_BLOCKING_FOR_CURRENT_MVP | OD-PM025-01. 사람2명 모집·일정/관찰 및 과제 준비는 MVP 개발 후 실제 프로토타입 준비 시 Design/HQ 재계획→Owner. PASS 아님 |
| R08 변경 영향 | DEV_REGRESSION_PASS / PLANNING_STATIC_COMPLETE / DESIGN_LIMITED_ACCEPTED | E02·E04·E05·E06. 실제4파일→AC-01/04/08/09·F03·P06/P07. 기존 Stage/VP/MUST 원 증거 유지. HQ가 기존 Stage/AC/VP/MUST 증거와 W09를 취합하여 Owner 인수 결정에 연결 |
| R09 MVP 인수 | MVP_OWNER_FINAL_ACCEPTED | Owner가 지원 권고 전부 채택과 MVP 최종 인수를 직접 결정. #92의 현재 MVP 범위 종료, E08 빌드 전달 완료. 과거 부서 티켓·한계와 승인 이월을 일괄 PASS로 바꾸지 않음 |
| R10 보관·복구 | APPROVED_OPERATIONAL_DEFERRAL | #139 F12-03, NO_BACKUP_REPORTED / RESTORE_NOT_RUN / NOT_SCHEDULED 유지. Owner 지정 시 보관 담당/INF 지원. 현재 새 공통 차단 아님 |

## 2. 고정 소스·실행물

| 근거 | 고정 식별자 |
| --- | --- |
| PR #205 F03 시험본 | head789ee93c4b4e65ca6d8a2e4f064f5c1a751697b3. 제출 동기화 head d71ecf55e804112b828136b19495469259dce36a, main995a097a1cb19eb7344ce9c6671519a929b42fa5. 제품 동등성 근거는 E01 |
| PR #208 | 제출8649bb27a70d5c7e7abb02447f26e07c394dc8f4 / 병합aed6e39362d6e1ced495c687db4301660ac2318a / 동일 tree7b06c5a04c28aa05361f8db2aa0cc330af6fd779 |
| 이후 기준 main | c719843d6075fdc294abdf8682e6210cbee921b4 및 1f48c3bc287efe9ac50c7b56ca3e417f7a9d9aa5는 후속 POST-MVP 기획 문서 변경. 최신 SHA에서 제품 실행을 새로 했다는 뜻이 아님 |
| EXE SHA256 | d34d36f3be1a6c49c56525ae86469b92e4f417ddf0b43cf00dd80c385c4b0562 |
| #208 PCK SHA256 | edad8b0077ba41b246ba2fdc347dc4c2bbdb2d7c10111a9f8b08544fa7912dcc |
| Owner 전달 ZIP | E08 / bd768d84765efcbb929342966890f411d54727ed5ac61e17b2a58cf5720b35dc / 38353605 bytes. 제품 인수 기준 d5415489c4ece4824254e83aa52855ece4b00f57 |
| 이전 #205 PCK | 8fb168a3df89431d2c5ffc161cc748b87cd9b8b36ad42d457104d07d90c23e38. EXE가 같아도 같은 후보로 혼합하지 않음 |

[PR #205](https://github.com/wisberry2022/MetroManager/pull/205), [PR #208](https://github.com/wisberry2022/MetroManager/pull/208), #208 [policy](https://github.com/wisberry2022/MetroManager/actions/runs/46251904492/job/141311789888)·[department-policy](https://github.com/wisberry2022/MetroManager/actions/runs/46251904521/job/141311792735) SUCCESS. 현재 HQ 문서 PR의 CI는 별도로 확인한다.

## 3. 증거별 수용 범위

| ID / 작성·실행 주체 | 연결 범위 | 판정 및 제한 |
| --- | --- | --- |
| E01 Design AGT-DSG-0005 | #205 F03 실제 이름·S08/S12 전체 읽기·키보드·S01 복귀, 제안 화면 ID/동 유지 | 한정 수용. 잠금 읽기는 QA-M03 TEST_ONLY. 오류→동일 ID 복구 독립 GUI NOT_RUN과 자동 근거 보존 |
| E02 DEV AGT-DEV-0004 | #208 3개 소스+1검사, trace 외 동등성·깊은 사본·공급 재정의·정지/명령/보고·복귀 | 회귀7종2,550 PASS(382+363+888+158+309+179+271). R06 15개는382개에 포함. 로드·Windows export PASS. 별도 Session fallback 직접 R06 GUI를 했다고 확대하지 않음 |
| E03 DEV AGT-DEV-0004 | #208 동일 Windows 후보 대표/최대 부하 | 정식 유효7+보완2=9회. 6역59.77~59.89FPS/p95 16.79~16.82ms, 8역59.83~59.93/16.81~16.85, 영업59.63~59.82/16.83~16.86. 각3/3 PASS. P06 정지59.97/16.84·1배속59.98/16.85 별도 진단2회 |
| E04 DEV AGT-DEV-0004 | 변경→AC-01/04/08/09·F03·P06/P07 색인, 제품87파일·실효DPI/client | 제출/병합과87파일 일치. 192DPI·일반1280×720/최대2880×1659. 기존 자동·성능 재사용, 후속 신규 제품 입력/측정 NOT_RUN |
| E05 Design AGT-DSG-0005 | #208 design-pr208-193029, PID35584, 19:30:29~19:43:16 KST·exit0 | 독립 GUI1회 한정 수용. S01/P02 갱신·P06 정지/재개·P07 보고와 실제 키보드 조회→P01→같은 보고/포커스/하단 스크롤 복귀. 로그 미생성으로 원시 QUERY NOT_VERIFIED; 내부 효과는 자동 근거 |
| E06 Planning AGT-PLN-0003 | 실제4파일 diff·고정 후보·회귀·실행별 마감 보고 | R08_STATIC_REVIEW_COMPLETE / RULE_DIFFERENCE_NONE. 새 정책/명세 변경 필요 NONE. 정적 검토이며 새 게임·GUI·성능 실행 NOT_RUN |
| E07 DEV·Design 준비 | R07 정상 재준비·진행/관찰 표 | 준비물 보존. 사람2명 관찰 NOT_RUN, OD-PM025-01에 따라 현재 실행/모집 생략 |
| E08 DEV 포장·실행 / HQ 대조·전달 | PM-025 delivery, EXE/PCK·제품87파일 동일. ZIP 추출 사본 초기 S01/계획/공고·슬롯·종료/재실행 | DEV 4회 exit0·timeout0. 긴 임시 프로필 캐시 ERROR6줄, 짧은 프로필 ERROR0 보존. HQ는 해시/구성 정적 확인·Owner 링크 전달. 새로운 독립 GUI/전체 회귀·export 아님 |

DEV의 구후보 영업2.49~2.73FPS/p95 400.11~433.56ms 미달, timeout·UAC 취소·정지 혼합 제외 표본을 보존한다. 새 표본의 표시 방식 차이와 개통/시각 차이는 기존 결과서에 남아 있다. 전후 동일 입력의 모델 비교로 모든 실행 수치를 동일하다고 주장하지 않는다.

### 실행별 보고·증거 식별

| 실행 | 개통→마감일4 | 서비스/완료 | 운임/운영비 발생·지급 |
| --- | --- | --- | --- |
| #205 game-measure-01 | T5530→T5760 | 230분/1,029 | 102,900/23,000 |
| #208 r06-game / PID7352 | T5541→T5760 | 219분/978 | 97,800/21,900 |
| #208 r06-completion-game / PID3692 | T5554→T5760 | 206분/919 | 91,900/20,600 |
| #208 Design design-pr208-193029 | T5408→T5760 | 352분/1,578 | 157,800/35,200 |

보고키 run--9223371983654222431/day-4 문자열이 여러 실행에서 같다. 후보 PCK+실행 디렉터리/PID·실행시각+사업/보고일·키로 식별한다. 영업 항목 차액을 회사 전체 손익/현금 증가로 전용하지 않는다. DEV 두 보완 로그의 QUERY0과 Design 실제 조회 화면 관측은 별도 증거이며, 후속 화면 수용으로 '실제 조회 전혀 미관측' 상태만 해소한다.

## 4. 제한 보관 원본 식별·해시

공개 정본은 본 HQ 요약과 #92, PR이다. 아래는 Owner/담당 부서가 제한 보관하는 로컬 결과서의 파일명과 HQ가 읽은 바이트의 SHA256이다. 외부에서 열리는 원본 링크나 공개 게시 완료를 주장하지 않는다. 필요 시 보관 담당에게 이 식별자로 확인하며 원본·과거 실패·정정은 보존한다.

| ID | 결과서 파일명 | SHA256 |
| --- | --- | --- |
| E01 | DEV-028_F03_DESIGN_GUI_RESULT.md | 806f10a8d978958568af2089fd811c495ea8c741e2e4018c2238931c7b190c91 |
| E02 | DEV-028_W09_R06_UI_SNAPSHOT_REVIEW.md | 44633b5ea3a72cc0a055c73636e490d7e8e639be06bb4421bdbf10630432f293 |
| E03 | DEV-028_W09_R06_REMEASUREMENT_COMPLETE.md | 9dfa834c57ca7e06458f0dfb90114b864773fe12cd0c6ac909795beb78e156c4 |
| E04 | DEV-028_W09_R08_EVIDENCE_INDEX.md | 1ddd352cf088f10a6462510e3590ecd891abb87d05e4a54b64b34b17a1589ace |
| E04/E07 | DEV-028_W09_R07_START_STATES.md | 225edb16202785e4b33ae2327c7ed9e95e2c4833bf8f884730bf0d69a1643266 |
| E05 | DEV-028_W09_R06_DESIGN_GUI_RESULT.md | 8660c65fbfe7b2f67a652e2eeef2ad179ba142d86cd35ffbbfc68fcc780de50b |
| E06 | PLN-024_W09_R07_R08_EXPECTATIONS.md | 65ba8e461efbc9362416d3394755964c80dcd1e9c1dae52f2ddd8b28ae32ad4d |
| E07 | PM-024_W09_R07_INTERNAL_USABILITY_PACKET.md | 78ae230defc6def1a1ba79ae7e98bd8ed02976cd33df1d81c446249cc5690fbf |
| E08 | package-verification.json | 7780a10e8212a27d41a82640cc023d203b9e68f8e6ae2064a825d7eebde378c3 |
| E08 | 빌드 인계서.md | 255f209095f9a889d0d78d552c239651a252d4d48b6cac4e7b5c8d99b85ed38b |

과거 자료의 공급 대기·GUI 미실행은 작성 시점의 이력이다. 현재 상태는 후속 E05/E06과 Owner 결정에 연결한다.

## 5. 종료와 후속

#92의 F08-01~04는 승인된 MVP 범위에서 종료한다. 사람 대상 사용성 R07과 보관/복구 R10은 완료 실행으로 바꾸지 않고 [PM-026 CARRY-01~03/LIMIT-01~02](PM-026_MVP_FINAL_ACCEPTANCE_AND_DELIVERY.md)에 담당·재개조건을 보존한다. 실제 Owner 플레이·저장 기능·공개 배포를 전달 완료의 의미에 포함하지 않는다.
