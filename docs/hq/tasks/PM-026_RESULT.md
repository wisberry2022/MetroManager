# PM-026 — 검증·제출 결과

- HQ / AGT-PM-0002 / 2026-11-29 KST.
- 작업 기준 main `841aa2473536d32e3b3b3dabd8a9c51394cb3aab`. 제출 부모는 후속 POST-MVP 기획3파일을 포함한 `c3c49b5de621a4c0784c7a082b3af07aca1db1c9`다. 미게시 HQ 커밋만 무충돌 재배치했고 제품/증거 판정은 동일하다.
- [작업·권한](PM-026_MVP_FINAL_CLOSEOUT.md), [최종 인수·전달 기록](../PM-026_MVP_FINAL_ACCEPTANCE_AND_DELIVERY.md).
- 제출/병합 SHA·필수 CI·최종 이슈 상태는 본 PR과 [#92 후속 기록](https://github.com/wisberry2022/MetroManager/issues/92)에 연결한다. 이 파일은 제출 시점 결과다.

## 변경 효과

Owner의 지원 규격 전부 채택과 MVP 최종 인수, DEV 패키지 공급/HQ Owner 전달을 현재 정본에 반영했다. #92 종료 근거를 F08-01~04로 대조하고 사용성·백업/복구 이월과 기존 관측 한계를 보존했다. 제품·타 부서·CI/정책 변경0이며 원본 바이너리와 개인 경로는 제출하지 않는다. 정확한 HQ 변경 경로/출처는 PM-026_PROVENANCE.json에 기록한다.

## 검증

| 검사 | 결과·범위 |
| --- | --- |
| 원격 상태 | OPEN 이슈 조회 #92 1건, 공개 PR/Owner 결정·부서 증거 대조 후 #92 completed 종료. 기존 이후 main 차이는 docs/뿐 |
| 패키지 | ZIP/EXE/PCK SHA256 대조 일치, ZIP3파일 구성·안내/DEV JSON/인계서 확인. DEV 실제 4프로세스 exit0와 HQ 정적 확인을 구분 |
| 작업 격리 | 새 HQ worktree, 공유 main 및 기존 미커밋 데이터2개 보존. fetch와 venv junction은 sandbox 접근 실패 후 승인된 재시도로 정상 처리, 검사 우회 없음 |
| 로컬 정책 | doctor/check PASS(903파일/71 GDScript, 출처 파일 추가 전), diff --check PASS. HQ9파일·상대링크72개·표28개·UTF-8/LF·과거 본문 보존·ZIP CRC/추출3해시 대조 PASS |
| 원격 보호 | main protected=true·policy/department-policy 필수 문맥 확인. 세부 보호 API는 연결 앱 권한403으로 NOT_VERIFIED; doctor/출처 보고를 원격 권한 인증으로 쓰지 않음 |
| Git·CI | Owner 승인 범위의 commit/push/PR/squash. commit 후 preflight, 제출 head의 policy·department-policy와 병합 tree/원격파일을 확인해 PR/#92에 실제 결과 기록 |
| HQ 게임 자동·로드·플레이/GUI | 각각 NOT_RUN |
| HQ 빌드/export·성능·사용성·복구 | 각각 NOT_RUN |

게임 명세 변경 필요 NONE. 승인된 사용성/보관 이월 및 미확인 증거는 유지한다. 공개 Release/외부 배포는 수행하지 않는다.
