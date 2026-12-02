# DSG-012 · D안 경영 브리핑 v0.10.0

Design Track A / AGT-DSG-0005 · PM-027 DR-01 · 방향 선택 검토

[D안 클릭 목업](../assets/source/dsg_012/d-briefing/index.html) · [A/B/C 비교 목업](../assets/source/dsg_012/index.html) · [브라우저 검증](../assets/source/dsg_012/d-briefing/review-check.json) · [DR-01 #223](https://github.com/wisberry2022/MetroManager/issues/223)

저장소를 내려받고 `docs/design/assets/source/dsg_012/d-briefing/index.html`을 브라우저에서 엽니다. 첫 화면은 지도입니다. 상단 왼쪽 아이콘으로 노선 계획, 사업 관리, 회사 정보, 재무·보고를 각각 열고 닫을 수 있습니다. **상태 예시 → 영업 보고 예시 · P07**에서 확정 일보를 열람합니다.

![지도와 상단 업무 아이콘의 툴팁](../assets/exports/dsg_012/preview-d-tooltip.png)

## 화면과 조작

- 지도는 화면 전체 폭을 사용합니다. 팝업을 열고 닫거나 옮겨도 지도 크기와 역 좌표가 유지됩니다. 12개 역 표식은 원형입니다. 업무 창과 버튼, 카드에는 직각 모서리를 사용합니다.
- 상단에는 테두리 없는 업무 아이콘 4개가 있습니다. 마우스나 키보드로 가리키면 이름을 표시합니다. 열린 아이콘을 다시 누르면 그 창만 닫히고 해당 아이콘 선택이 해제됩니다.
- 여러 창을 함께 열고 제목 표시줄로 이동하거나 아래 모서리로 크기를 조절할 수 있습니다. 창별 투명도는 배경에 적용하며 기본 0%, 목업 상한 45%입니다. 팝업을 좁히면 보고의 현재 누계와 마감 상세를 위아래로 배치하고 본문을 스크롤할 수 있습니다.
- S01은 역 정보 읽기, 명시적 계획 편집, 사업 후보 조회와 복귀를 보여 줍니다. P07은 현재 누계와 선택한 확정 보고를 구분하고 공고 조회에서 같은 보고로 복귀합니다. 상단 시간 조작은 목업 시계에 반영됩니다. 총 자산은 시안용 예시이며 `?`의 재정 요약은 비교 장면의 자금 관측값을 표시합니다. [공통 비교 입력](DSG-012_RESULT.md#공통-장면과-동선) · [승인 역명](../../planning/PLN-024_MVP_STATION_NAMES_APPROVED.md)

![사업 관리와 마감 영업 보고를 동시에 열어 본 장면](../assets/exports/dsg_012/preview-d-p07.png)

## 사업 관리 · 공공입찰과 회사 제안

1. 상단 **사업 관리** 아이콘을 누르면 왼쪽에 공공입찰 **National Market**, 오른쪽에 회사 제안 **교통수요 분석**이 표시됩니다. 좁은 창에서는 두 카드가 위아래로 배치됩니다.
2. National Market에서 공고·사업, 발주기관, 마감, 상태를 표로 비교하고 B01-R1 또는 B02-R1을 선택해 공고의 고정 조건을 읽습니다. 상세에서 목록으로 돌아오면 선택한 공고에 포커스가 복원됩니다. P07의 공고 조회는 이 표를 바로 열고 같은 보고로 돌아갑니다.
3. B01-R1의 응찰 예시는 요청(T360), 접수(T361), 마감 판정(T1800)을 구분합니다. 정상 자금의 낙찰과 부족 자금의 탈락을 비교할 수 있으며 계약 효력과 제한금 지급을 별도로 표시합니다. B02-R1은 공고 조건을 읽는 예시입니다.

사업 유형 선택, 공고 목록, 공고 상세, 회사 제안의 각 단계는 기본 760×452 CSS px의 같은 창에서 전환됩니다. 사용자가 옮긴 위치와 조절한 크기를 유지하고, 화면이 작으면 게임 영역 안에 맞춥니다. 긴 상세는 본문을 스크롤하며 제목과 하단 조작부는 창에 고정됩니다.

[사업 유형 선택](../assets/exports/dsg_012/preview-d-unified-chooser.png) · [National Market 목록](../assets/exports/dsg_012/preview-d-unified-market.png) · [공고 상세](../assets/exports/dsg_012/preview-d-unified-detail.png) · [낙찰](../assets/exports/dsg_012/preview-d-p02-awarded.png) · [탈락](../assets/exports/dsg_012/preview-d-p02-rejected.png)

응찰 상태와 자금은 비교용 예시입니다. [기존 P01·P02 설계](DSG-010_A01_P01_P02_DESIGN.md) · [공고 조건 데이터](../../../assets/data/stage2_tenders_v1_3.json)

## 회사 제안 · 교통수요 분석부터 계약까지

1. **사업 관리 → 교통수요 분석 → P-A → 검증 예시 노선 불러오기 → 예측 확인**으로 시작합니다. 후보역 열람과 노선 편집을 구분합니다. 서로 다른 연결역 6~8개가 필요하며, 노선을 바꾸면 현재 노선의 예측을 다시 확인해야 합니다.
2. 예시 노선의 예상 승차·완료 통행·하루 사업성, 표준 공사비·공기를 확인하고 **제안서 확인**에서 시청 심사를 요청합니다. 등록된 예측은 P-A의 검증 예시 노선에만 표시됩니다. 다른 노선과 P-B의 예측은 **자료 미공급**으로 표시합니다.
3. 시청 심사 요청·접수·승인, 국토교통부 요청·접수·적합, 사업계약 요청·효력과 정부 지급 순으로 진행합니다. 허가액과 실제 지급을 별도로 표시하고, P05 공사·검증을 다음 업무로 안내합니다.
4. 시청 거부, 정부 보류와 설득, 관련 신규 사실에 따른 재접수는 심사 화면에서 대응 안내로 읽을 수 있습니다.

[교통수요 분석](../assets/exports/dsg_012/preview-d-proposal-analysis.png) · [제안서 확인](../assets/exports/dsg_012/preview-d-proposal-submission.png) · [최종 허가](../assets/exports/dsg_012/preview-d-proposal-permitted.png) · [계약·지급](../assets/exports/dsg_012/preview-d-proposal-contracted.png)

[회사 제안 요건](../../planning/PLN-001-C.md) · [VP-01 예측 증거](../../engineering/evidence/DEV-027_SCREEN_INTEGRATION_RESULTS.json#L1250) · [사업 조건 데이터](../../../assets/data/stage3_proposals_v1_4.json)

## 비교와 후속 범위

D안은 A안과 지도 중심 구조를 공유합니다. D안의 업무 창은 **현재 상태 → 판단 근거 → 다음 행동** 순서로 내용을 보여 줍니다. 창을 나란히 놓으면 지도를 보며 업무 정보를 비교할 수 있습니다. 작은 창에서는 가림과 스크롤이 늘어나므로 실제 Godot의 조작·포커스·가독성은 적용 단계에서 확인해야 합니다. 지도와 도구 아이콘은 Canvas/CSS로 작성했고 설치된 한글 글꼴을 사용합니다.

회사 제안은 검증 예시를 사용한 정상 심사와 계약 흐름을 포함합니다. 거부·보류 대응은 안내로 제공하며, P05 공사·검증·개통과 P06 운영 현황은 후속 목업 대상입니다. 공개본은 방향 검토에 사용하며 제품 적용과 인수는 PM-027의 후속 단계에서 판단합니다. [잔여 목업 대상](https://github.com/wisberry2022/MetroManager/issues/223#issuecomment-7310165515)

게시용 사본에서 Chrome 네 가지 화면 크기와 직접 조절한 창으로 333개 조건을 확인했습니다. 회사 제안 단계 전환과 복귀, 사용자 배치, 노선 편집에 따른 예측 갱신, P-B 자료 미공급, 키보드 진입, 공고 목록과 P07 보고 복귀를 검증했습니다. 이전 공개본의 검증 이력은 검증 결과에 연결했습니다. 게임 자동 검사·Godot 로드·실제 게임 GUI·빌드·사람 사용성은 `NOT_RUN`입니다. [검증 결과](../assets/source/dsg_012/d-briefing/review-check.json)
