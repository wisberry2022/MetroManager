# PLN-055 · C01 누적 미지급 임금의 일자별 정산 대조 공식 게시

2026-12-05 KST · 담당 기획 AGT-PLN-0009 · 승인자 OWNER · 제출 시점 상태 REVIEW

- 목적은 S~U에서 승인한 6건(S=B, T=ABB, U=BA)을 두 정기 회차의 정산 대조에 반영하는 것이다. OWNER는 공식 티켓·기획 명세·색인과 커밋·푸시·PR·CI 및 필수 검사와 리뷰 요건 충족 후 main squash 병합을 승인했다.
- 기준 main `4912248bf3b4fa304570c45c145f3ebc82474fad`, 브랜치 `codex/PLN-055-c01-payroll-arrears`. 선행 명세는 [임금 지급·이의](../employee/C01_EMP_PAY_AND_OBJECTIONS.md) 및 [첫 정기 지급 대조](../employee/C01_EMP_DAY_CLOSE_PAYROLL.md) v1.0이다.
- 산출물은 [명세](../employee/C01_EMP_PAYROLL_ARREARS.md), [정책·검증 색인](../employee/C01_EMP_PAYROLL_ARREARS_DECISION_INDEX.md), [직원 기획 진입점](../employee/README.md), 본 티켓 및 [검토 결과](PLN-055_RESULT.md)다.
- 수용 조건은 승인 6건·고유 사례 19건 대조, 시간 순서·부족액·원래 발생액 대조와 중복 방지의 정적 검산, 보호된 PR의 검사·리뷰 충족과 병합 트리 확인이다. 새 임금 규칙·제품 구현·플레이 테스트는 범위 밖이다.

Agent-ID: AGT-PLN-0009
Task-ID: PLN-055
