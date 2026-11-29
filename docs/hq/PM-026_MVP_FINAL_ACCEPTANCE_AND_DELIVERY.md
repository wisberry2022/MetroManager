# PM-026 — MVP 최종 인수·빌드 전달·F-08 종료

- HQ / AGT-PM-0002 / 2026-11-29 KST.
- 상태: **SUPPORT_SPEC_OWNER_ADOPTED / MVP_OWNER_FINAL_ACCEPTED / OWNER_PLAY_PACKAGE_DELIVERED**.
- 문서 작업 기준 main: `841aa2473536d32e3b3b3dabd8a9c51394cb3aab`. 제품 시험 기준과 인수 기준은 아래처럼 구분한다.
- [W09 최종 증거표](W09_FINAL_EVIDENCE_MATRIX.md), [채택된 지원 권고와 원 이력](PM-025_W09_REVIEW_AND_SUPPORT_RECOMMENDATION.md), [공식 결정·종료 #92](https://github.com/wisberry2022/MetroManager/issues/92#issuecomment-7255242215), [작업·권한](tasks/PM-026_MVP_FINAL_CLOSEOUT.md).

## 1. Owner 결정과 적용 범위

Owner는 HQ 대화에서 **지원 규격을 권고안대로 모두 채택하고 이번 단계로 MVP를 최종 인수**했으며, 현재 제품을 직접 플레이할 빌드로 전달하도록 지시했다. 이어 MVP 최종 인수·빌드 전달 결과의 HQ 문서/#92 반영, 종료 가능한 이슈 처리와 이번 Commit·Push·PR·main 병합을 승인했다. 결정의 공개 연결은 #92 후속 HQ 기록이며 본 문서는 결정의 기록이지 에이전트의 자체 승인서가 아니다.

- REC-PM025-01·02: **OWNER_ADOPTED**. 지정 Windows PC·내부 검토/Owner 플레이, OS 200%, 관측 일반창 client 1280×720 / 최대화 2880×1659px, 현행 Godot 기본 폰트·fallback과 draw/Control·배치를 채택했다. 최대화 Godot viewport 1152×663과 Win32 client를 구분한다. 세부 환경·한계는 PM-025 §3~4를 그대로 적용한다.
- W09-R09: **MVP_OWNER_FINAL_ACCEPTED**. PR #212 당시의 지원 규격/MVP 인수 대기는 이후 Owner 결정으로 해소됐다. 문서 병합 자체를 제품 승인으로 간주한 것이 아니다.
- Stage 1/2/3 DONE, DI-03 제품 수용, DEV-027 DONE, S3-11/12 Owner 인수, F03 제품 적용과 Track A/B 원 판정은 유지한다.
- 현재 MVP 범위의 인수·전달은 완료다. 타 부서 티켓 원본을 HQ가 덮어쓰거나 새로운 제품·Git 포괄 권한을 만들지 않는다. 공개 Release/외부 배포나 임의 PC·배율의 지원 확정으로 확대하지 않는다.

## 2. Owner 플레이 패키지와 증거 계보

DEV / AGT-DEV-0004가 기존 검증 Release를 포장하여 HQ에 전달했고, HQ가 ZIP·실행 안내 링크를 Owner에게 제공했다. **전달 완료**이며 Owner의 실제 다운로드·플레이 여부는 **NOT_VERIFIED**다. 새 빌드를 만들거나 최신 main에서 전체 플레이를 다시 했다고 기록하지 않는다.

| 구분 | 고정 근거 |
| --- | --- |
| 제품 시험본 | PR #208 제출 `8649bb27a70d5c7e7abb02447f26e07c394dc8f4`, 병합 `aed6e39362d6e1ced495c687db4301660ac2318a` |
| Owner 인수 기준 | PR #212 반영 main `d5415489c4ece4824254e83aa52855ece4b00f57` |
| DEV 포장 대조 | 위 제출/병합/인수 기준 및 `efc3b177c0184bb203abeb440494bafe69d4df64`의 제품 87/87과 후보 manifest 일치 |
| HQ 후속 확인 | 시험본 이후 작업 기준 `841aa2473536d32e3b3b3dabd8a9c51394cb3aab`까지 변경은 docs/뿐. 최신 POST-MVP 기획을 현재 제품 구현으로 간주하지 않음 |
| 실행 형식 | Godot 4.7.2 stable ed1daf0bf, Windows Internal x64 Release, PE AMD64, 외부 PCK. 기존 EXE/PCK 재포장; 새 export NOT_RUN |
| 전달 파일 | MetroManager_MVP_Windows_x64.zip. 압축 해제 후 MetroManager.exe 실행, MetroManager.pck를 같은 폴더에 유지. Godot 설치 불필요 |
| 현재 제품 제한 | 진행 저장·불러오기 미지원. 종료 후 재실행하면 새 게임. Owner 개인 플레이는 이월된 사람2명 사용성 검토의 재개가 아님 |

| 파일 | 바이트 | SHA256 |
| --- | ---: | --- |
| MetroManager_MVP_Windows_x64.zip | 38353605 | `bd768d84765efcbb929342966890f411d54727ed5ac61e17b2a58cf5720b35dc` |
| MetroManager.exe | 109268480 | `d34d36f3be1a6c49c56525ae86469b92e4f417ddf0b43cf00dd80c385c4b0562` |
| MetroManager.pck | 309052 | `edad8b0077ba41b246ba2fdc347dc4c2bbdb2d7c10111a9f8b08544fa7912dcc` |

ZIP에는 위 EXE/PCK와 한국어 실행 안내만 있다. 실제 패키지는 Owner/HQ/DEV의 제한 로컬 보관이며 공개 Git 다운로드/Release 게시물이 아니다. 개인 절대 경로·원시 화면·바이너리는 Git에 넣지 않는다. 보관 식별자는 `PM-025 delivery / MetroManager_MVP_Windows_x64.zip`이다.

| 검증 주체·범위 | 결과와 한계 |
| --- | --- |
| DEV 패키지 검사 | ZIP CRC·추출3파일 해시, PCK 메인 씬·필수 데이터5개 검사 PASS. 제품87파일 대조 PASS |
| DEV 실제 추출 실행 | S01·온빛역·계획 편집, 정지·최대화, B01/B02 공고·P-A/P-B 제안 슬롯, 재실행 빈 계획 확인. 4프로세스 exit0 / timeout0 |
| DEV 로그 한계 | 긴 임시 프로필 재실행에 셰이더 캐시 ERROR6줄 보존. 짧은 임시 프로필 최초/재실행 ERROR0. 초기화·표시·종료 완료. 원인 일반화나 모든 로그 무오류 주장은 하지 않음 |
| HQ 직접 확인 | 전달 ZIP/EXE/PCK SHA256 재계산 일치, 구성·안내/인계서·검증 JSON 정적 대조. 새 제품 실행은 NOT_RUN |
| 기존 검증 재사용 | PR #208 자동7종2,550개·로드/export PASS, 성능3부하 각3/3 PASS, Design 국소 GUI 한정 수용, Planning 의미 차이 NONE |
| 신규 실행 구분 | 이번 HQ 게임 자동·Godot 로드·플레이/GUI·빌드/export·성능·사용성·복구 각각 NOT_RUN. DEV 포장 실행을 Design 독립 GUI나 전체 자연 완주로 집계하지 않음 |

제한 원본 `package-verification.json` SHA256 `7780a10e8212a27d41a82640cc023d203b9e68f8e6ae2064a825d7eebde378c3`, `빌드 인계서.md` SHA256 `255f209095f9a889d0d78d552c239651a252d4d48b6cac4e7b5c8d99b85ed38b`. 기존 부서 결과 원본·해시는 W09 E01~07에 유지한다.

## 3. #92 F08-01~04의 MVP 종료 판정

전체 OPEN 이슈 조회에서 #92 한 건을 확인했다. 다음 처분으로 현재 승인된 MVP 범위의 미결은 해소됐으며 Owner의 이번 종료 지시에 따라 #92를 completed로 종료했다(2026-11-29 KST). 과거 요청·댓글의 OPEN/PENDING·NOT_RUN은 당시 이력으로 보존한다.

| 원 협의 | 종료 근거 | 남길 경계 |
| --- | --- | --- |
| F08-01 환경·폰트·배율 | REC-PM025-01·02 전부 채택, 실제 장비/DPI/client와 기존 접근 관측 연결 | 다른 PC/배율·보편 최소 사양·전 Unicode/fallback 파일 권리 인증으로 확대하지 않음 |
| F08-02 렌더링·아트 | 승인된 현행 draw/Control·기본 폰트/배치 유지. 필수 신규 이미지0 | 미채택 새 아트·필터·폰트·반응형을 완료했다고 하지 않음. 채택 시 영향 범위만 후속 검증 |
| F08-03 지도·입력·이름 | 승인12행 PR #205 실제 적용·Design 한정 수용, PR #208 영향 수용과 기존 Stage3 근거 재사용 | TEST_ONLY·독립 오류/복구 GUI NOT_RUN·C01~05 등 원 관측 한계 유지 |
| F08-04 적용·재사용·성능 | 현행 구조와 PR #208 최적화 수용, Windows 후보/패키지, 합의3부하 각3/3 PASS와 Owner MVP 인수 | 전 장면/장기 부하·공개 배포 성능 보장 아님 |

#92의 최초 기술 회신·공급·규격·MVP 연결 창구 역할은 종료한다. 모든 미래 개선을 삭제하거나 이월을 PASS로 바꾸는 처분은 아니다. 현재 별도의 즉시 실행할 필수 미결 이슈는 발견하지 못했으며, 승인 이월은 아래 ID로 추적한다.

## 4. 후속 이월·관측 한계 보존

| ID | 상태·후속 | 담당·재개 조건 |
| --- | --- | --- |
| CARRY-01 / R07 | OWNER_DEFERRED / NOT_RUN / NON_BLOCKING_FOR_CURRENT_MVP. 실제 사람2명과 동 수요·회사 심사/탈락 등 사용성 과제 준비, 외부 검토 판단 이월 | Design/HQ가 MVP 후 실제 프로토타입 준비 시 목적·표본·일정·비용을 다시 상정, Owner 승인 후 실행. 현재 모집·외부 비용 집행 없음 |
| CARRY-02 / R10 | #139의 APPROVED_OPERATIONAL_DEFERRAL. NO_BACKUP_REPORTED / RESTORE_NOT_RUN / NOT_SCHEDULED | Owner 지정 보관 담당, INF 지원/HQ 조정. 실제 백업·복구 검증을 수행하면 해당 행 갱신. 패키지 전달을 백업·복구 PASS로 전용하지 않음 |
| CARRY-03 / 확장 | 새 지원 PC/배율·폰트/아트·UI 개편·외부 배포는 현재 지원 범위 밖. 미채택 구현을 현재 의무로 추가하지 않음 | Owner가 별도 범위 채택 시 HQ가 DEV/Design 적용·검수 경로와 필요한 승인 연결 |
| LIMIT-01 / 증거 | Design 원시 QUERY NOT_VERIFIED, 실제 조회/복귀는 화면·내부 효과는 자동 근거. C01~05·과거 NOT_CAPTURED/실패/제외 보존 | 새 결함·실제 변경 영향·증거 신뢰성 문제가 확인된 행만 해당 부서 재검토 |
| LIMIT-02 / 실행 | 패키지 긴 임시 프로필 캐시 ERROR6줄, 저장/불러오기 미지원, Owner 직접 플레이 여부 NOT_VERIFIED | Owner 플레이 중 문제가 관측되면 DEV가 같은 패키지·환경·로그로 좁혀 확인. 원인·신규 수정 승인은 현재 만들지 않음 |

현재 이월은 이 문서와 W09 R07/R10, 원 #139 기록을 통해 보존한다. 신규 작업이 구체화될 때 담당·승인·수용 조건을 갖춘 후속 티켓으로 분리한다. POST-MVP 기획을 소급하여 인수된 MVP 필수로 편입하지 않는다. 게임 명세 변경 필요 NONE.
