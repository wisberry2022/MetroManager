# PLN-024 — MVP 전체 역명 12행 승인 콘텐츠

- 상태: **OWNER_CONTENT_APPROVED / MVP_ONLY / PRODUCT_APPLICATION_SEPARATE**.
- 작성: Planning AGT-PLN-0003 / 2026-11-29 (Asia/Seoul).
- 승인 기록·Git 권한: [PLN-024 티켓](tasks/PLN-024_STATION_NAME_CONTENT.md). 검증: [결과](tasks/PLN-024_RESULT.md).
- 이번 공개 문서는 승인된 로컬 콘텐츠를 기획 경로에 옮긴 정본이다. 이름·ID·행정 소속·좌표 및 승인 범위는 동일하다.

## 1. 콘텐츠 식별·출처

| 항목 | 값 |
| --- | --- |
| schema_version | `PM023-F03-NAMES-DRAFT-1` — 최초 검토 표의 행 구조 식별값 유지. DRAFT 문자열은 콘텐츠 승인 상태가 아님 |
| content_version | `2026.11.29-approved.1` |
| locale | `ko-KR` |
| 콘텐츠 승인 | Owner / 2026-11-29 / [승인 원문](tasks/PLN-024_STATION_NAME_CONTENT.md#1-owner-콘텐츠-승인과-미래-아이디어-등록) |
| 사용 범위 | MVP에서 사용하는 S01~S12 전체 표시명 12행 |
| 원본 대조 main | `db41e12297666f188de996949371f04de00b686c` |
| 제출 기준 main | `f88a0f9f94a9959afb496edc12d10c539802d4ba`; 원본 대조 이후 W01·DATA §2 변경 없음 |
| 원본 데이터 | W01 schema `DEV-010-W01-1` / data `1.3`, 승인 DATA v1.5-review §2 |
| W01 Git blob | `d5b446430a51ce0bca80c2918eb3a2e651e5fac4` |
| DATA 명세 Git blob | `c87261ad68eedb39dcfa95de2d4d840a31ebdc04` |
| 승인 로컬 문서 SHA256 | `3d71ea7b77b164360bf44211a4eb2cd2cff6dcd8cacb0703fbadd2a3e435b343` |
| 이름 출처 | 이번 Planning 작성·Owner 승인. 외부 지명·역사 자료 인용 없음 |

ID·소속·좌표의 근거는 [W01 데이터](https://github.com/wisberry2022/MetroManager/blob/db41e12297666f188de996949371f04de00b686c/assets/data/gate2_w01_v1_3.json) 및 [승인 DATA §2](https://github.com/wisberry2022/MetroManager/blob/db41e12297666f188de996949371f04de00b686c/docs/planning/PLN-001_GATE2_DATA_v1_DRAFT.md)다. W01 내부 source의 명세 commit `1356c4b2ec824ca51e807bd9754a891aaa57e13d`는 데이터 제작 당시 참조이며 이번 조회 SHA와 구별한다.

모든 이름은 MetroManager 프로젝트용 가상 콘텐츠다. 실제 도시·역·시설·지형이나 역사적 유래를 확정하지 않는다. schema/content 버전은 이 표의 식별값이며 DEV의 최종 payload·loader·cache 계약 또는 게임 data_version/rules_version을 자동 변경하지 않는다.

## 2. 승인된 MVP 역명

모든 역은 기존 `P01 도 → C01 시` 소속이다. 구·동·좌표(km)는 승인 원본의 대조 정보이며 새 명명·지리 변경 제안이 아니다. 원본 S01~S12 순서를 유지한다.

| station_id | 승인 전체 display_name | 기존 구 | 기존 동 | x_km | y_km | 간단한 명명 취지 |
| --- | --- | --- | --- | ---: | ---: | --- |
| S01 | 온빛역 | G01 | D01 | 0 | 0 | 따뜻하고 밝은 첫인상을 주는 짧은 이름 |
| S02 | 솔마루역 | G01 | D02 | 1 | 0 | 푸르고 편안한 이미지를 담은 이름 |
| S03 | 해오름역 | G02 | D03 | 2 | 0 | 시작과 활기를 떠올리게 하는 이름 |
| S04 | 별하역 | G02 | D04 | 3 | 0 | 별의 이미지를 담아 다른 이름과 짧게 구별 |
| S05 | 다온역 | G03 | D05 | 0 | 1 | 부드럽고 친근한 어감의 기준 이름 |
| S06 | 새봄역 | G03 | D06 | 1 | 1 | 새로운 출발을 떠올리게 하는 이름 |
| S07 | 여울역 | G04 | D07 | 2 | 1 | 흐름과 리듬을 떠올리게 하는 이름 |
| S08 | 푸른뜰역 | G04 | D08 | 3 | 1 | 여유롭고 열린 이미지를 담은 이름 |
| S09 | 다온마루역 | G03 | D05 | 0 | 2 | 같은 D05의 다온역과 공통 어근을 유지하면서 구별 |
| S10 | 새봄마루역 | G03 | D06 | 1 | 2 | 같은 D06의 새봄역과 공통 어근을 유지하면서 구별 |
| S11 | 여울누리역 | G04 | D07 | 2 | 2 | 같은 D07의 여울역과 연결감을 주면서 구별 |
| S12 | 푸른뜰어울림역 | G04 | D08 | 3 | 2 | 같은 D08의 푸른뜰역과 연결하고 어울림의 이미지를 더함 |

## 3. 명명 기준과 표현 검토 입력

- 승인된 한글 전체 이름은 `역`까지 display_name에 포함한다. 임의 접미어 추가·축약명·별칭을 콘텐츠에 포함하지 않았다. 실제 화면의 중복 접미어 방지는 DEV·Design 계약에서 확인한다.
- 이번 12행은 모두 서로 다른 이름이다. D05~D08의 두 역은 공통 어근으로 연결하되, 이름으로 역을 합치거나 같은 역으로 취급하지 않는다. 이름은 행정구역의 새 공식 명칭도 아니다.
- 시청·대학·공항 등 새 시설 존재를 뜻하는 이름을 사용하지 않았다. 솔·마루·여울·뜰은 명명의 이미지이며 숲·산·강·공원의 실제 배치를 확정하지 않는다. 수요·입찰·사업성·운행 효과는 부여하지 않는다.
- 승인 표시명은 공백·줄바꿈·괄호 없는 NFC 한글 문자열이다. 최단 3자, 최장 S12의 7자다. 이는 이번 콘텐츠의 관측값이며 제품의 길이 상한·행 수·폰트·폭 규격이 아니다.
- [NR01~13](https://github.com/wisberry2022/MetroManager/blob/db41e12297666f188de996949371f04de00b686c/docs/design/tasks/DSG-008_STATION_NAME_READING_CRITERIA.md) 및 [N01~08](https://github.com/wisberry2022/MetroManager/blob/db41e12297666f188de996949371f04de00b686c/docs/design/tasks/DSG-008_NAME_ART_SUPPLY_READINESS.md)의 기존 기준으로 Design이 검토한다. 같은 어근을 가진 S05/S09, S06/S10, S07/S11, S08/S12의 구별과 S12의 원문 끝까지 열람을 확인할 수 있다.
- 승인 콘텐츠에 완전 동명은 없다. 서로 다른 ID에 같은 이름을 준 동명 사례와 더 긴 문자열은 별도 TEST_ONLY fixture로 다룬다. 검수 편의를 위해 승인 12행에 중복 이름·추가 역을 만들거나 fixture를 승인 콘텐츠로 합산하지 않는다.
- 지도·후보/계획 목록·읽기 영역은 같은 station_id로 연결하고 후보 공급 순서·계획 실제 순서를 보존한다. 전체 이름의 마우스/키보드 열람, 잠금 중 읽기와 편집의 구별, 이름 오류/버전 변경·새 Session 사례는 Design/DEV의 기존 검토 범위다. 이번 문서에서 제품 GUI PASS를 부여하지 않는다.

## 4. 적용·후속 범위

[OD-PM023-03](https://github.com/wisberry2022/MetroManager/issues/186#issuecomment-7249906985)에 따라 **Planning 초안 → Owner 콘텐츠 승인 → Design AGT-DSG-0005 표현 검토 → DEV 공급 계약·제품 적용**을 연결한다. 앞의 두 단계는 완료됐으며, 이 문서는 소관 Design 수용·제품 공급/구현 완료를 대신하지 않는다.

실제 이름 적용은 **Stage 3 이후·MVP 최종 인수 전**이다. 그동안 현행 안정ID/동 표시를 유지한다. 공급 창구는 #92의 승인본 링크 1개이며, Git 문서 게시와 별도 Issue 인계 기록을 구분한다.

기본 제품 대상은 S01 화면의 지도·후보/계획 목록·읽기 영역이다. 역 ID S01과 화면 S01을 구별한다. 제안 화면 확대는 DEV가 정확한 View/검사 경로와 영향 범위를 제시한 뒤 적용 승인한다. UI 배치·폰트·지원 환경·입력 키·행 수·실행 권한을 이번 콘텐츠 승인으로 확정하지 않는다.

미래 **플레이어 회사의 사업 착수 시 공사구간별 역명 등록**은 [PLN-IDEA-010](idea-library/PLN-IDEA-010.md)의 BACKLOG다. 이번 12개 이름을 미래 영구 고정 정책으로 확대하지 않으며, 미래 작명 기능을 현재 MVP MUST로 추가하지 않는다.

## 5. 검증 경계

승인 로컬본과 이 문서의 12행·명명 기준을 정적으로 대조한다. ID·소속·좌표·명칭 12/12, 누락/중복 0, NFC·UTF-8/LF와 상대 링크를 확인한다. 구체적인 검사 결과·API 제출의 SHA/부모/경로 확인은 [PLN-024 결과](tasks/PLN-024_RESULT.md)에 연결한다.

게임 자동검사·Godot 로드·실제/독립 GUI·빌드·export는 **NOT_RUN**. 기존 DI-03 수용·DEV-027 DONE·S3-12 인수와 과거 관측 한계를 유지한다. 현재 MVP 경제·시간·행정·좌표 명세 변경 요구는 **NONE**이다.

