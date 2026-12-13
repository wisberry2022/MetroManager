# REG-02 국가 지도 및 공간 체계

v1.0 · 2026-12-13 KST · AGT-PLN-0029 · PLN-076 · OWNER 승인 · 범용 POST-MVP

[티켓](../tasks/PLN-076_REG02_NATIONAL_MAP.md) · [결과](../tasks/PLN-076_RESULT.md) · [결정 색인](REG-02_DECISION_INDEX.md) · [통합 검토](REG-02-I_INTEGRATION_REVIEW.md) · [검증](REG-02_EXPECTED_VALIDATION.md)

## 승인 범위

OWNER가 A~H 126건을 모두 B안으로 결정하고 I의 권고 10건을 승인했다. 기존 정책 699건과 기대 사례 374건에 각각 126건과 68건을 더해 825건과 442건이다. REG-02의 제품 검증은 NOT_RUN이다.

- [REG-02-A 국가 지도 기본 체계](REG-02-A_FOUNDATION.md) · 8건
- [REG-02-B 광역 지리 배치](REG-02-B_GEOGRAPHY.md) · 12건
- [REG-02-C 도시 및 하위 공간 구성](REG-02-C_URBAN_SPACE.md) · 14건
- [REG-02-D 경계 및 인접 관계](REG-02-D_ADJACENCY.md) · 16건
- [REG-02-E 지형 및 자연환경](REG-02-E_TERRAIN.md) · 18건
- [REG-02-F 특수 연결 및 교통 가능성](REG-02-F_SPECIAL_LINKS.md) · 18건
- [REG-02-G 시설 공간 판정](REG-02-G_FACILITIES.md) · 20건
- [REG-02-H 지도 및 공간 정보의 타 시스템 연계](REG-02-H_INTEGRATION.md) · 20건

## 적용 순서와 예외

1. [REG-01](REG-01_ADMINISTRATIVE_DIVISIONS.md)의 ID와 해당 시점 경계로 관할을 판정한다. 상위 포함과 같은 단계의 중복을 구별한다.
2. [REG-00-C](REG-00-C_RELATIONS_AND_AUTHORITY.md)의 육상 공유 원칙에 D-Q08의 내륙 하천 예외를 적용한다. E-Q10의 공식 구간 분류를 사용하고 일시적 수위로 변경하지 않는다.
3. 기본 인접, 특수 후보, 물리 시설, 실제 서비스, 회사 접근, 개별 승인을 독립 판정한다. REG-00-C-Q04의 C안과 정부 사전 승인 공공입찰 낙찰 후 재허가를 추가하지 않는 원칙을 유지한다.
4. 대표 소재지·실제 점유·통과·정차·이용 가능·서비스 제공·영향권을 각각 기록한다. 동일 시설·거래·실적은 중복 계상하지 않는다.
5. 전국 실제 좌표·경계·초기 분류·개별 사업 채택은 별도 결정이다. 기존 MVP·C01·세이브, 제품 구현과 HQ 일정을 변경하지 않는다.
