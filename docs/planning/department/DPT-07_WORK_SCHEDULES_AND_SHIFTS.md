# DPT-07 · 근무제 및 교대근무

2026-12-13 KST · v1.0 · Planning AGT-PLN-0030 · PLN-077 · POST-MVP

OWNER 승인 · A~G 100건 모두 B안 · H 12건 채택 · 누적 561건. 범용 기획이며 제품 적용은 별도다.

[티켓](../tasks/PLN-077_DPT07_WORK_SCHEDULES_AND_SHIFTS.md) · [결과](../tasks/PLN-077_RESULT.md) · [결정](DPT-07_DECISION_INDEX.md) · [통합](DPT-07-H_INTEGRATION_REVIEW.md) · [검증](DPT-07_EXPECTED_VALIDATION.md) · [미결](OPEN_QUESTIONS.md#dpt-07-followups) · [의존성](DEPENDENCIES.md)

| 모듈 | 건수 | 결정 범위 |
|---|---:|---|
| [A · 근무제 기본 체계](DPT-07-A_BASICS.md) | 8 | DPT-DEC-0462~0469 |
| [B · 일반 근무제](DPT-07-B_REGULAR_WORK.md) | 12 | DPT-DEC-0470~0481 |
| [C · 교대근무 체계](DPT-07-C_SHIFT_ROTATION.md) | 14 | DPT-DEC-0482~0495 |
| [D · 근무표 및 인력 배치](DPT-07-D_ROSTER_AND_ASSIGNMENT.md) | 16 | DPT-DEC-0496~0511 |
| [E · 교대 및 운영 공백](DPT-07-E_HANDOVER_AND_GAPS.md) | 16 | DPT-DEC-0512~0527 |
| [F · 직원 관리 연계](DPT-07-F_EMPLOYEE_INTEGRATION.md) | 16 | DPT-DEC-0528~0543 |
| [G · 근무제 변경 및 예외](DPT-07-G_CHANGES_AND_EXCEPTIONS.md) | 18 | DPT-DEC-0544~0561 |

## 근무표를 실제 운영에 적용하는 순서

1. 업무마다 유효한 조직·직무 설정과 승인된 임시 대체 관계를 찾는다. 적용 전의 확정 의무와 변경 권한을 먼저 확인한다.
2. 운영 구간별로 필요한 자리와 독립 자격을 확인하고 직원별로 겸임·대기·이동·휴식·인계를 합쳐 검증한다. 불가능한 배치를 확정하지 않고 부족 시간과 범위를 보여 준다.
3. 교대 예정, 실제 배치, 진행 업무 인수, 의무 해제를 따로 기록한다. 대체자가 와도 필요한 인수를 마치지 않았다면 진행 업무의 이전은 미완료다.
4. 실제 고유 의무에서 야간·휴식·비용을 판정한다. 근무표 확정은 출근이나 지급 증거가 아니다. 과거 책임·기한·비용을 유지하고 변동된 미래 일정만 다시 검증한다.

## 해석 사례

22시 필수 3명 중 1명이 결근했다. 21:40 호출 수락, 22:20 도착, 22:30 인수 완료라면 기존 담당자가 30분간 적격 상태로 실제 연장한 경우에만 그 연장으로 공백을 메운다. 미연장 시 담당 충족과 진행 업무 인수를 각각 판정한다. 기존 담당자의 다음 휴식은 실제 해제부터 계산한다.

시간 만족도는 유효한 비교 기준 40시간·실제 32시간이면 EMP-04-B의 H=+4다. 압축형 40시간은 0이다. 최종 만족도 변화량으로 쓰지 않는다. 비교 기준 미정은 보류한다.

제품 기대 검증 100건은 NOT_RUN이다. 기존 MVP·C01·EMP·회사 상태·REG/RIF·세이브와 코드·UI·릴리스는 변경하지 않는다.

Agent-ID: AGT-PLN-0030
Task-ID: PLN-077
