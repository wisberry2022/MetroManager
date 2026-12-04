# PM-027 DR-02 · D안 공통 디자인 요소

Design Track A / AGT-DSG-0005 · PM-027 DR-02 · 2026-12-03 KST · DEV·Planning 정적 회신 및 총 자산 AR-01~05 승인 반영 공개 검토본
채택 기준 DSG-012 D v0.13.0 · main `a90e8594fd52af577fced1bdaf782d4dcbed2460` · 연결 규격 `metromanager-ui@0.1.0-draft.2`

Owner가 채택한 목업을 공통 요소의 기준으로 삼는다. [방향 선택 전 초안](https://github.com/wisberry2022/MetroManager/issues/224#issuecomment-7277629759)의 역할과 승인된 의미를 재사용한다. 아래 수치는 D안 소스에서 확인한 CSS 기준값이다. DEV가 지정 Windows PC의 실제 Godot 논리 크기와 화면 배율에 대응시키고, Design이 대상 화면에서 최종 확인한다. [Owner 채택 기록](https://github.com/wisberry2022/MetroManager/issues/223#issuecomment-7376784549) · [D안 정본](https://github.com/wisberry2022/MetroManager/blob/a90e8594fd52af577fced1bdaf782d4dcbed2460/docs/design/tasks/DSG-012_D_BRIEFING.md)

공통 규격의 최종 기준과 DR-03 인계값은 [DR-02 공통 디자인 요소 v1.0](DSG-012_D_DR02_COMMON_ELEMENTS_V1_0.md)과 [인계 JSON](../assets/source/dsg_012/d-briefing/dr02-v1-0-handoff.json)에 있다.

## 화면 공통 규격

| 항목 | D안 기준값 | 적용 규칙 |
| --- | --- | --- |
| 표면·텍스트 | 지도 `#EDF0ED` · 업무 창 본문 `#FFFCF6` · 제목부 `#F3EEE3` · 하단 `#FAF6EB` · 상단 게임 정보 `#1D2E48` · 본문 `#192940` · 보조 `#4F5F73` | 지도·창·HUD를 다른 표면으로 읽게 한다. 본문/보조 대비는 불투명 본문 기준 14.32:1/6.37:1이다. |
| 조작·상태 | 주 행동 `#203E6A`/흰색 · 선택 배경 `#E9EEF5` · 포커스 `#1D63AD` · HUD 포커스 `#CFEBFF` · 경고 `#79440B`/`#F7E8D4` · 오류 `#842D28`/`#F5E2DF` | 주 행동 대비 10.72:1, 포커스/불투명 본문 5.96:1, 경고/오류 본문 6.60:1/7.05:1이다. 선택과 포커스는 색과 형태를 함께 쓰고, 비활성 사유는 별도 읽기 영역에 둔다. 업무 창 버튼의 열림 상태는 아이콘 확대와 색으로 구분한다. |
| 지도 | 계획·운영 실선 `#254D7E` 7px · 연결 후보 점선 `#687887` 1.5px · 역 28×28px, 원형, 2px 경계 | 안정 역 ID를 유지하고 선택 테두리·포커스·계획 순번을 별도로 표시한다. 이름은 읽기 영역에서 끝까지 볼 수 있게 한다. 계획과 운영은 범례의 상태 명칭으로도 구분한다. |
| 글자·행간 | 기본 14px · 창 제목 19px/1.23 · 상태 제목 20~25px/1.22 · 설명 14px/1.38 · 업무 보조 11~12px/1.35 · 주요 지표 18px/굵기 800 CSS 요청 · 자금 큰 숫자 16px · 레이블 강조 700 | 한글 어절과 긴 이름을 유지하고 수치는 우측 정렬·탭 폭 숫자를 우선한다. 실제 글꼴 굵기 파일과 숫자 폭 지원은 확인 대상이다. 좁으면 라벨과 값을 적층하며 단위·부호·마지막 자리까지 표시한다. |
| 간격·치수 | 인라인 기준 6~8px · 블록 8~14px · 지도 여백 24px · 창 본문 좌우 16px · 기본 제목부 10/13/11px · 아이콘 22×22px/2px 선 · 업무 아이콘 버튼 42×38px · 본문 주요 행동 높이 35px 이상 · 후보역 행 29px 이상 | 작은 예외는 HUD 재정 도움말 27×27px, 슬라이더 입력 58×20px, 크기 조절 모서리 26×26px다. 제품에서 가시 영역/실제 클릭 영역과 포커스가 겹치지 않도록 대조한다. 32 논리 px의 클릭 영역을 Design 검토 후보로 둔다. 역의 원과 조작 영역은 별도로 유지할 수 있다. |
| 창과 테두리 | 사각형 모서리 0px · 기본 테두리 1px · 키보드 외곽 2~3px · 창 그림자 `0 10px 32px #27375630` · 노선/회사/재정 도움말 454px, 재무·보고 548px, 사업 관리 760×452px 기본 | 지도 너비·높이는 창에 의해 줄어들지 않는다. 작업 아이콘은 상단 왼쪽에 모으며 툴팁은 hover와 키보드 포커스에서 표시한다. 기본 배치와 키보드 배치 프리셋 354/720px를 제공한다. 드래그 하한은 320×260px이며 가용 영역이 더 작으면 양쪽 12px 인셋으로 제한한다. |
| 좁은 창과 레이어 | 창 내부 폭 620px 이상에서 P07 현재/마감 2열, 그보다 좁으면 1열 · 540px 이하 사업 선택 1열 · 415px 이하 핵심 지표 적층/P05 업체 목록 1열 · 370px 이하 후보역 1열 | 지도 → 지도 이름 → 상태줄과 독립 업무 창 → 해당 창 포커스 순서로 둔다. 겹친 지도 역의 키보드 접근 상태를 갱신한다. 내용은 창 본문에서 스크롤하고 닫기와 하단 행동에 도달할 수 있어야 한다. 비교용 헤더·상태 예시 메뉴는 제품 조합 범위에서 제외한다. |

수치는 [D 스타일](https://github.com/wisberry2022/MetroManager/blob/a90e8594fd52af577fced1bdaf782d4dcbed2460/docs/design/assets/source/dsg_012/d-briefing/briefing.css), [공용 스타일](https://github.com/wisberry2022/MetroManager/blob/a90e8594fd52af577fced1bdaf782d4dcbed2460/docs/design/assets/source/dsg_012/d-briefing/shared.css), [창·지도 상태 코드](https://github.com/wisberry2022/MetroManager/blob/a90e8594fd52af577fced1bdaf782d4dcbed2460/docs/design/assets/source/dsg_012/d-briefing/prototype.js)에 고정한다.

### 글꼴·리소스 공급

- 브라우저 참조 순서는 Malgun Gothic → 맑은 고딕(동일 글꼴의 한국어 이름) → Segoe UI → 브라우저 sans-serif다. Windows에 설치된 `malgun.ttf`·`malgunbd.ttf`·`malgunsl.ttf`의 내부 버전은 각각 6.69다. Chrome의 실제 S12 한글 7글리프와 P07 지표 숫자에서 MalgunGothicBold를 확인했다. 지도 마커 숫자는 Segoe UI, 지도 구역 ID 캔버스는 Consolas를 요청한다. [Microsoft 글꼴 정보](https://learn.microsoft.com/en-us/typography/font-list/malgun-gothic)
- 현재 설계 참조는 설치된 시스템 글꼴을 사용하는 방식이다. Windows 글꼴 파일을 게임 패키지나 웹 글꼴로 배포할 권리와 제품 fallback 공급은 미확인이다. 배포 자원으로 카탈로그에 지정하는 글꼴 파일은 없다. DEV가 실제 후보에서 `ko-KR` 글리프·숫자와 시스템 글꼴 누락 시 fallback 및 공급 로그를 확인한다. [Microsoft 배포 안내](https://learn.microsoft.com/en-us/typography/fonts/font-faq)
- 지도와 아이콘은 채택 목업의 프로젝트 CSS·지도 캔버스 표현을 참조한다. 4개 업무 아이콘, 닫기, 반환, 상태 표식의 의미를 유지하고 실제 제품 리소스 경로·버전·권리는 구현 대응표에 기록한다.

### 업무 창 입력과 복귀

- 아이콘 하나당 해당 창 하나를 열고, 같은 아이콘을 누르면 그 창만 닫힌다. 여러 업무 창을 함께 열 수 있다. 작업 제목부로 이동하고 좌우 하단 손잡이로 크기를 조절한다. 키보드로는 ‘창 배치와 크기’ 프리셋과 닫기에 도달한다. Escape는 활성 창을 닫고 툴바나 유효한 발신 조작점으로 복귀한다. 유효한 보고에서 공고 조회 후 돌아오면 보고 선택·펼침·스크롤·조회 버튼 포커스를 복원한다.
- 사업 관리의 유형 선택, 공고 목록/상세, 회사 제안, 공사·검증·개통, 영업 현황은 같은 창 위치·크기를 유지한다. 사용자 배치·폭·높이와 투명도는 창별로 추적한다. 창 가림에 맞춰 지도 조작과 포커스가 유효한 영역을 유지한다. 화면 조회/복귀는 응찰·계약·지급 효과를 만들지 않으며 게임이 진행 중일 때 자연 시간 진행은 그대로 따른다.
- 투명도는 왼쪽 0% 기본 불투명, 오른쪽 최대 45%, 5% 단계다. 배경 표면에만 적용한다. 바탕 `#FFFCF6`가 45% 투명하게 노선 `#254D7E`와 겹치는 위치에서 보조 글자 대비는 합성 계산상 2.86:1이다. **제품 검수에서는 보조 문구·사유·금액·포커스 주변에 불투명 받침을 적용**하고 지도·창 중첩까지 포함해 일반 글자 4.5:1, 주요 조작 표식 3:1을 검토 기준으로 삼는다. D안의 하단 다음 업무 설명은 이미 개별 받침을 사용한다. 다른 영역의 같은 보완은 디자인 제안이며 고정 목업 수정과 Godot 검수는 미실행이다.

## S01·P07 대표 대조

| 화면 | Design 대조 | 실제 적용에 필요한 확인 |
| --- | --- | --- |
| S01 T411 | 지도 12역과 S08 푸른뜰역·S12 푸른뜰어울림역을 구분한다. S12 전체 이름·ID와 후보 목록을 유지한다. 키보드 읽기 선택은 6역 계획을 유지하고, 편집 버튼 뒤에 조작을 노출한다. D안 목업은 잠금 중 이름 읽기를 허용하고 편집·새 예측을 비활성으로 표시한다. | 적용 규격은 잠금 중 편집·되돌리기만 잠그고, 새 예측은 현행 유효성 및 공급 조건으로 판단한다. 이전 결과에는 공급되는 입력판·생성 시각·기간을 사용한다. 선택·포커스·계획 포함과 복귀를 실제 후보에서 대조한다. |
| P07 P-A / B01-R1 / T5844 | 마감일 4 총현금 1,271,300과 게임일 5 현재 총현금 1,271,900을 분리한다. 확정 운임 91,900, 비용 발생·지급 20,600, 서비스 206게임분과 완료 919통행은 해당 보고에 귀속한다. ‘공고 조회’에서 돌아오면 보고의 날짜·펼침·스크롤·포커스를 복구한다. `123,456,789,012`는 긴 금액 검수용이다. | 비용과 현금은 레이블·단위·시점을 함께 확인한다. 71,300이라는 단순 차액을 회사 전체 손익이나 현금 변화로 쓰는 항목은 없다. 다른 실행의 숫자를 고정 기대값으로 사용하지 않는다. |

- **M01** · 두 부서가 원값 범위를 확인했다. 현재 ‘미지급금’으로 표시되는 `funds.unpaid`는 **미지급 운영비 B**, P05의 `construction_payable`은 **공사 미지급 기성**, `debt_payment`는 이미 발생한 운영비 미지급분의 정산액이다. 적용 문구와 설명에서 세 범위를 구분한다. [승인 규칙](https://github.com/wisberry2022/MetroManager/blob/a90e8594fd52af577fced1bdaf782d4dcbed2460/docs/planning/PLN-001-C.md#L184) · [현행 자금 표시](https://github.com/wisberry2022/MetroManager/blob/a90e8594fd52af577fced1bdaf782d4dcbed2460/scripts/ui/finance_view.gd#L18) · [장부](https://github.com/wisberry2022/MetroManager/blob/a90e8594fd52af577fced1bdaf782d4dcbed2460/scripts/model/company_ledger.gd#L39)
- **M02** · 유효 0·조회 0건, 아직 미생성, 미공급·미확인, 조회/공급 실패를 원인과 가능한 행동으로 분리하는 표현을 두 부서가 확인했다. 제품의 보고 `UNAVAILABLE`과 `FAILED`를 구분하고 실제 원인에 맞춰 문구를 매핑한다. 보고 실패 때도 유효한 현재 자금은 유지한다. 심사 탈락은 별도의 판정이다. [UI 데이터 계약 §6](https://github.com/wisberry2022/MetroManager/blob/a90e8594fd52af577fced1bdaf782d4dcbed2460/docs/engineering/gate3/DEV-006_UI_DATA_CONTRACT.md#L79) · [보고 공급](https://github.com/wisberry2022/MetroManager/blob/a90e8594fd52af577fced1bdaf782d4dcbed2460/scripts/ui/stage1_session.gd#L376)

## 추가 화면과 변경 영향

| 화면·공통 표현 | 유지할 예외 또는 전달 항목 | 대조 담당 |
| --- | --- | --- |
| 공통 상태줄·업무 창 | HUD 시간의 정지/재개·배속은 별도 조작이다. 조회/창 이동이 자동 정지나 배속 변경을 만들지 않게 한다. 동시 창·투명 후 가독성·영역 가림·키보드 배치가 앱의 실제 입력 라우팅에서 동일한지 점검한다. | DEV 입력·레이어·시간 공급. Design 포커스·대비. |
| S01 계획판·예측 | 되돌리면 계획판이 증가하고 현재 예측이 무효화된다. 이전 결과에는 입력판·생성 게임분·기간이 공급된다. 이전 결과 자체의 원 계획판은 공급되지 않아 현재 계획판을 붙일 수 없다. S01의 `[T360,T1800)` 4,860 완료 통행과 회사 제안의 `[T360,T1440)` 4,852 완료 통행은 기간이 다르다. | DEV·Planning 재확인. 새 예측 버튼은 현행 Session의 `allowed_actions.predict`와 View의 자료·유효성 가드를 따른다. 편집·되돌리기와 역·이전 결과 열람에는 각자의 기존 가드를 유지한다. [예측 상태](https://github.com/wisberry2022/MetroManager/blob/a90e8594fd52af577fced1bdaf782d4dcbed2460/scripts/model/prediction_state.gd#L14) · [Session 가드](https://github.com/wisberry2022/MetroManager/blob/a90e8594fd52af577fced1bdaf782d4dcbed2460/scripts/ui/stage1_session.gd#L113) · [View 가드](https://github.com/wisberry2022/MetroManager/blob/a90e8594fd52af577fced1bdaf782d4dcbed2460/scripts/ui/s01_observation_contract.gd#L362) |
| 사업 유형 / P01 공고 / P02 응찰 | 2개 유형과 공고 표/상세에서 동일 창을 쓴다. 기간·자격·요청/접수·낙찰/탈락·계약/지급과 읽기 복귀를 구분한다. 좁은 창에서도 상단 공고 식별과 고정 조건을 검토한다. | DEV 공고와 창 문맥. Planning 요청/효력/지급. |
| 회사 제안 | 보류·탈락, 설득 허가와 계약 효력 지급을 구분한다. 설득은 해당 보류에 한 번이다. 640,000은 허가 예시이며 지급은 `government_payment`의 계약 효력값을 사용한다. 같은 사업·실패 건의 적격 신규 사실은 실제 재접수 성공 때 소비된다. 후속 실패에 별도 환급이나 추가 E01을 표시하지 않는다. | DEV·Planning 확인. 보류 판정과 행동 불가 사유는 공급된다. 기관의 상세 보류 설명은 미확인이다. [제안 가드](https://github.com/wisberry2022/MetroManager/blob/a90e8594fd52af577fced1bdaf782d4dcbed2460/scripts/simulation/proposal_service.gd#L319) · [PLN-016 A1+B1](https://github.com/wisberry2022/MetroManager/blob/a90e8594fd52af577fced1bdaf782d4dcbed2460/docs/planning/tasks/PLN-016_E01_OWNER_DECISION.md#L24) |
| P05 공사·검증·개통 | 작업·발생·지급·미지급을 따로 표시한다. 3게임분, 625 발생, 416 지급, 209 미지급은 기존 검수 사례다. 기존 기성 전액 지급의 효력 뒤 지급 625·미지급 0이 되며 기존 공정은 유지된다. 요청하거나 재원이 회복된 시점은 정산 완료와 구분한다. | DEV·Planning 확인. 감액 허가 초과 예약이나 부분 변제를 새 조작으로 제공하려면 별도 결정이 필요하다. [공사 재개](https://github.com/wisberry2022/MetroManager/blob/a90e8594fd52af577fced1bdaf782d4dcbed2460/scripts/simulation/construction_service.gd#L151) |
| P06 영업 | 실제 실적은 사업·영업일·관측 게임분에 귀속한다. T6617의 서비스 498분과 발생 운영비 49,700은 시작한 서비스 구간 수와 비용이 발생할 만큼 경과한 구간 수가 달라 함께 성립한다. | 현재 제품은 S01의 현재 예측을 읽는다. 개통 노선의 고정 예측과 일치하는 출처 키는 미확인이다. 일치 확인 전에는 운영 노선 예측으로 표시할 수 없다. [예측 소비](https://github.com/wisberry2022/MetroManager/blob/a90e8594fd52af577fced1bdaf782d4dcbed2460/scripts/ui/operations_view.gd#L58) · [기존 영업 근거](https://github.com/wisberry2022/MetroManager/blob/a90e8594fd52af577fced1bdaf782d4dcbed2460/docs/hq/W09_FINAL_EVIDENCE_MATRIX.md) |
| P07 재무·보고 | 보고 식별은 `run_scope/day-N`이다. 공고 조회의 첫 유효 보고 검사와 현재/선택 마감의 자금값을 구분한다. 동일 보고의 펼침·스크롤·포커스를 복원한다. | 기존 검증의 실제 화면 왕복과 자동 검사상 효과 0을 재사용한다. 원시 `QUERY` 화면 증거는 `NOT_VERIFIED`, 새 D 후보 GUI는 `NOT_RUN`이다. [조회 확인](https://github.com/wisberry2022/MetroManager/blob/a90e8594fd52af577fced1bdaf782d4dcbed2460/scripts/ui/finance_view.gd#L149) · [W09 증거표](https://github.com/wisberry2022/MetroManager/blob/a90e8594fd52af577fced1bdaf782d4dcbed2460/docs/hq/W09_FINAL_EVIDENCE_MATRIX.md) |
| 회사 정보·HUD 총 자산 | 인식 자산의 부채 차감 전 장부금액 합계와 평가 세칙 AR-01~05가 정해졌다. 현재 제품 숫자 공급은 `NOT_PROVIDED`이며 1,500,000·1,800,000은 채택 목업의 예시다. | HUD와 기존 재정 도움말에 정의·공급 상태를 연결하고, 승인 세칙으로 평가한 완전한 동일 관측 합계가 공급될 때 숫자를 표시한다. |

기존 DSG-006·007·008의 디오라마 시각값·아트 지침은 해당 안 이력에서 조회한다. 안정 ID·역명 전체 열람, 입력과 잠금/복귀, 기존 판정과 작성 근거를 재사용한다. [기존 DEV 구조 검토](https://github.com/wisberry2022/MetroManager/issues/225#issuecomment-7277677184)

## 총 자산 · 정의와 데이터 공급의 별도 판정

| 확인 책임 | 2026-12-03 KST 회신 | 적용 근거 |
| --- | --- | --- |
| Owner 승인·Planning / AGT-PLN-0003 | **`OWNER_APPROVED`** · `PM027-ASSET-2026.12.03-approved.1`. 회사가 통제하며 경제적 효익을 얻을 수 있는 인식 자산의 장부금액 합계를 바탕으로 AR-01~05의 평가 세칙을 승인했다. | Planning 정의 §9(로컬 원본) · 승인 정본 §10(로컬 원본) |
| DEV / AGT-DEV-0004 | **제품 숫자 공급 없음 · `NOT_PROVIDED`.** 현재 장부에는 자금값을 공급하는 경로가 있다. 총 자산의 검증된 등가값, 별도 자산 장부, 감가상각·손상 평가는 공급되지 않는다. | [회사 초기 상태](https://github.com/wisberry2022/MetroManager/blob/a90e8594fd52af577fced1bdaf782d4dcbed2460/scripts/model/initial_company_state.gd#L8) · [장부 스냅샷](https://github.com/wisberry2022/MetroManager/blob/a90e8594fd52af577fced1bdaf782d4dcbed2460/scripts/model/company_ledger.gd#L20) · [P07 공급](https://github.com/wisberry2022/MetroManager/blob/a90e8594fd52af577fced1bdaf782d4dcbed2460/scripts/ui/stage1_session.gd#L376) |

### 합계와 원가의 경계

- **총자산(T)** = 현금자산(T) + 기타 인식 유동자산(T) + 건설 중 자산 장부가(T) + 사용 중 시설 장부가(T) + 기타 인식 비유동자산(T). **시설 장부가** = 인식 취득원가 − 누적 감가상각 − 누적 손상차손. 시장 매각가·미래 운임·기업가치·순자산은 별도 지표다. 이 원가모형은 Planning의 설계 기준이다. [회계 개념체계 §4.3~4.4](https://standards.aasb.gov.au/node/7466) · [IAS 16](https://www.ifrs.org/issued-standards/list-of-standards/ias-16-property-plant-and-equipment/) · [AASB 116 §30·50~55](https://standards.aasb.gov.au/aasb-116-dec-2022)
- 현금 총액 C에는 사업별 제한현금 R이 포함된다. 자유현금 F, 신규 약정 가용액 A, 미집행 예약 K를 합계에 추가하지 않는다. 미지급 운영비 B와 공사 미지급 기성은 별도 부채다. 부채 자체는 합계에서 차감하지 않고 실제 정산 후의 현금 감소를 반영한다. [경제 §5-5](https://github.com/wisberry2022/MetroManager/blob/a90e8594fd52af577fced1bdaf782d4dcbed2460/docs/planning/PLN-001-C.md#L181)
- 회사가 통제하는 건설 중 자산은 실제 발생한 적격 원가를 한 번 인식한다. 지급·정산이나 사용 중 시설로의 전환 시 중복 계상하지 않는다. 기존 승인인 쉬움·시철의 역사/차량 소유·개조 통제 100%를 적용 범위의 근거로 쓰고, 다른 난이도나 운영권에 대한 소유 판정은 기존 개별 정책을 따른다. [승인된 소유 규칙](https://github.com/wisberry2022/MetroManager/blob/a90e8594fd52af577fced1bdaf782d4dcbed2460/docs/planning/PLN-001-A.md#L108)

### DEV 공급 대조

| 현행 원천 | 재사용 범위와 한계 |
| --- | --- |
| 총현금 C와 계약별 정상 기성 발생액 `accrued` | C는 동일 시점 현금 구성에, `accrued`는 적격 여부를 판정할 정상 기성의 원천에 쓸 수 있다. `accrued`에는 미지급 기성도 포함된다. 기존 검산에서 625 발생·416 지급·209 미지급을 정산하면 현금이 209 줄고 누적 발생액은 625로 유지된다. [정상 기성 발생](https://github.com/wisberry2022/MetroManager/blob/a90e8594fd52af577fced1bdaf782d4dcbed2460/scripts/simulation/construction_service.gd#L54) · [정산](https://github.com/wisberry2022/MetroManager/blob/a90e8594fd52af577fced1bdaf782d4dcbed2460/scripts/simulation/construction_service.gd#L151) |
| `project_id`·`construction_contract_id` | 현재 원가 단위는 사업의 공사계약이다. `station_ids`는 노선 구성으로 쓰인다. 역사별 배분과 차량대장은 공급되지 않는다. [계약 원본](https://github.com/wisberry2022/MetroManager/blob/a90e8594fd52af577fced1bdaf782d4dcbed2460/scripts/model/construction_project.gd#L10) |
| 공사 서비스와 회사 원장 | 공사 서비스는 정상 기성 발생과 결함 수리 20,000을 구분한다. 회사 원장은 둘 다 `construction_cost`로 기록하며 거래 행에 사업 ID가 없다. 합산 원장을 직접 쓰면 정상 원가와 수리비를 나눌 수 없다. 사업·공사계약, 원가 종류, 효력시각, 중복 방지 키를 서비스에서 평가 원본으로 연결하는 방안을 DEV 인계 후보로 둔다. [수리·정산 서비스](https://github.com/wisberry2022/MetroManager/blob/a90e8594fd52af577fced1bdaf782d4dcbed2460/scripts/simulation/construction_service.gd#L151) · [원장 기록](https://github.com/wisberry2022/MetroManager/blob/a90e8594fd52af577fced1bdaf782d4dcbed2460/scripts/model/company_ledger.gd#L130) |

총현금과 정상 기성은 각각 평가 입력이다. 승인된 평가 기준에 맞춘 자산 원본을 DEV가 완전하게 공급하기 전 총자산은 `NOT_PROVIDED`를 유지한다.

### 승인된 평가 세칙 AR-01~05

| 승인 행 | 설계에서 따를 기준 |
| --- | --- |
| AR-01 · 자산 묶음 | MVP 공사계약 1건을 시설 자산 묶음 1건으로 평가한다. 회사·실행·사업·공사계약을 식별한다. 역사 또는 차량별로 원가를 임의 배분하거나, 동일 원가를 여러 자산에 중복 표시하지 않는다. |
| AR-02 · 최초 수리 | 빠른 공사의 최초 개통 전 정해진 수리비 20,000은 정상 취득원가다. 실제 전액 지급 성공 시 현금 감소와 공사 선급금 인식을 함께 반영하고, 유효한 수리 완료·인수 때 선급금 전액을 건설 중 자산으로 한 번 대체한다. 정상 원가는 표준 600,000, 빠른 공사는 기성 720,000과 최초 수리를 합쳐 740,000이다. 미지급 정산과 자산 간 대체로 같은 원가를 다시 인식하지 않는다. 수리비 제외 잠정안은 이 승인으로 대체됐다. |
| AR-03 · 사용 가능 시각 | 개통 선행조건을 처음 모두 충족한 효력 게임분부터 사용 중 시설로 분류하고 경과 구간을 상각한다. `completed_at`과 `opened_at`은 각자의 사건을 표시한다. 플레이어의 개통 요청 지연은 상각 기산을 늦추지 않는다. 최초 자격 사건을 확인할 수 없는 과거 값은 자료 미공급으로 구분한다. |
| AR-04 · 감가상각·손상 | 묶음 30게임년·잔존가치 0·정액법을 적용한다. 평가 전용 환산 기간은 10,800게임일(15,552,000게임분)이다. 누적 상각액의 정수 내림 차분으로 끝수를 보존한다. 손상은 근거 사건과 회수가능액에 따라 판단하고, 회복 후 장부가는 같은 시각의 손상이 없었다면 남았을 장부가를 한도로 한다. 기존 게임 달력은 그대로 사용한다. 새 손상·매각 기능은 승인 범위 밖이다. |
| AR-05 · 마감과 기존 사업 수지 | 현재 P07 사업 수지와 C/R/F/K/A/B 원장은 유지하고 별도 자산 장부·마감값을 연결한다. 전일 자산값은 자정까지의 이전 구간을 반영한 뒤, 자정의 새 계약·지급·검증 전에 고정한다. 조정 설명을 표시할 경우 기존 비용에 이미 포함되어 자산으로 인식한 적격 원가만 복원하고 당기 감가상각과 손상을 차감하며 당기 손상환입을 더한다. 지급·자산 간 대체에는 재인식이 없다. |

### HUD와 재정 도움말

상단 레이블은 **총 자산**이다. 물음표 버튼의 접근 가능한 이름은 **총 자산 설명**으로 두고, 기존 재정 상태 창에서 설명과 관측 게임일·시각을 읽을 수 있게 한다. 도움말 문구는 “현금과 회사가 보유한 건설 중 자산·시설 등 인식된 자산의 장부금액 합계입니다. 부채를 차감하기 전 금액입니다. 신규 약정 가용금은 자금 상세에서 확인할 수 있습니다.”로 둔다. 키보드로 열고 닫은 뒤 발신점으로 복귀한다. 조회 자체의 자산 인식·평가 효과는 0이다.

| 공급 상태 | HUD와 상세 표시 |
| --- | --- |
| 유효 | 회사·실행·효력시각과 평가 기준이 일치하고, 구성 전체가 확인된 원본만 게임 통화 정수로 표시한다. 0은 완전한 합계의 실제 값이 0일 때 표시한다. |
| 자료 미공급 · 현재 상태 | `총 자산 —` · `자산 평가 자료 미공급`. 확인된 총현금·가용금은 각자의 이름·시점으로 재정 상세에 유지한다. 목업 예시도 총자산 숫자에서 제외한다. |
| 평가 미완료 | `총 자산 —` · `자산 평가 미완료`. 근거 사건은 제공됐지만 회수가능액 등이 아직 평가되지 않았거나, 음수 현금 C의 분류 근거가 확인되지 않은 관측에 쓴다. 평가 세칙의 승인 상태는 유지한다. |
| 적용 대상 없음 · 계산 중 · 오류 | 실제로 해당 자산이 없는 것으로 확인된 구성만 적용 대상 없음으로 제외한다. 계산 중·오류는 공급된 이유에 따라 구분하고 합계는 비워 둔다. |

자산 구성값의 평가·정밀도와 합계 계산은 공급 책임이다. UI는 표기·설명만 담당한다. 현재 HUD는 동일한 관측 시점의 원본을 사용한다. 추후 P07 마감 총자산에는 해당 보고의 전일 마감 경계에 고정된 별도 평가값이 필요하다. 기존 확정 보고의 현금과 사업 수지는 기존 기준으로 읽는다.

### 숫자 활성화에 필요한 데이터

DEV는 공사계약별 원가, 정상 기성·수리 지급·수리 인수의 효력과 중복 방지 식별자, 최초 개통 자격 충족 사건, 평가 버전·누적 감가상각 및 손상·완전한 장부가, 전일 마감 사본의 공급 경로를 정한다. 기존 공개 목업과 P07 보고에 실제 없는 값을 보간하지 않는다. 실제 숫자와 제품 적용은 각각 `NOT_PROVIDED` / `NOT_VERIFIED`이며 제품 수정과 신규 실행은 별도 승인 범위다. 이번 Git 제출은 Design 검토 산출물 공개에 한정한다. Planning 검수 행 A01~07(로컬 원본)

DEV 로컬 계획은 다음 두 가지 관측을 제안한다. HUD는 해당 게임분의 사건 처리가 끝난 현재 평가를 읽는다. P07은 이전 구간을 반영한 뒤 자정의 새 계약·지급·검증보다 앞서 고정한 별도 마감값을 읽는다. 기존 사업 수지·자금은 각각의 원본으로 유지하며, 과거 보고의 자산 미공급은 자산 행에만 표시한다. 수리 절차가 사라져도 조건판 불일치 등 무효 종료가 있을 수 있으므로, 유효 수리 완료를 확인한 원본에서만 선급금을 건설 중 자산으로 대체한다. DEV 공급·검증 계획 §1~2(로컬 원본)

## 검증과 미결

고정 HTML·JS·CSS 4개를 채택 커밋의 Git blob과 대조했다. Chrome DevTools로 viewport 1440×900, 1152×663, 650×610 CSS px에서 S01 후보 선택·편집·잠금과 P07 조회·복귀를 확인했다. 포커스를 해당 조작점에 둔 뒤 Enter 입력을 전달했다. 전체 Tab 순회나 제품 키보드 관찰과 구분한다. 제품 지원 관측 기준은 지정 Windows PC의 OS 200%와 고정 후보의 실제 클라이언트/뷰포트다. 과거 목업 검수 1,053개/게시 스모크 36개는 별도 재사용 근거다. [이전 검증 기록](https://github.com/wisberry2022/MetroManager/blob/a90e8594fd52af577fced1bdaf782d4dcbed2460/docs/design/assets/source/dsg_012/d-briefing/review-check.json)

650×610 viewport에서 P07 창 폭을 354px로 바꿨을 때 12자리 금액과 본문에 가로 넘침이 없었다. 보고 없음과 자료 오류의 표시 사유는 달랐고, 두 사례에서 공고 조회는 비활성이었다. 창 레이아웃과 투명도는 DOM 입력으로 전환해 확인했다. [이번 대표 화면 확인 기록](../assets/source/dsg_012/d-briefing/dr23-review-evidence.json)

DR-02 상태는 **대표 목업 검증 및 DEV·Planning 정적 회신 반영 완료 / 실제 제품 글꼴·fallback, 투명 표면 대비, 조작 영역 크기와 창 입력 검수 대기**다. DEV가 확인한 기존 지정 PC 조건은 OS 200%, Win32 일반창 1280×720·최대화 2880×1659, 기존 최대화 Godot viewport 1152×663이다. 기존 제품은 엔진 기본 글꼴과 fallback을 사용하며 D안 후보의 실제 렌더와 일반창 Godot viewport는 미검증이다. 게임 자동 검사, Godot 로드, 실제 제품 GUI, 빌드, 성능, 사람 사용성은 각각 `NOT_RUN`이다. [DR-03 디자인 시스템](DSG-012_D_DR03_DESIGN_SYSTEM.md)

이번 보완은 Planning §10의 승인 원문·세칙과 파일 SHA256 `9cba5d2eadc67c8eb2f8a53aca4f813f8f1a1e15beae6259c00220abbadba9bf`를 정적으로 대조했다. 확인 시점 원격 main `9302b8f646530f963a3a027b7860cfc758060654`의 차이는 직원 기획 문서 15개로, 선택한 D안과 제품·검사 파일 차이는 없다. 기존 브라우저 관측 증거를 재사용한다. [원격 차이](https://github.com/wisberry2022/MetroManager/compare/a90e8594fd52af577fced1bdaf782d4dcbed2460...9302b8f646530f963a3a027b7860cfc758060654)

## 공개본과 근거 식별

이 문서는 PM-027 DR-02 #224의 Design 산출물이다. 평가 승인 원본은 Planning §10(로컬 보관, SHA256 `9cba5d2eadc67c8eb2f8a53aca4f813f8f1a1e15beae6259c00220abbadba9bf`), 공급·검증 계획은 DEV 로컬 검토본(SHA256 `4b2dc458ea8c477865499e6838ade3c086b5a63b01c2024c85c7e71bfb225c28`)으로 확인했다. 두 부서 원문은 이 PR에 포함하지 않는다.
