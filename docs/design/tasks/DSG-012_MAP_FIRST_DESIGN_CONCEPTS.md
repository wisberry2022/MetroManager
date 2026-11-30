# DSG-012 · PM-027 지도 기반 시안 3안 공개

- Design Track A / AGT-DSG-0005 / 2026-11-30 KST
- 제출 기준 main `23cc8136a34bcd1a985eaf91e28f5f99db9bfc7b`
- 브랜치 `codex/DSG-012-map-first-design-concepts` / 대상 `wisberry2022/MetroManager:main`
- 상태 `OWNER_GIT_SUBMISSION_AND_MERGE_AUTHORIZED / DIRECTION_SELECTION_PENDING`

## 범위와 근거

Owner는 2026-11-29 Design 대화에서 지도 중심 화면과 작업 상태줄 아이콘에서 열리는 사업 관리·회사 정보 팝업을 요청했다. PM-027 부서 요청서 §2에 연결한 A/B/C 목업은 이 조건과 동일한 S01·P07 공통 입력을 사용한다. [PM-027 착수안](../../hq/PM-027_POST_MVP_DESIGN_RESET_BRIEF.md) · [Design 요청서](../../hq/requests/PM-027_DESIGN_RESET_DEPARTMENT_REQUESTS.md)

Owner는 2026-11-30 같은 Design 대화에서 현재 로컬에 생성된 시안 3안의 원격 PR 생성 및 main 병합을 직접 요청했다. 이번 3안의 공개본 준비, 커밋·일반 푸시·PR 생성과 두 필수 CI 성공 후 squash main 병합에 적용한다. 요청의 효력은 이 제출과 병합 완료까지다. 제품 적용, 방향 채택, 타 부서/Git 후속 변경 및 공개 빌드 배포는 별도 범위다.

공개 산출물은 HTML·CSS·JS 목업, 시안별 S01/P07 캡처와 A 기본 지도, 브라우저 검증 요약, 비교 결과서 및 진입점이다. 공개본 링크는 저장소 정본과 공개 캡처에 연결한다. 기존 문서의 판정과 저자 기록을 유지한다.

## 수용 기준

- 같은 승인 역명·간선과 동일 장면의 S01 계획·P07 보고로 3안을 비교할 수 있다.
- 지도는 계속 표시되고 작업 상태줄에서 팝업을 연다. 역 읽기→편집→다음 업무, 보고→공고 조회→복귀를 목업에서 확인할 수 있다.
- 정상/선택/포커스, 잠금과 사유, 유효 0/없음/오류, 긴 이름·금액을 구별한다.
- 브라우저 검증과 실제 게임 검수를 구분한다. 게임 자동 검사·Godot 로드·제품 GUI·빌드·성능·사람 사용성은 `NOT_RUN`이다.

[비교 결과서](DSG-012_RESULT.md) · [목업 시작 파일](../assets/source/dsg_012/index.html)
