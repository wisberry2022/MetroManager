# INF-026 — 직원·인사관리 기획 AGT-PLN-0013 업무 종료

- 담당: Infrastructure / AGT-INF-0002 / 2026-12-06 Asia/Seoul.
- 상태: OWNER_RETIREMENT_CONFIRMED / OWNER_COMMIT_PUSH_PR_MERGE_APPROVED / REGISTRY_RECORD_PENDING.
- 기준 main: `d8152c34282c3b182f4c2e97921c9ef87cc4b836`.
- 기준 registry blob: `63e5d82d164a6284dea825e6abd27ced07d2ba4b`.
- 브랜치: `codex/INF-026-employee-planning-retirement` / base: main.
- [등록부](../agents/registry.json) / [검증 결과](INF-026_RESULT.md).
- 적용: [전환 규정 v1.2](../agents/REGISTRY_TRANSITION_RULES.md), [INF-009](INF-009_LIGHTWEIGHT_SUCCESSION.md), [종료 선례 INF-014](INF-014_TRACK_B_RETIREMENT.md).

<a id="owner-retirement"></a>
## 1. Owner 결정

Owner는 현재 INF 대화에서 AGT-PLN-0013의 업무 종료와 필요한 원격 기록의 PR 생성·main 반영을 지시했다. 종료 효력 KST 질문에 **202612061132**를 지정했으므로 **2026-12-06T11:32:00+09:00**으로 기록한다. 공개 기록에는 최소 결정 요약만 남긴다.

| 항목 | 확정 값 |
| --- | --- |
| 대상 | AGT-PLN-0013 / Game Designer / Employee and HR planning |
| session_scope / generation / predecessor | PLANNING-EMPLOYEE-HR / 6 / AGT-PLN-0009 (보존) |
| 상태 | ACTIVE → RETIRED |
| retired_at | 2026-12-06T11:32:00+09:00 |
| activated_at | 2026-12-06T08:22:00+09:00 (보존) |
| record_version | 1 → 2 |
| session_kind | UNCONFIRMED (보존) |
| 후임·업무 재배정 | 지정되지 않음 |

업무 종료와 등록 반영을 분리한다. 종료 효력 이후 신규 업무 쓰기 권한이 등록 지연으로 연장되지 않는다. 실제 마지막 작업·세션 종료·자격증명 회수는 NOT_VERIFIED이며 효력 시각으로 대신 증명하지 않는다. 조회·기록·PR·병합 시각을 retired_at으로 사용하지 않는다.

신규 ID·후임·세대를 생성하지 않고 AGT-PLN-0013을 다른 세션에 재사용하지 않는다. 다른 현직의 업무·권한을 자동 확대하지 않는다. 특히 AGT-PLN-0014는 지역·지역 정보 담당이며 직원·인사관리 후임이 아니다.

## 2. 최종 산출물과 후속 의무

[직원 기획 진입점](../../planning/employee/README.md), [EMP-EXT v1.0](../../planning/employee/EMP-EXT.md), [PLN-060 결과](../../planning/tasks/PLN-060_RESULT.md)를 기준 main에서 확인했다.

