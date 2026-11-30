# PM-027 — 제출·검증 결과

- HQ / AGT-PM-0002 / 2026-11-29 KST / OWNER_GIT_MERGE_AND_DISPATCH_AUTHORIZED.
- 기준 main `28a7c84f05233b153a12dc344e34e9a4126de063`.
- [결정·착수안](../PM-027_POST_MVP_DESIGN_RESET_BRIEF.md), [부서 요청서](../requests/PM-027_DESIGN_RESET_DEPARTMENT_REQUESTS.md), [범위·승인](PM-027_POST_MVP_DESIGN_RESET.md).

## 변경과 검증

HQ README에 현재 재선정 업무를 연결하고 결정·착수안, 부서별 실제 준비 요청, 티켓·결과·REPORT_ONLY 출처를 제출한다. 기존 DSG-006의 MVP 후 개편 가능 조건, DSG-007/008 참조와 현재 S01/지도/P07 구조를 정적으로 대조했다. 과거 디자인 원본·MVP 수용·제품 코드와 공유 데이터2개는 보존한다.

첫 로컬 준비본3개는 doctor/check(909파일/71 GDScript)·상대 링크14개·UTF-8/LF 검사를 통과했다. 이번 제출본은 doctor/check PASS(911파일/71 GDScript), HQ 산출물5개+출처1개·상대 링크53개·표3개·UTF-8/LF·기존 MVP README 본문 보존·diff --check를 확인했다. commit 후 fetch/preflight와 제출 head의 policy·department-policy는 별도로 확인한다. 실제 제출/병합 SHA·tree와 세 부서 요청 전달 결과는 PR/HQ 후속 보고에 연결한다.

등록부의 AGT-DSG-0005·AGT-DEV-0004·AGT-PLN-0003 ACTIVE와 현재 세션 목록을 대조했다. 이는 실제 신원 인증이나 개별 Git 권한 자동 승계가 아니다. 병합 후 디자인 시안 제작·DEV 기술/적용 검토·Planning 의미 대조 요청을 발송한다. 문서 작성 시점에 실제 시안 제작/선택·제품 적용·부서 수신 완료를 선취하지 않는다.

게임 자동·Godot 로드·플레이/독립 GUI·빌드·성능·사용성은 각각 NOT_RUN. 게임 명세 변경 필요 NONE. 디오라마 방향 폐기는 Owner 결정이며 새 콘셉트는 아직 미선정이다.

## 2026-11-30 5단계 실행 범위 개정

- 기준 main `23cc8136a34bcd1a985eaf91e28f5f99db9bfc7b` / 브랜치 `codex/PM-027-design-system-execution` / OWNER_REVISION_GIT_MERGE_AND_DISPATCH_AUTHORIZED.
- 최초 PR #217은 병합·세 부서 요청 전달까지 완료했다. 위 2026-11-29 검증은 최초 제출 이력이며, 이번 개정 검증과 구분한다.
- 변경: 착수안 DR-01~05에 공통 요소·버전 있는 디자인 시스템·실행되는 Godot 컴포넌트·MVP 적용의 산출물과 완료 조건을 분리했다. 부서 요청서 §6과 README, 작업 티켓의 현재 승인 범위를 갱신했다. 기존 시안/검토는 재사용하고 S01·P07 최소 공통 구현부터 실제 화면에서 확인한 뒤 확장한다.
- 변경 파일: HQ 착수안·README·요청서·티켓·본 결과·PROVENANCE 총6개. 게임 소스·타 부서 문서 변경 없음. 공용 main의 미커밋 DATA2개와 기존 로컬 개정본을 보존했다.
- 검증: 현재 worktree의 doctor/check PASS(files=922, GDScript=71). HQ6파일 UTF-8/LF·상대 링크/앵커57개·표4개·git diff --check·기존 MVP README 본문 보존 및 출처5개 blob 대조 PASS. 커밋 후 fetch/preflight, 제출 head의 필수 CI, 병합 SHA·tree와 부서 발송 결과는 PR의 후속 기록에서 확인한다.
- 게임 자동 검사·Godot 로드·플레이·제품 독립 GUI·빌드/export·성능·사람 사용성: 각각 NOT_RUN, HQ 문서 변경이므로 실행하지 않음. 게임 명세 변경 필요 NONE.
- 유지: 디오라마 방향 폐기, 기존 MVP 최종 인수·플레이 전달·#92 종료·사용성 이월. 5단계 범위의 승인/게시가 특정 시안 채택, 각 부서 Git 포괄 승인, 새 제품 구현·독립 수용의 완료를 뜻하지 않는다.
- 출처: PROVENANCE는 이번6파일 중 자체를 제외한 HQ5파일의 현재/기준 blob을 보고한다. 최초 출처는 PR #217의 고정 커밋에 보존한다. REPORT_ONLY이며 신원 인증/실행 권한을 만들지 않는다.

원격 main의 protected=true를 조회했다. 연결 GitHub App의 branch-protection 상세 읽기는403으로 거부되어 세부 보호 설정은 NOT_VERIFIED이며, 이번 실제 제출 head의 두 필수 CI와 서버 병합 결과를 별도로 확인한다. 로컬 doctor는 보호 설정/승인/신원 인증을 대신하지 않는다.
