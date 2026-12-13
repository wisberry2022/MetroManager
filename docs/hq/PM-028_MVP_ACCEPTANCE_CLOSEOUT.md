# Windows MVP 인수 종료 기록

PM-028 · HQ / AGT-PM-0004 · 2026-12-13 KST · [작업 범위](tasks/PM-028_MVP_ACCEPTANCE_CLOSEOUT.md) · [검증 결과](tasks/PM-028_RESULT.md)

**Owner는 DEV-039 candidate-01을 현 상태로 최종 인수하고 이번 MVP 인수 절차를 종료했다.** [Owner 결정](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7663089469)에 따라 최신 고정본의 6-2 통합 성능 검증은 이번 인수 조건에서 예외로 인정한다. 실측은 `NOT_RUN`이다. 현재 MVP의 추가 구현은 종료했다.

## 인수 대상과 실행 방법

| 항목 | 고정 근거 |
| --- | --- |
| 대상 | 지정 Windows PC, OS 200%, 내부 검토용 Windows x64 Release. [DEV-039 티켓](../engineering/tasks/DEV-039_DR05_MAP_HUD_BUSINESS.md)과 [#307](https://github.com/wisberry2022/MetroManager/pull/307) |
| 제품 SHA | `3ba0db3224c58998b61688a847d519ec6e726739` · [DEV 검증 기록](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7649650038) |
| MetroManager.exe SHA-256 | `d34d36f3be1a6c49c56525ae86469b92e4f417ddf0b43cf00dd80c385c4b0562` |
| MetroManager.pck SHA-256 | `718f148e97503120d298537e15f9c233148aca0b02bd9941b37487352cf6f7f5` |
| product-manifest.json SHA-256 | `10b19d5f4c2b9930fa98da80b6d3c8ec1bfd91c020bd60dbb13fa4b1c28e7997` |

제한 보관한 candidate-01의 EXE와 PCK를 위 해시로 확인하고 같은 폴더에서 `MetroManager.exe`를 실행한다. 진행 저장·불러오기는 지원하지 않는다. [PM-026 패키지](PM-026_MVP_FINAL_ACCEPTANCE_AND_DELIVERY.md)는 이전 인수 이력으로 보존한다. 공개 배포와 POST-MVP 타이틀·저장 기능은 이번 결정 범위에서 제외한다.

## PM-027 단계별 근거

[DR-01 D안 v0.13.0 채택](https://github.com/wisberry2022/MetroManager/issues/223#issuecomment-7378945310) → [DR-02 공통 요소 v1.0 확정](https://github.com/wisberry2022/MetroManager/issues/224#issuecomment-7426930711) → [DR-03 디자인 시스템 수용](https://github.com/wisberry2022/MetroManager/issues/225#issuecomment-7428470684) → [DR-04 공통 컴포넌트 구현](https://github.com/wisberry2022/MetroManager/issues/226#issuecomment-7434667353) → [DR-05 실제 적용과 인수](https://github.com/wisberry2022/MetroManager/issues/227).

DR-05의 공통 기준은 `metromanager-ui@0.1.0-draft.4`와 DR-02 v1.0이다. [기획의 의미·공급 검토](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7447394915)와 [Owner Q1~Q4 채택](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7447433846)에 따라 [D안 v0.13.1](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7447802899)을 적용 기준으로 삼았다. 잠금 중 예측의 기존 가드, W01의 실제 지리 데이터, 동일 보고 복귀와 실데이터 우선 원칙을 유지했다. [총자산 실제 공급 결정](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7454348871)은 초기 미공급 표시 이후의 범위 변경이다.

## 화면별 적용과 검수

공통 Theme은 [metro_manager_theme.tres](../../assets/ui/metro_manager_theme.tres)다. 아래 스크립트 경로는 [scripts/ui](../../scripts/ui) 기준이다. 각 행의 검증은 연결한 후보와 관측 범위에 한정한다.

| 화면·구성 요소 | 적용 경로와 보존한 동작 | 구현·검증 근거 |
| --- | --- | --- |
| 공통 작업 창과 업무줄 | `work_panel.gd`, `stage1_workspace.gd` · 창 배치, 가림 입력 차단, Escape와 초점 복귀 | DEV-029~031 [#249](https://github.com/wisberry2022/MetroManager/pull/249) [#260](https://github.com/wisberry2022/MetroManager/pull/260) [#269](https://github.com/wisberry2022/MetroManager/pull/269) [#272](https://github.com/wisberry2022/MetroManager/pull/272) [#273](https://github.com/wisberry2022/MetroManager/pull/273) · [Design 독립 검수](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7451730935) |
| S01·회사 정보 | `route_plan_view.gd`, `stage1_view.gd`, `stage1_workspace.gd` · 역명·안정 ID, 명시 추가와 편집 잠금 구분 | DEV-032 [#279](https://github.com/wisberry2022/MetroManager/pull/279) · [Design 기능 검수](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7452973842) |
| 지도·HUD·사업 유형 | `stage1_map.gd`, `stage1_workspace.gd`, `stage1_view.gd` · 계획선·운영선·범례, 카드 진입과 복귀 | DEV-039 [#307](https://github.com/wisberry2022/MetroManager/pull/307) · [동일 상태 화면과 입력 대조](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7649650038) |
| P01·P02 입찰 | `tender_view.gd`, `tender_catalog.gd` · 공고·회차, 조건과 판정, 조회 복귀 | DEV-033 [#284](https://github.com/wisberry2022/MetroManager/pull/284) · [Design 입찰·보고 복귀 검수](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7453951933) |
| 회사 제안·P05 공사 | `proposal_view.gd`, `construction_view.gd` · 허가액과 지급 구분, 공정률·하단 행동, 같은 사업 복귀 | DEV-034 [#292](https://github.com/wisberry2022/MetroManager/pull/292) · [제안·공사 검수와 이전 후보의 한계](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7515597940) |
| 현재·마감 총자산 | [평가 장부](../../scripts/model/company_asset_ledger.gd), `stage1_session.gd`, `stage1_workspace.gd`, `finance_view.gd` · AR-01~05 현재값과 불변 마감값 구분 | DEV-035 [#285](https://github.com/wisberry2022/MetroManager/pull/285) · [공급 검증](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7454754675) 및 [Design의 실제 표시 대조](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7620494925) |
| P06 운영·P07 보고 | `operations_view.gd`, `finance_view.gd`, `stage1_report_flow.gd` · 첫 유효 마감, 내장·독립 조회와 같은 보고 복귀 | DEV-036~038 [#297](https://github.com/wisberry2022/MetroManager/pull/297) [#301](https://github.com/wisberry2022/MetroManager/pull/301) [#302](https://github.com/wisberry2022/MetroManager/pull/302) · [실제 보고 검수](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7585566992), [정보 순서 재검수](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7645989125), 354폭·복귀 보완 |

개발과 Design의 후보별 증거를 재사용했다. DEV-039의 관련 자동 검사 1,377건, P05 회귀 112건, Windows 포인터 40건, 프로젝트 로드·빌드·초기 실행과 종료가 통과했다. Design의 4배속 첫 클릭 재검수는 3/3 통과했고 최초 미반영 원인은 미확인이다. 기획 판정은 승인 의미와 데이터 경계에 대한 정적 검토다. 최종 빌드의 전 화면 독립 재검수, 전수 픽셀·대비 측정과 물리 마우스 검증은 `NOT_VERIFIED`로 남긴다.

## 예외와 후속 판단

| 항목 | 이번 인수에서의 처리 | 후속 담당과 재개 조건 |
| --- | --- | --- |
| 6-2 통합 성능 | Owner 예외 인정 · `NOT_RUN`. [DEV-030](../engineering/tasks/DEV-030_DR05_MVP_APPLICATION.md)의 이전 9/9 실측은 그 후보에만 유효하다. | 이번 인수의 필수 잔여 작업은 없다. 이후 성능 검증을 별도 승인하면 DEV가 대상 빌드와 환경을 고정하고 HQ가 결과를 연결한다. |
| D안 v0.13.1 시각 일치 | 전체 일치 미충족. 지도 계획·운영 순번 구분, S01 354폭 긴 역명·ID 줄바꿈, P05 354폭 업체 카드 스크롤을 현 상태로 인수했다. | 후속 화면 개선을 승인하면 Design과 DEV가 해당 폭·상태를 다시 대조한다. 의미 변경은 기획과 확인한다. |
| 참여자 사용성 | 기존 `OWNER_DEFERRED / NOT_RUN` 유지. | 실제 프로토타입 준비 시 Design과 HQ가 관찰 계획을 다시 제안하고 Owner가 재개를 결정한다. |
| 보관·복구 | [#139](https://github.com/wisberry2022/MetroManager/issues/139#issuecomment-7250731327)의 기존 이월을 유지한다. | [PM-026의 담당과 재개 조건](PM-026_MVP_FINAL_ACCEPTANCE_AND_DELIVERY.md)을 따른다. |

## HQ 종료 판단

#223~#226은 각각 완료됐고 #227의 직계 하위 이슈는 없다. 고정 빌드와 부서별 판정, Owner의 현 상태 인수와 성능 예외를 대조한 결과, 이번 인수를 차단하는 필수 미결 사항은 없다. HQ는 [#227](https://github.com/wisberry2022/MetroManager/issues/227)의 단계 종료를 먼저 기록하고, 직계 5단계가 모두 완료된 뒤 [#222](https://github.com/wisberry2022/MetroManager/issues/222)의 통합 종료를 확인한다. GitHub 처리 시각과 병합 근거는 해당 이슈 기록을 따른다.

과거 저자와 검수자는 원본에 보존한다. [INF-038](https://github.com/wisberry2022/MetroManager/pull/311) 이후 담당은 HQ `AGT-PM-0004`, DEV `AGT-DEV-0005`, Design Track A `AGT-DSG-0007`, 기획 `AGT-PLN-0003`이다. 이 기록으로 후속 구현이나 출시를 개시하지 않는다.
