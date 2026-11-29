# PM-025 — 검증·제출 결과

- HQ / AGT-PM-0002 / 2026-11-29 KST.
- 기준 main 1f48c3bc287efe9ac50c7b56ca3e417f7a9d9aa5.
- 제출 준비 중 main4102152e4a3b4052acd8c3a7bd73cc1efdf0bba2의 POST-MVP 기획3파일을 보존하여 미게시 단일 커밋을 재배치했다. HQ 변경/제품 검수 내용은 동일하며 provenance base는 실제 제출 부모에 연결한다.
- 상태 DOCUMENT_REVIEW / OWNER_GIT_AND_MERGE_AUTHORIZED. 실제 제출·병합 SHA와 CI는 본 PR 및 #92 병합 후 기록에서 확인한다.
- [작업·승인](PM-025_W09_REVIEW_CLOSEOUT.md), [결정 #92](https://github.com/wisberry2022/MetroManager/issues/92#issuecomment-7254800267).

## 변경 효과

실제 이름 적용·Windows 실행·성능/회귀·부서 검수와 사용성 이월을 W09 현재 표에 연결했다. 지정 PC의 관측 환경과 기본 폰트 유지 권고를 작성했으며 최종 규격/MVP 승인과 구분했다. Stage3 원 증거는 보존하고 W09 후속 진입점만 추가했다. 원본 로컬8개 결과서의 해시·범위·실행자를 공개 HQ 요약에 연결하고 개인 경로·비공개 대화는 게시하지 않는다.

정확한 경로는 PM-025_PROVENANCE.json에 기록한다. 제품·다른 부서 파일·CI/정책 수정0, 공유 사본의 미커밋 데이터2개 보존.

## 검증 구분

| 검사 | 상태 |
| --- | --- |
| 원격·부서 근거 | #92·PR #205/#208·main 및 제품 이후 문서 차이 확인, 로컬 결과서8개 해시 대조 |
| 장비 읽기 | Windows11 Home/26200·CPU·RAM 읽기 전용 확인. 최초 sandbox CIM 접근 실패 후 승인된 읽기 재시도 성공. 게임 실행 당시 환경 전체 재측정 아님 |
| 로컬 환경 | 격리 worktree의 기존 가상환경 연결·policy.py doctor PASS |
| 문서 정책·링크·표·보존 | policy.py check PASS(886파일/71 GDScript, manifest 추가 전), diff --check PASS. HQ9경로·상대링크63개·Markdown 표23개·UTF-8/LF 및 기존 Stage3 본문/PM-024 최초 계획·요청 보존 대조 PASS. 검증 스크립트의 공백 줄 정규화 오류를 수정한 뒤 원본문 비교 통과 |
| Git/CI/병합 | 승인 범위에서 수행. 정확한 head/main·CI·tree 검증은 PR/#92 후속 기록 |
| HQ 게임 자동·Godot 로드·플레이/독립 GUI | 각각 NOT_RUN |
| HQ Windows export·성능·사용성·복구 | 각각 NOT_RUN |

게임 명세 변경 필요 NONE. 운영상 사용성 필수 범위는 Owner 결정으로 이월됐다. 최종 지원 권고 채택·MVP/DEV-028 최종 DONE·#92 종료는 별도다. provenance는 REPORT_ONLY이며 신원·승인 인증이 아니다.
