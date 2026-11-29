# MetroManager AI Infrastructure — 문서 진입점

- 관리 작업: INF-001, INF-009, INF-016 / 문서 버전 v1.3 / 개정 2026-11-29
- 상태: INF-009의 통상 인계·후속 등록 규정을 유지하며, [INF-016](tasks/INF-016_PLANNING_TOPIC_START.md)의 선택된 기획 에이전트 즉시 착수·INF 일괄 등록을 추가한다. Owner 정책 승인 완료; INF-016의 main 반영 여부는 해당 PR의 실제 병합 기록을 따른다.
- 소관: INF (AI Infrastructure Manager), 공식 경로 `docs/infra/`
- 최초 작성 기준 main: `0303a929b682efb8c75b20eed2994b3a36ecafae` (DEV-007 INF 정책 등록 반영)
- 참고: `AGENTS.md`, `docs/engineering/DEPARTMENT_WORKFLOW.md`, `docs/engineering/INF_ONBOARDING.md`, `docs/hq/PM-008.md`

## 책임과 경계
INF는 ChatGPT·Codex 세션의 **컨텍스트 건전성, 지식 연속성, 인계 양식·등록 이력·예외 복구**를 관리한다. 통상 교체는 Owner 최초 지시 → 인계서 전달 → 후임 원본 확인·업무 시작으로 진행하며 INF·HQ·Owner의 별도 인수 승인을 기다리지 않는다. 후속 등록은 Owner가 직접 수행하거나 지정·승인한 담당자에게 맡길 수 있다. Owner가 직접 담당하면 INF는 중복 등록하지 않고 요청 시 정합성 확인·복구를 지원한다. PM의 Stage·우선순위·의존성 조정, 기획의 규칙, 디자인의 UI/아트, 개발의 코드·Convention의 도구 구현을 대행하지 않는다. Owner는 최초 지시에서 후임·효력 시각·권한 이전을 정하며 main 병합·릴리스는 해당 승인 범위를 유지한다.

공식 업무 근거 우선순위: Owner 승인 원문 → Git의 승인 명세(경로·버전·SHA) → 승인 티켓 → 검토 중 문서 → 대화·메모리. **최신 HEAD, PR 게시, CI 통과만으로 승인/DONE이 되지 않는다.**

