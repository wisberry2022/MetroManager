# Planning Agent — 신규 주제 배정 및 일괄 등록 양식

- ID: INF-PLN-TOPIC-TEMPLATE / v1.0 / 2026-11-29 / TEMPLATE_ONLY / INF-016.
- 적용: Owner가 즉시 착수 방식으로 선택한 일부 기획 에이전트의 신규 독립 주제. [정책](AGENT_HEALTH_POLICY.md)·[전환 규정 §7](agents/REGISTRY_TRANSITION_RULES.md#planning-topic-start)을 따른다.
- 이 빈 양식·예시는 ID 예약·임명·Git 승인·실제 등록 완료가 아니다. 실제 배정은 Owner 지시에 따른다.

## 1. Owner의 최소 배정 정보

| Agent-ID | 담당 주제·범위 또는 해당 업무 지시/티켓 참조 |
| --- | --- |
| [Owner가 중복 없이 지정한 신규 ID] | [주제·범위] |

기존 업무 지시에 두 정보가 있으면 이 표를 별도로 작성할 필요가 없다. 여러 에이전트를 같은 목록으로 지정할 수 있다. 해당 에이전트는 즉시 공통 지침·기획 README·주제별 승인 원본을 확인하고 조사·초안을 시작한다. 전체 인계서·전임·Handoff ID·ACHC·T1~T10·INF/HQ 착수 승인·동일 Owner 배정 재승인·등록부 병합을 기다리지 않는다.

별도 시작 효력, 제외 범위 또는 Git 권한이 지정됐다면 원 지시를 함께 참조한다. ID만으로 Git 권한·기획안의 최종 승인을 만들지 않는다. 실제 기존 담당 교체에는 [통상 인계 양식](AGENT_HANDOFF_TEMPLATE.md)을 사용한다.

## 2. 최초 작업에 연결할 정보

에이전트는 최초 작업 기록에 새 ID·담당 주제·Owner 배정 참조·직접 확인한 main SHA와 승인 원본·미확인을 남긴다. 별도 착수 승인 회신을 기다리지 않는다. 업무 기록은 REGISTRY_RECORD_PENDING과 실제 등록 완료를 구분한다. 실제 시작 시각을 남길 수 있으면 직접 확인된 값을 기록하고, 확인하지 못한 시각은 NOT_RECORDED로 둔다.

## 3. INF의 후속 기록 — 착수 전 제출란이 아님

아래는 INF가 Owner 배정 목록과 원 지시를 근거로 채운다. 신규 에이전트에게 중복 작성·등록 신청을 요구하지 않는다. 제한 원문 위치·개인 정보는 공개 PR에 옮기지 않고 최소 결정 참조만 사용한다.

| ID·주제·Owner 배정 참조 | 세대·predecessor·주제별 scope | 지정 효력·시각 근거 | 실제 원본 확인 / 실제 시작 시각 | 등록 상태·미확인 입력 |
| --- | --- | --- | --- | --- |
| [확정 배정만] | 신규 독립 역할: 1 / null / [scope] | [확정 ISO 8601 또는 NOT_RECORDED와 필요한 근거] | [각각 확인값 또는 NOT_RECORDED] | REGISTRY_RECORD_PENDING |

- ID 중복 대조: 최신 main·registry blob / 열린 등록 PR / Owner 미반영 배정 목록과 확인 시각.
- 즉시 착수 지시의 정확한 시각·시간대를 원문에서 확인할 수 없으면 필요한 정보만 후속 확인한다. commit·merge 시각을 대입하거나 새 ACTIVE 행에 임의 null을 넣지 않는다. 해당 기록 보완을 이미 승인된 조사·초안의 추가 착수 조건으로 만들지 않는다.
- 세션 종류가 확인되지 않으면 UNCONFIRMED. 독립 역할에 전임 종료·후임 인수시험 근거를 만들지 않는다.
- 같은 batch에 포함한 ID 목록 / 누락·보류 ID와 사유·필요 입력 / 후속 담당: INF.
- 실제 배치 등록의 작업 티켓·브랜치·유효 Git 권한 근거.

| 배치 티켓 | 대상 ID별 기록 상태 | base·registry blob / 제출 head | 기록 시각·작성자 | PR·merge SHA·main 확인 시각 |
| --- | --- | --- | --- | --- |
| [승인 범위의 INF 티켓] | REGISTRY_RECORD_PENDING / REGISTRY_RECORDED | | | |

main의 해당 행·효력 시각·PR·merge SHA를 확인한 ID만 REGISTRY_RECORDED로 바꾼다. 실제 착수 시각 확인 여부와 등록 반영 여부를 따로 남긴다. 번호 공백·충돌·일부 누락은 숨기거나 재번호화하지 않으며, 다른 행의 완료로 대신하지 않는다.

정정은 이전 값·새 값·사유·Owner 근거·티켓/PR/SHA를 연결해 남긴다. 세션 소실 시 배정 기록과 공식 산출물을 복구 근거로 사용하고, 접근 불가능한 내용은 UNKNOWN/NOT_VERIFIED로 남긴다.
