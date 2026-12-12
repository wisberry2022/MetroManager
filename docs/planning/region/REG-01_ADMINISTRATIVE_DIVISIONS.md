# REG-01 v1.0 국가 및 행정구역 체계

OWNER 승인 / 범용 POST-MVP / PLN-073 / AGT-PLN-0026. 102개 B안, H 권고 10개, 기대 검증 48 NOT_RUN, 미결 24 OPEN.

국가 직속 특별시 1·광역시 10·도(都) 23·도(島) 3 = 37. 일반시 182(173+9), 도시 총 193. 특별시·광역시는 동일 구역의 복수 역할이며 중복 집계 금지. 군·구·읍면동리 실제 배치 미확정. 행정·지리·접근·사업·운영 상태 독립. 기존 MVP·C01·세이브 변경 없음.

- [REG-01-A](REG-01-A_FOUNDATION.md): 8건
- [REG-01-B](REG-01-B_UPPER_ADMINISTRATIVE_DIVISIONS.md): 12건
- [REG-01-C](REG-01-C_BASIC_ADMINISTRATIVE_DIVISIONS.md): 14건
- [REG-01-D](REG-01-D_SUBDIVISIONS.md): 16건
- [REG-01-E](REG-01-E_IDENTITY_AND_NAMING.md): 16건
- [REG-01-F](REG-01-F_ADMINISTRATIVE_CHANGES.md): 18건
- [REG-01-G](REG-01-G_SYSTEM_INTEGRATION.md): 18건

[결정 색인](REG-01_DECISION_INDEX.md) · [통합 검토](REG-01-H_INTEGRATION_REVIEW.md) · [티켓](../tasks/PLN-073_REG01_ADMINISTRATIVE_DIVISIONS.md)

## 허용 행정 위계

| 상위 유형 | 허용 직속 하위 유형 |
|---|---|
| 국가 | 특별시·광역시·도(都)·도(島) |
| 특별시 | 자치구 (군 예외 별도 승인) |
| 광역시 | 자치구·군 |
| 도(都)·도(島) | 일반시·군 |
| 일반시 | 행정구·읍·면·동 |
| 자치구 | 동 |
| 행정구 | 읍·면·동 |
| 군 | 읍·면 |
| 읍·면 | 리 |
| 동·리 | 최하위 기본 행정구역 |

허용 위계는 실제 모든 구역의 설치 의무가 아니다. 동일 시점 직속 행정 소속은 하나이며 비행정 관계는 복수 가능하다. [OWNER 원안](OWNER_CONCEPT.md)의 기존 명칭·소속을 보존한다. 한경특별시와 광역시의 지리 권역은 행정 소속이 아니다.

## 적용 경계

행정구역 정본과 RIF 지표, 시설 및 실제 서비스, 회사 접근과 개별 사업 승인, 직원·조직·재무·기관 평가를 독립 관리한다. 변경 결정과 실제 효력을 구분하고 연속성에 따라 ID를 유지·신설하며 폐지 ID는 재사용하지 않는다. 플레이어 직접 변경·자동 승격·자동 접근 확대는 허용하지 않는다. 변경 사건 및 적용 범위·구체적 조건은 별도 승인한다.

REG-02 지도·경계, REG-03 초기 선택, REG-04~06 확장, REG-07 관할, REG-08 적용은 후속이다. 기존 MVP·C01·P01 대응·세이브·제품 구현에는 자동 적용하지 않는다. [후속 미결](REG-01-H_INTEGRATION_REVIEW.md#open-questions).
