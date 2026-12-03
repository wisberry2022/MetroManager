# DSG-012 · PM-027 · 지도 기반 디자인 시안 비교

Design Track A / AGT-DSG-0005 · 2026-11-29 제작 · 2026-11-30 KST 공개 제출 · 시안 제작 완료 / Owner 방향 선택 대기

[클릭 가능한 비교 목업](../assets/source/dsg_012/index.html) · [브라우저 검증 결과](../assets/source/dsg_012/review-check.json) · [PM-027 부서 요청서 §2](https://github.com/wisberry2022/MetroManager/blob/5929e2e184b8a7b52f7c51d7d67ec2668f042abc/docs/hq/requests/PM-027_DESIGN_RESET_DEPARTMENT_REQUESTS.md#2-design--agt-dsg-0005)

후속 D안 v0.13.0의 목업과 검증은 [D안 경영 브리핑](DSG-012_D_BRIEFING.md)에 연결합니다.

Owner가 지정한 지도와 작업 상태줄을 세 안에 공통 적용했다. 지도는 플레이 공간으로 남고, 노선 계획·사업 관리·회사 정보·재무 보고는 작업 상태줄의 아이콘에서 떠오르는 패널로 연다. 역을 지도에서 선택해도 같은 역 읽기 패널에 도달한다. 첨부 첫 화면에서는 지도가 정보의 중심인 점, 둘째에서는 노선과 역이 연결 관계를 빠르게 보여 주는 점을 참고했다. 시안의 배경·아이콘·톤과 화면 배치는 MetroManager의 장면에 맞춰 새로 제작했다.

## 현재 S01·P07에서 바꿀 점

| 현재 관측 | 시안에서 조정한 내용 |
| --- | --- |
| S01은 후보역의 포함 여부에 따라 같은 클릭이 추가 또는 읽기로 다르게 동작한다. 별도 읽기 컨트롤도 있으므로 입력 목적을 알아내는 데 시간이 들 수 있다. | 지도·목록 선택은 역 읽기로 통일하고 편집 동작을 따로 둔다. 선택 역·계획 순서·키보드 포커스를 각각 구별해 표시한다. |
| 노선 계획·입찰·제안·운영·재무가 S01 호스트에서 다른 읽기 화면으로 전환된다. 업무를 확인하는 동안 지도와 역 선택 맥락이 가려질 수 있다. | 작업 상태줄과 지도를 모든 화면에 둔다. 업무 팝업을 닫으면 지도와 직전에 선택한 역을 읽을 수 있다. |
| P07의 현재 누계·마감 보고·공고 조회는 이어지는 긴 읽기 영역에 있다. 제목과 다음 행동 사이를 이동하면서 보고일이나 읽던 위치를 잃을 수 있다. | 현재와 확정 과거를 별도 표로 배치한다. 조회 버튼과 사유를 보고에 연결하고 복귀할 때 동일 보고·포커스·스크롤을 복원한다. |

[현 S01 View](https://github.com/wisberry2022/MetroManager/blob/5929e2e184b8a7b52f7c51d7d67ec2668f042abc/scripts/ui/stage1_view.gd) · [현 P07 View](https://github.com/wisberry2022/MetroManager/blob/5929e2e184b8a7b52f7c51d7d67ec2668f042abc/scripts/ui/finance_view.gd) · [W09 기존 화면 증거 범위](https://github.com/wisberry2022/MetroManager/blob/5929e2e184b8a7b52f7c51d7d67ec2668f042abc/docs/hq/W09_FINAL_EVIDENCE_MATRIX.md)

## 방향 선택

| 안 | 지도·작업 상태줄·팝업 | 유리한 점과 검토할 부담 | 화면 |
| --- | --- | --- | --- |
| **A · 노선 설계판** | 밝은 도시 도식 위에 굵은 계획 노선과 점선 후보 연결을 두고, 중앙 하단 상태줄에서 우측 팝업을 연다. P07은 마감과 현재를 나란히 놓는다. | 도시의 공간감과 업무 화면의 균형이 좋다. 밝은 지도의 배경 밀도, 역명 주변 대비, 큰 보고 팝업을 열 때 지도 여백을 확인할 필요가 있다. 지도 층 1~2개와 새 팝업 Host 검증이 필요하다. | [S01](../assets/exports/dsg_012/preview-a-s01.png) · [P07](../assets/exports/dsg_012/preview-a-p07.png) |
| **B · 운영 관제** | 어두운 격자와 직각 연결을 사용해 노선의 위상을 보여 준다. 하단 좌측에 수평 상태줄을 두고 업무 창을 바로 위로 연다. | 노선 순서·경로·현재/마감 수치를 비교하기 쉽다. 어두운 테마의 가는 글자, 계획선과 후보 연결 대비, 업무 창을 열었을 때의 시선 배치를 검수해야 한다. 직각 연결 렌더와 고대비 상태 규격을 만든다. | [S01](../assets/exports/dsg_012/preview-b-s01.png) · [P07](../assets/exports/dsg_012/preview-b-p07.png) |
| **C · 업무 데스크** | 색이 다른 구획과 명확한 역 표식에 부드러운 양식을 쓴다. 오른쪽 하단 상태줄, 왼쪽 상단 팝업으로 지도와 업무를 분리하고 P07에서 마감 보고 다음에 현재 누계를 읽는다. | 처음 접한 플레이어가 보고 자료를 순서대로 읽고 다음 업무를 찾기 쉽다. 현재·마감을 동시에 가로 비교할 때는 A/B보다 시선 이동이 길고 작은 창에서는 스크롤이 더 필요하다. 구획 자원과 팝업 세로 흐름 검수가 필요하다. | [S01](../assets/exports/dsg_012/preview-c-s01.png) · [P07](../assets/exports/dsg_012/preview-c-p07.png) |

**Design 권고는 A**다. 지도에서 역을 읽고 바로 편집으로 넘어가는 목적과, 업무 팝업을 띄운 상태에서 지도 맥락을 보는 목적이 가장 균형 잡혀 있다. 빠른 연결 판독을 가장 우선하면 B, 보고를 순서대로 읽는 안내를 우선하면 C가 적합하다. 이 권고는 목업 구조에 대한 판단이다. 사용자 성과나 Godot 비용은 실제 검증과 DEV 산정이 필요하다.

## 공통 장면과 동선

- **고정 기준**은 PR #217 병합 main `5929e2e184b8a7b52f7c51d7d67ec2668f042abc`와 제품 시험본 PR #208 `aed6e39362d6e1ced495c687db4301660ac2318a`다. 제품 경로의 두 기준 간 차이는 0건이다. 이름은 PLN-024 `2026.11.29-approved.1` / `ko-KR`, 위치·간선은 W01 DATA 1.3의 동일 12역·17간선이다. [승인 역명](https://github.com/wisberry2022/MetroManager/blob/5929e2e184b8a7b52f7c51d7d67ec2668f042abc/docs/planning/PLN-024_MVP_STATION_NAMES_APPROVED.md) · [부서별 공통 비교 요청](https://github.com/wisberry2022/MetroManager/blob/5929e2e184b8a7b52f7c51d7d67ec2668f042abc/docs/hq/requests/PM-027_DESIGN_RESET_DEPARTMENT_REQUESTS.md)
- **S01**은 DEV가 공급한 게임일 1 T411 관측의 유효 6역 `S01→S02→S03→S04→S08→S07`, 계획판 6, 총현금과 신규약정 가용금 각 1,000,000, 예측 미계산을 쓴다. 비교를 위해 시작 읽기 대상을 S12로 조정했다. S08 푸른뜰역과 S12 푸른뜰어울림역은 모두 D08이며 안정 ID가 다르다. 읽기→편집→S11의 명시적 추가→다음 업무→계획 복귀를 조작할 수 있다. 연결되지 않은 역이나 잠금에는 이유를 표시한다. [S01 비교 캡처](../assets/exports/dsg_012/preview-a-s01.png)
- **P07**은 별도의 DEV 실제 실행 `r06-completion-game`, P-A/B01-R1, 개통 T5554, T5844 관측의 마감일 4를 쓴다. 운임 91,900, 비용 발생·즉시 지급 각 20,600, 서비스 206게임분, 완료 919통행, 마감 총현금 1,271,300이다. 현재 총현금 1,271,900과 당일 운임 600은 별도로 표시한다. 상단 비교에서 P07을 열면 게임일 5로 전환되며 목업은 그 관측 시각을 고정한다. 첫 보고 선택→공고 조회→P01→보고 복귀를 실행할 수 있고, 현재·마감 상세와 조회 포커스가 보존된다. [P07 비교 캡처](../assets/exports/dsg_012/preview-a-p07.png) · [기존 P07 증거 범위](https://github.com/wisberry2022/MetroManager/blob/5929e2e184b8a7b52f7c51d7d67ec2668f042abc/docs/hq/W09_FINAL_EVIDENCE_MATRIX.md)
- **상태 예시**는 상단 선택기에서 세 안에 똑같이 적용한다. 정상 보고의 유효 0과 자료 없음·자료 오류는 구별한다. 잠금은 편집을 제한하면서 읽기를 허용한다. 긴 이름은 실제 승인 S12이며 12자리 금액 `123,456,789,012`는 TEST_ONLY 별도 카드다. 노선 편집은 목업의 초안만 바꾸고 실제 사업 명령을 실행하지 않는다.
- **비교 환경**은 세 안 모두 1440×900 CSS 픽셀, 같은 정보와 기능이다. 1280×720과 도구줄을 숨긴 1152×663에서 팝업·업무 버튼과 가로 넘침을 추가 점검했다. 브라우저 CSS 픽셀과 채택된 Windows client/Godot viewport는 구분한다. [MVP 채택 지원 범위](https://github.com/wisberry2022/MetroManager/blob/5929e2e184b8a7b52f7c51d7d67ec2668f042abc/docs/hq/PM-026_MVP_FINAL_ACCEPTANCE_AND_DELIVERY.md#1-owner-결정과-적용-범위)

## 적용 의존성·자원

- 공통 구현 검토는 `stage1_view.gd`/S01 Host와 상태줄·팝업의 포커스/스크롤 경계를 먼저 본다. 지도 표식이나 간선 표현을 바꾸면 `stage1_map.gd`와 공용 제안 화면의 직접 영향도 확인한다. P07 실제 적용은 `finance_view.gd`/재무 씬과 보고 조회·복귀 계약을 함께 검토한다. 세 안은 동일한 2D 지도·승인 역명·공급 의미를 쓰며 새 게임 규칙은 제안하지 않는다. 새 상위 픽셀 에셋이나 렌더 변경의 실제 채택은 선택 후 별도로 특정한다. 지도에서 노드를 다시 배치하는 목업 방식은 실제 제품의 카메라 이동·포커스 정책으로 확정하지 않았다. [DEV 적용 검토 범위](https://github.com/wisberry2022/MetroManager/blob/5929e2e184b8a7b52f7c51d7d67ec2668f042abc/docs/hq/requests/PM-027_DESIGN_RESET_DEPARTMENT_REQUESTS.md#3-development--agt-dev-0004)
- 지도·표식·상태줄 아이콘은 이 목업의 Canvas/CSS 원본이다. 외부 지도 타일·첨부 이미지·게임 에셋 파일을 사용하지 않았다. 공통 한글 화면은 설치된 맑은 고딕과 OS fallback을 참조하며 폰트 파일을 포함하지 않는다. Noto Sans KR은 상세화 시 검토할 대안으로만 둔다. 실제 제품 반입 버전·fallback·글리프·라이선스 고지·export는 선택 및 적용 시 확인한다. [Microsoft 맑은 고딕](https://learn.microsoft.com/en-us/typography/font-list/malgun-gothic) · [Noto Sans KR OFL 원문](https://github.com/google/fonts/blob/main/ofl/notosanskr/OFL.txt)
- 공수는 1인 기준의 초기 추정이다. 방향 선택 후 대표 화면의 패널·토큰·입력 상태 상세화는 Design 1~2일, 적용본의 영향 행 검수는 0.5~1일이다. DEV 소요는 공통 공급 계약을 유지한다는 조건의 기술 검토 초안으로 관리한다. 지도 또는 자원 규격을 추가하면 선택 방향에서 다시 산정한다. 착수는 Owner 방향 선택과 적용 화면·경로·실행 범위 승인 이후이며 일정은 미확정이다.

## 기존 문서의 대체 관계

| 문서군 | 선택 뒤 갱신할 안내 | 보존할 근거 |
| --- | --- | --- |
| [DSG-006 시각 탐색·선택](https://github.com/wisberry2022/MetroManager/blob/5929e2e184b8a7b52f7c51d7d67ec2668f042abc/docs/design/tasks/DSG-006_VISUAL_CONCEPT_EXPLORATION.md), RESULT, Track B snapshot, archive/manifest·viewer | 현행 후속 선택을 PM-027 및 최종 선택 정본으로 연결한다. 옛 미리보기는 MVP 선택 시점 표시를 붙여 참조한다. | 7개 탐색안, 당시 Owner 선택, 저자와 원 승인·이미지. |
| [DSG-007 디자인 시스템](https://github.com/wisberry2022/MetroManager/blob/5929e2e184b8a7b52f7c51d7d67ec2668f042abc/docs/design/tasks/DSG-007_MVP_DESIGN_SYSTEM.md), PROPOSAL, RESULT, COMPONENT_STATES, 토큰·보드 | 디오라마 색·치수·타이포·테두리·아트에 의존한 현재 적용 안내를 선택한 토큰·컴포넌트 명세로 연결한다. | 상태 의미와 당시 잠정치, 제작·승인 이력. |
| [DSG-008 S01 화면](https://github.com/wisberry2022/MetroManager/blob/5929e2e184b8a7b52f7c51d7d67ec2668f042abc/docs/design/tasks/DSG-008_S01_SCREEN_DESIGN.md), S01 HTML·RESULT·STATE_FLOW, [최소 디오라마 아트](https://github.com/wisberry2022/MetroManager/blob/5929e2e184b8a7b52f7c51d7d67ec2668f042abc/docs/design/tasks/DSG-008_MINIMUM_DIORAMA_ART_HANDOFF.md), NAME_ART 및 F08 범위 옵션·DEV025 보드 | 정적 지도·편집 2열 배치와 채택 예정 아트 안내를 지도·상태줄·팝업 규격으로 연결한다. #92 당시 OPEN 문구는 과거 기록으로 구분하고 새 검수는 PM-027에 연결한다. | 역 이름·안정 ID·읽기/편집·상태·공급·관측 한계, #92 종료 및 MVP 인수, 전임 Track A/B 저자와 판정. |

## 검증·남은 결정

로컬 목업의 HTML/CSS/JS와 S01/P07 6개 동일 해상도 캡처를 제작했다. Chrome/Playwright에서 세 안의 지도 12역, 키보드 읽기, 계획 편집과 불가 사유, 잠금, 회사 팝업 닫기, 보고 선택·조회·복귀, 유효 0/없음/오류/긴 금액, 팝업과 상태줄의 배치를 확인했다. `node --check`, 로컬 정책 검사 및 Markdown 로컬 링크를 점검했다. 이 목업의 브라우저 검증과 제품 독립 GUI는 별도다. [지도 기본 화면](../assets/exports/dsg_012/preview-a-map.png) · [자동 목업 검증](../assets/source/dsg_012/review-check.json)

Owner에게 필요한 결정은 시각 방향이다. 공개 제출 승인과 범위는 [DSG-012 작업 기록](DSG-012_MAP_FIRST_DESIGN_CONCEPTS.md)에 있다. 이후 선택안의 실제 제품 적용·검수와 Git 제출은 경로·동작별 범위가 필요하다. 세부 색·토큰·카메라·폰트·지원 범위와 실제 구현 비용은 이번 목업에서 확정하지 않았다. 새 게임 자동 검사·Godot 로드·실제 플레이/독립 GUI·빌드·성능·사람 사용성은 각각 `NOT_RUN`이다. 채택 MVP·전달·#92 종료와 사람 사용성·보관 이월을 유지한다.
