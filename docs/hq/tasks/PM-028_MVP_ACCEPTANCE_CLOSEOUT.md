# PM-028 현 단계 Windows MVP 인수 종료 기록

HQ / AGT-PM-0004 · 2026-12-13 KST · 승인자 Owner · 문서 제출 상태 REVIEW

## 결정과 작업 범위

Owner는 2026-12-13 HQ 대화에서 6-2 통합 성능 검증 예외를 인정하고 현 단계의 MVP 인수 과정을 종료했다. 관련 이슈에 결정을 기록하고 필요한 산출물을 작성해 원격 main에 병합하도록 지시했다. [공개 결정 기록](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7663089469)과 [PM-027 실행안](../PM-027_POST_MVP_DESIGN_RESET_BRIEF.md)을 기준으로 삼는다. 원 지시는 HQ의 해당 일자 인수 종료 대화에 보관한다.

- 대상은 `wisberry2022/MetroManager`의 [#227](https://github.com/wisberry2022/MetroManager/issues/227), [#222](https://github.com/wisberry2022/MetroManager/issues/222)와 `docs/hq/`의 인수 기록·색인·티켓·결과·출처다. 문서 기준 main은 `db76ed7c52cf8d4def3783e3a0454151e0d143fd`, 제품은 [DEV-039 / #307](https://github.com/wisberry2022/MetroManager/pull/307)이다.
- 이번 지시에 따른 실행 범위는 결정 게시, 종료 근거 대조와 두 이슈의 순차 종료, `codex/PM-028-mvp-acceptance-closeout`의 HQ 문서 커밋·일반 푸시·PR 제출, 필수 검사 통과 후 main squash 병합과 확인까지다. 완료 또는 Owner 철회 시 종료한다.
- 제품·게임 명세·타 부서 원본·등록부·CI 변경, 재시험, 새 단계 착수, 다른 PR 병합, 공개 릴리스·배포는 제외한다. 이전 티켓의 Git 권한은 사용하지 않는다.

## 수용 기준

1. [인수 종료 기록](../PM-028_MVP_ACCEPTANCE_CLOSEOUT.md)에 고정 빌드, 적용표, 관련 PR과 부서 판정, 시각 차이와 검증 한계를 연결한다. 성능 예외와 사용성 이월의 범위·담당·재개 조건을 구분한다.
2. HQ 색인에서 이번 종료 결정과 PM-026의 기존 인수 이력을 구분한다. 로컬 정책·문서·출처 검증과 제품 시험의 실행 여부를 [결과](PM-028_RESULT.md)에 기록한다.
3. 제출 head의 `policy`와 `department-policy`, 리뷰 상태, 병합 SHA와 트리를 확인한다. #227의 종료 판단을 먼저 기록하고, #222의 직계 5단계 완료를 대조한 뒤 통합 종료를 기록한다. 최종 처리 결과는 두 이슈와 PR에서 확인한다.
