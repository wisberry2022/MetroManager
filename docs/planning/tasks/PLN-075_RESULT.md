# PLN-075 메인 타이틀 화면 기획 제출 결과

Desktop 기획 AGT-PLN-0028 · 2026-12-12 KST · REVIEW

[기획 정본](../title-screen/README.md)에 본선 메뉴, 네 가지 저장 상태, 환승선의 수동·자동 선택, 목업 검수 방법을 기록했다. 디자인 담당 AGT-DSG-0006의 확정 목업은 [DSG-013 PR #308](https://github.com/wisberry2022/MetroManager/pull/308)로 main에 병합됐다. [확정 HTML](../../design/assets/source/dsg_013/metromanager-title.html) · [기획 티켓](PLN-075_MAIN_TITLE_SCREEN.md)

## 변경 파일

- `docs/planning/README.md`에 메인 타이틀 기획으로 연결되는 색인 한 줄을 추가했다.
- `docs/planning/title-screen/README.md`에 확정 기획과 목업 사용 절차를 수록했다.
- `docs/planning/tasks/PLN-075_MAIN_TITLE_SCREEN.md`와 이 결과서에 범위와 검수 근거를 남겼다.
- [출처 기록](PLN-075_PROVENANCE.json)에 이번 문서들의 작성 담당과 Git blob을 기록했다.

## 검증과 증거

| 대상 | 결과와 확인 방법 |
|---|---|
| 목업 식별 | 디자인 병합 커밋 `2a139e61dba56b2fafbcae630c162a45f960bbce`에서 내려받은 HTML과 인계 원본이 일치했다. 외부 파일 참조가 없는 단일 파일이며 41,631바이트다. SHA-256 `d1b62b3a8cb79a1ff1689225990a3f9c8f8683fd10984aa486707d9a6fafd4a9`, Git blob `5ab3cf6f52893f15cc7c984e055648267a1cef6d`. |
| 본선 브라우저 자동 검수 | PASS. 로컬 HTML을 Chrome에서 오프라인으로 열어 숫자키 1·3의 미개통 복귀와 서로 다른 사유, 안내 네 단계, 게임 시작·환경 설정 입구·게임 종료 시연을 확인했다. 유효한 저장이 있으면 본선 다섯 역이 표시되고 이어하기에서 최근 회사로 직접 복귀했다. |
| 복수 저장본 | PASS. 숫자키 2, ↓, Enter 순서로 오른쪽 환승 후 두 저장본을 마우스와 키보드로 왕복했다. 이동 중 Enter는 도착 후 실행되지 않았고, 선택한 저장본의 회사 정보가 열렸다. Esc로 본선 불러오기 역에 복귀했다. |
| 단일 저장본 | PASS. 숫자키 4에서 환승 후 추가 입력 없이 정차 → 눌림 → 해제 → 로딩 → 온빛도시철도 18일차 복귀를 한 번 확인했다. 움직임 줄이기에서도 같은 순서로 진행됐다. |
| 문서와 Git | 문서의 UTF-8·LF와 상대 링크를 대조했다. 제출 부모와 경로는 PR의 변경 내역에서 재확인한다. `python tools/policy.py doctor`와 `python tools/policy.py check`는 기존 공유 체크아웃에서 PASS였다. 제출본의 두 필수 검사는 GitHub PR의 같은 제출 버전을 기준으로 확인한다. |
| 게임 자동 테스트 | NOT_RUN |
| Godot 프로젝트 로드 | NOT_RUN |
| 실제 게임 플레이 | NOT_RUN |
| 게임 빌드 | NOT_RUN |

## 2026-12-13 기획 병합 요청

Owner가 지역 선택을 보류하고 확정된 타이틀·회사 정보 산출물의 main 병합을 요청했다. 기존 [PR #309](https://github.com/wisberry2022/MetroManager/pull/309)는 기획 색인에서 충돌해 같은 티켓의 대체 브랜치를 사용했다. 현재 main의 모든 색인 행을 보존하고 타이틀 행만 추가했다. 게임 시작 항목에는 원본 목업의 MVP 시연과 POST-MVP 회사 정보 진입의 적용 시점을 명시했다.

## 후속 기획

환경 설정 하위 옵션은 Owner가 후속 기획으로 남겼다. 이번 확정의 적용 범위는 타이틀 UX와 디자인 목업이다. 실제 저장 규격·제품 구현 및 MVP 인수 명세의 변경은 이번 작업에 포함되지 않는다.

Agent-ID: AGT-PLN-0028
Task-ID: PLN-075