- [PR #268](https://github.com/wisberry2022/MetroManager/pull/268): MERGED, 제출 head `d7aa39b91e56188ed8ed4a1ea97045434f956f49`, merge `c9aa159d4edb98e2d79bd39f1c3f6783617df143`, 병합 2026-12-06T11:10:08+09:00.
- EMP-EXT A~F 승인 정책 42건(3/6/7/8/8/10), G 신규 정책 0건. G의 기대 검증 24건은 **NOT_RUN**이며 실제 제품 시험 성공으로 바꾸지 않는다.
- EMP-00~09 승인 정책 315건과 C01 A~AA 승인 정책 54건, 기존 저자·결정·게시 이력과 제품 적용 경계를 보존한다. 세션 종료는 PLN 작업의 추가 DONE 판정이나 기존 승인 철회가 아니다.
- 기존 [INF-024 인계 기록](INF-024_EMPLOYEE_PLANNING_SUCCESSION.md#handoff-record)의 원본·후임 확인 및 실제 인수/개시 시각 미확인은 당시 이력으로 보존한다. PLN-060 작성 사실을 과거 인수 확인·정확한 업무 개시 시각의 증거로 소급 사용하지 않는다.

| 원본/미결 | 보존 상태 | 재개 조건·담당 |
| --- | --- | --- |
| [EXT-OPEN-01~10](../../planning/employee/OPEN_QUESTIONS.md#emp-ext-미결-10건) | 10건 OPEN. 시나리오·성장 조건·시작 프로필·승계·전보·인피니트·기능 적용/해제 세칙은 미확정 | 원본의 협의 소관을 유지. 직원 기획이 필요한 행은 후속 담당 미지정이며 Owner 지정·필요 시 HQ 조정 후 해당 결정/제품 적용 전에 연결 |
| [EMP-EXT-G 통합 검토](../../planning/employee/EMP-EXT-G.md) | 기대 사례 24건 NOT_RUN, 구현·실제 프로필 채택·제품 인수 별도 | 실제 제품 적용 범위와 실행 담당·권한을 지정한 뒤 영향 사례 검증 |
| [기존 직원 기획 미결](../../planning/employee/OPEN_QUESTIONS.md) | 기존 콘텐츠 입력·세이브/복구·장기 균형·성능 등 후속 범위 보존 | 해당 기획·Development·Design·Owner의 기존 경계 유지; 이번 INF 기록으로 실행/완료 판정하지 않음 |

미결은 종료·취소·PASS로 바꾸지 않는다. 직원·인사관리 scope에 ACTIVE 후임이 없는 담당 공백을 기록하며 기존 MVP·회사 상태값·지역 기획 담당에게 자동 이전하지 않는다. 별도 메시지·Issue 변경·제품 검증을 이번 종료 등록의 추가 완료 조건으로 만들지 않는다.

## 3. 변경·보존 범위

1. `docs/infra/agents/registry.json`: 대상 행의 status, retired_at, role_retirement_observed_on, record_version, role_evidence_refs, notes 6필드만 변경한다.
2. `docs/infra/tasks/INF-026_EMPLOYEE_PLANNING_RETIREMENT.md`: 종료 결정·권한·근거·잔여 의무.
3. `docs/infra/tasks/INF-026_RESULT.md`: 검증·진단·미실행·제출 추적.

기존 ID·계보·activation·승인·handoff 참조와 기존 notes/evidence를 보존하고 근거를 덧붙인다. 다른 26행·순서·root 전체는 동일하다. 예정 결과는 **총 27행 / ACTIVE 8 / RETIRED 19 / PENDING 0**이다. 역사적 registry root 문자열, 정책·도구·CI·append-only 계약을 수정하지 않는다. F-12의 NO_BACKUP_REPORTED / RESTORE_NOT_RUN / NOT_SCHEDULED 이월을 유지한다.

최초 조회에서 열린 PR은 0건이며 INF-026 기존 티켓은 없었다. 제출 직전 최신 main·동명 브랜치·열린 등록 PR을 다시 확인한다. 제공되지 않은 다른 세션의 비공개 결정·미커밋 작업은 NOT_VERIFIED다.

## 4. Git 승인과 완료 기준

Owner의 이번 종료 요청은 필요한 산출물 작성·Commit·일반 Push/API 게시·PR 생성·main 반영을 승인한다. 대상 저장소는 wisberry2022/MetroManager, 범위는 §3의 3파일과 codex/INF-026-employee-planning-retirement 브랜치이며 이번 종료 등록 완료 또는 철회까지 유효하다. 완료된 INF-025·PLN-060 Git 승인을 재사용하지 않는다.

부모 1개·정확한 허용 경로·expected SHA·force=false를 확인하여 제출하고 실제 head의 policy·department-policy와 REPORT_ONLY 진단을 검토한 뒤 승인 범위에서 main squash 병합한다. main 직접 쓰기·force push·검사 우회·자동 병합·제품/타 부서 수정·릴리스·배포는 범위 밖이다.

agent-provenance-report는 REPORT_ONLY, identity_authenticated=false / approval_authenticated=false / enforcement_enabled=false다. 수동 은퇴 진단과 신원·승인 인증을 구분한다. 실제 main의 대상 행·효력·PR·merge SHA 확인 후에만 REGISTRY_RECORDED로 보고한다. 통상 종료에 새 ACHC·T1~T10·후임 승인 단계를 추가하지 않는다.

Agent-ID: AGT-INF-0002
Task-ID: INF-026
