# PLN-075 메인 타이틀 화면 기획 확정본 게시

담당은 Desktop 기획 AGT-PLN-0028이며, 디자인 원본 담당은 Desktop 디자인 AGT-DSG-0006이다. [Desktop 에이전트 등록](../../infra/tasks/INF-036_DESKTOP_AGENT_REGISTRATION.md)

| 항목 | 내용 |
|---|---|
| 승인 근거 | 2026-12-12 KST Owner가 최신 타이틀 목업을 확정하고 기획 산출물 작성과 디자인 목업의 원격 main 병합을 요청했다. 환경 설정의 하위 옵션은 추후 기획으로 남겼다. |
| 착수 기준 | 원격 main `3a0c37b2fa67e4ddde744042dc8965a2de99ec2e` · 디자인 병합 후 기획 제출 기준 `2a139e61dba56b2fafbcae630c162a45f960bbce` |
| 목적 | 어떤 저장 상태에서 어디에 정차하고, 어떤 입력으로 탐색·실행하는지 확정 목업과 대조할 수 있는 정본을 제공한다. |
| 상태 | 목업 선택은 Owner 확정. 기획 산출물 제출 상태는 REVIEW. |
| 대상 | wisberry2022/MetroManager · 원 검토 [PR #309](https://github.com/wisberry2022/MetroManager/pull/309) · 대체 브랜치 `codex/PLN-075-title-screen-publication` |
| 제출 범위 | 기획서·색인·티켓·결과를 기획 작업 브랜치와 PR로 제출한다. 디자인 목업은 DSG-013 PR #308로 main에 병합됐다. 2026-12-13 KST Owner가 지역 선택을 보류하고 확정된 기획·디자인 산출물의 main 병합을 요청했다. 이 요청에 따라 #309의 기획 내용을 현재 main의 색인과 통합해 제출한다. |
| 포함 범위 | 본선·전체 메뉴 노선도, 메뉴 진입점, 저장 상태별 첫 정차, 불러오기 환승과 복귀, 검수 조작 |
| 후속 범위 | 환경 설정 하위 옵션, 게임 저장·불러오기 및 타이틀 씬 제품 구현 |
| 선행 근거 | [MVP 최종 인수](../../hq/PM-026_MVP_FINAL_ACCEPTANCE_AND_DELIVERY.md) · [확정 디자인 목업](../../design/assets/source/dsg_013/metromanager-title.html) |

## 수용 기준

1. [타이틀 기획서](../title-screen/README.md)가 메뉴별 목적지와 첫 실행·기록 없음·저장본 1개·여러 개의 차이를 설명한다.
2. 방향키 탐색과 한 번 클릭 실행, 미개통 복귀, 단건의 정차 후 자동 클릭, 복수 저장본의 수동 선택을 구별한다.
3. 환경 설정은 진입점까지만 확정하고, 제품 구현과 브라우저 검수를 구별한다.
4. 디자인 정본과 인계 HTML의 바이트 수 및 SHA-256을 대조하고 두 부서 산출물을 저장소에서 찾을 수 있게 한다.

[제출 결과](PLN-075_RESULT.md)

Agent-ID: AGT-PLN-0028
Task-ID: PLN-075
