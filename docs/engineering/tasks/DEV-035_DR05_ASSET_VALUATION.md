# DEV-035 · DR-05 총자산 현재값과 불변 마감값

Development / AGT-DEV-0004 · 2026-12-06 KST · REVIEW
기준 및 최초 제출 준비 main `af69d27e54fb6cd6087830529adb129d8e502be1` · 작업 브랜치 `codex/DEV-035-asset-valuation`
평가 기준 `PM027-ASSET-2026.12.03-approved.1`, AR-01~05. Owner는 제품·검사 10경로 검증본과 본 티켓의 Commit·Push·PR 및 필수 CI 통과 후 squash 병합을 승인했다. [Owner 범위·순서](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7454348871) · [DEV 검증 근거](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7454631795)

## 포함 범위

| 경로 | 책임 |
| --- | --- |
| `scripts/model/company_asset_ledger.gd`와 UID, `scripts/model/construction_project.gd`, `scripts/simulation/construction_service.gd` | 공사계약별 정상 기성, 정산 시 원가 유지, 최초 수리 선급·유효 완료 대체, 개통 명령 전 최초 자격과 정수 누적 상각. |
| `scripts/main.gd`, `scripts/simulation/minute_pipeline.gd`, `scripts/model/daily_ledger_report.gd`, `scripts/ui/stage1_session.gd` | 정상 새 런의 처리 완료 현재값과 자정 새 사건 전 마감값을 회사·실행·평가 버전·보고 키에 연결. 유효 0·미공급·평가 미완료·오류와 기존 보고를 구분. |
| `tests/game/run_asset_valuation_tests.gd`와 UID | A01~07의 실제 회사·공사 입력 및 별도 TEST_ONLY 경계 검증. |

기존 현금·공사/영업 수지·명령 규칙과 DR-05 #227 공개 추적을 유지한다. HUD/회사 정보·내장/독립 P07 실제 표시와 조회 후 화면 복귀, 클릭 누락 수정, 신규 손상 사건 공급은 별도 범위다.

## 관측 및 검수 근거

- 표준 공사 T2880에서 이전 구간 기성 224,583, 전일 마감 총자산 1,800,208과 같은 분 새 지급 후 현재 총자산 1,800,000을 분리했다. T5760 전일 건설중자산 600,000과 같은 분 검증 후 현재 사용 가능 시설 600,000을 확인했다.
- 빠른 공사 최초 수리 지급 20,000을 선급금으로 기록하고 유효 완료 후 총원가 740,000으로 옮겼다. 같은 분 최초 자격·개통과 실제 첫 영업 마감 보고의 Session 공고 조회에서 자산 사본이 보존됐다. 별도 통제 입력에서 미지급 정산과 유효 0·결측·오류를 검증했다.
- 자산 자동 155개 실패 0, W02 309·W05 191·W06 179·W07 372·운영 공급 158개 실패 0. Godot 4.7.2 로드와 정상 headless 시작을 확인했다. 공사 화면 headless 전체는 890개 중 252개 실패다. 구형 P01 Tree 호출 및 대표 초점 복귀 실패는 기준에서도 확인했다. 나머지 초점 조합의 전체 기준 대조는 해당 화면 통합 시 남아 있다.
- 검증본 10경로 소스 매니페스트 SHA-256 `2389644aa94a2e21d87398f4939dba8e2569767240fe36b241f0d76facac05df`, 소스 ZIP `4e2e936190c0f684bfa46fda7751d899a4e3b7a85925e7f57e8562f634dafad0`. 제품 GUI 적용·Design 독립 GUI·Windows 빌드·성능·사용성은 NOT_RUN이다. 게임 명세 변경은 필요 없다.