Owner가 이 방식의 대상으로 지정한 **일부 기획 에이전트**는 고유 ID와 담당 주제·범위를 받으면 즉시 업무에 착수한다. 기존 업무 지시를 배정 근거로 사용하며 별도 등록 신청서·전체 인계서·시험·INF/HQ 착수 승인·Owner 재승인을 요구하지 않는다. 공통 지침과 해당 주제의 승인 원본을 읽는 것부터 시작하고, INF가 미반영 배정을 후속 일괄 등록한다. 기존 담당 교체는 통상 인계 절차를 유지한다. 상세 기준은 [전환 규정 §7](agents/REGISTRY_TRANSITION_RULES.md#planning-topic-start)과 [간이 배정 양식](PLANNING_TOPIC_ASSIGNMENT_TEMPLATE.md)을 따른다.

## 운영 문서
| 파일 | 사용 시점 | 작성자/검증 |
|---|---|---|
| [AGENT_HEALTH_POLICY.md](AGENT_HEALTH_POLICY.md) | 진단·인계·교체 절차 | INF / Owner 최종 정책 승인 |
| [AGENT_HEALTH_REPORT_TEMPLATE.md](AGENT_HEALTH_REPORT_TEMPLATE.md) | 요청된 자기 진단에만 사용 | 현직 / 필요 시 INF 교차 확인 |
| [AGENT_ASSESSMENT_TEMPLATE.md](AGENT_ASSESSMENT_TEMPLATE.md) | 요청된 독립 평가·교체 권고 | 독립 검증자 / Owner 결정 |
| [AGENT_HANDOFF_TEMPLATE.md](AGENT_HANDOFF_TEMPLATE.md) | 통상 인계와 짧은 후임 확인 | 현직·후임 / 최초 Owner 전환 지시 |
| [AGENT_REGISTRY_TEMPLATE.md](AGENT_REGISTRY_TEMPLATE.md) | 업무 효력·후속 등록·정정 기록 | Owner 또는 지정 담당 / INF 요청 지원 |
| [agents/REGISTRY_TRANSITION_RULES.md](agents/REGISTRY_TRANSITION_RULES.md) | ID 예약·전환·권한·미반영 기간 규정 | INF 정합성 / Convention 도구 후속 |
| [PLANNING_SUCCESSION_RUNBOOK.md](PLANNING_SUCCESSION_RUNBOOK.md) | 기획팀 통상 인계 실행 예시 | Planning 작성·후임 확인 |
| [PLANNING_TOPIC_ASSIGNMENT_TEMPLATE.md](PLANNING_TOPIC_ASSIGNMENT_TEMPLATE.md) | 선택된 기획 에이전트의 주제 배정·후속 일괄 등록 | Owner 배정 / INF 후속 기록 |
| [INF-001 티켓](tasks/INF-001_CONTEXT_GOVERNANCE.md) 및 [검증 기록](tasks/INF-001_RESULT.md) | 변경 근거·증거·검수 | INF / Owner |
| [INF-009 티켓](tasks/INF-009_LIGHTWEIGHT_SUCCESSION.md) 및 [결과](tasks/INF-009_RESULT.md) | 간소화 결정·적용 범위·검증 | INF / Owner |
| [INF-016 티켓](tasks/INF-016_PLANNING_TOPIC_START.md) 및 [결과](tasks/INF-016_RESULT.md) | 기획 일부 즉시 착수·일괄 등록의 결정·검증 | INF / Owner |

## 평가 대상
Owner 제외: HQ/PM, Planning, Design, Development, Convention, INF(환경/채팅/스레드별 구분). **부서 1개와 세션 1개가 항상 같은 것은 아니다.** 다른 세션의 상태를 하나의 보고서로 전체 검증했다고 간주하지 않는다. INF 자신에 대한 독립 평가가 요청되면 Owner가 지정한 독립 검증자가 수행한다.

## 공개 정보 제한
이 저장소는 공개 저장소다. **이번 PR에 4개 에이전트의 실제 진단 점수·개별 오류·대화 전문·세션 내부 URL·개인정보·인증정보를 포함하지 않는다.** 공개 Git에는 양식, 정책, 작업 ID, 공개된 결정·PR 링크 등 최소 운영 사실만 남긴다. 상세 평가 원본은 Owner 제한 보관하고, 공개가 필요한 경우 Owner가 별도 검토한다.

## 실행 원칙
- 진단은 Owner/PM 요청 또는 승인된 점검 시점에 **명시적으로 실행**한다. 자동 상시 감시는 구축되어 있지 않다.
- 채팅 간 자동 전달이나 완전한 메모리를 기대하지 않는다. 새로운 에이전트는 공식 Git을 직접 읽고 최신 SHA를 확인한다.
- 통상 인계의 ACHC·T1~T10은 필수가 아니다. 실제 업무 전환과 등록부 main 반영을 분리하고 미반영 전환 기록까지 ID 중복 대조에 포함한다.
- 최초 지시에서 명시한 유효한 티켓별 Git 권한 이전은 재승인받지 않는다. 인계서만으로 권한이 생기거나 모든 미래 업무 권한이 승계되는 것은 아니다.
- 근거 부족 시 `NOT_VERIFIED`, 미실행은 `NOT_RUN`, 내부 컨텍스트 사용량은 신뢰 가능한 계측이 없으면 `UNAVAILABLE`로 기록한다.
- 업무별 INF 티켓·브랜치·Commit/Push/PR 위임을 확인한다. `main` 직접 쓰기·force push·검사 우회 및 타 부서 경로 변경 금지. 병합은 Owner 별도 승인 후다.
