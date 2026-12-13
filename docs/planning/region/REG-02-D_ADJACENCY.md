# REG-02-D 경계 및 인접 관계

v1.0 · 2026-12-13 KST · AGT-PLN-0029 · PLN-076 · OWNER 승인 · 범용 POST-MVP

[정본](REG-02_NATIONAL_MAP.md) · [결정 색인](REG-02_DECISION_INDEX.md) · [통합 검토](REG-02-I_INTEGRATION_REVIEW.md) · [기대 검증](REG-02_EXPECTED_VALIDATION.md)

## REG-02-D-Q01

**경계선 · B안**

능선·하천·평야·해안 및 과거 조정을 반영한 실제 공간 경계선을 기준으로 한다. 대표점 간 거리만으로 경계를 만들지 않는다.

기대 검증 [TC18](REG-02_EXPECTED_VALIDATION.md#tc18)

## REG-02-D-Q02

**관할 완전성 · B안**

동일 행정 분할의 관할 육지에 면적 중복·공백을 허용하지 않는다. 산지·무인도도 포함한다. 상하 포함과 생활권 중첩은 허용하며 경계 시설은 G를 따른다.

기대 검증 [TC18](REG-02_EXPECTED_VALIDATION.md#tc18)

## REG-02-D-Q03

**상하 포함 · B안**

하위 영역을 직속 상위 관할 안에 둔다. 해당 단계에서 완전 분할을 설정했다면 하위 영역 합집합은 상위 관할과 일치한다. 모든 단계의 설치를 강제하지 않는다.

기대 검증 [TC19](REG-02_EXPECTED_VALIDATION.md#tc19)

## REG-02-D-Q04

**변경 효력 · B안**

승인된 변경의 공식 결정일·효력일·대상·사유·전후 경계 및 인접을 기록한다. 시가지 확장만으로 변경하지 않는다.

기대 검증 [TC19](REG-02_EXPECTED_VALIDATION.md#tc19)

## REG-02-D-Q05

**공유 구간 · B안**

길이가 양수인 공식 육상 공유 구간은 별도 최소 길이 없이 인정한다. 유효한 10m도 포함하되 좌표 오차와 서로 떨어진 구역은 제외한다.

기대 검증 [TC20](REG-02_EXPECTED_VALIDATION.md#tc20)

## REG-02-D-Q06

**점 접촉 · B안**

모서리 한 점만 닿으면 접촉 사실만 기록한다. 네 도시가 만나는 대각선 두 도시에는 기본 인접이나 자동 특례를 부여하지 않는다.

기대 검증 [TC20](REG-02_EXPECTED_VALIDATION.md#tc20)

## REG-02-D-Q07

**산맥 · B안**

도로·철도나 통행 가능한 고개가 없어도 육상 공유 경계를 인정한다. 터널·우회 필요성과 허가 가능성은 독립 검토한다.

기대 검증 [TC21](REG-02_EXPECTED_VALIDATION.md#tc21)

## REG-02-D-Q08

**내륙 하천 예외 · B안**

REG-00-C-Q02 육상 원칙의 승인된 상세 예외다. 공식 내륙 하천 구간을 따라 유효한 행정경계를 공유하면 폭이나 교량 유무와 관계없이 기본 인접이다. 단순히 같은 강에 접한 두 도시로 확대하지 않는다.

기대 검증 [TC21](REG-02_EXPECTED_VALIDATION.md#tc21), [TC64](REG-02_EXPECTED_VALIDATION.md#tc64)

## REG-02-D-Q09

**호수·저수지 · B안**

호수·저수지 안에서만 경계를 공유하면 기본 인접에서 제외한다. 교량만으로 바뀌지 않는다. 다른 육상 공유 구간이 있으면 그 구간으로 인정하고 수역 연결은 별도 검토한다.

기대 검증 [TC22](REG-02_EXPECTED_VALIDATION.md#tc22), [TC64](REG-02_EXPECTED_VALIDATION.md#tc64)

## REG-02-D-Q10

**월경지 · B안**

연속 영역을 기본으로 하되 분리된 영토의 최초 배치와 변경으로 인한 신설은 각각 명시적 승인이 있어야 한다.

기대 검증 [TC22](REG-02_EXPECTED_VALIDATION.md#tc22)

## REG-02-D-Q11

**월경지 인접 · B안**

월경지와 이웃의 유효 경계는 지리적 인접이다. 본체에서만 운영하는 회사의 원거리 확장 인정 조건은 REG-04에서 검토한다.

기대 검증 [TC23](REG-02_EXPECTED_VALIDATION.md#tc23)

## REG-02-D-Q12

**완전 포위 · B안**

근거와 승인이 있는 포위 형태를 제한적으로 허용한다. 내부 도시와 외부 군의 인접에서 군 너머 도시와의 직접 인접은 파생되지 않는다. 시작 적합성은 REG-03으로 넘긴다.

기대 검증 [TC23](REG-02_EXPECTED_VALIDATION.md#tc23)

## REG-02-D-Q13

**복수 공유 구간 · B안**

행정구역 ID 쌍별 관계는 하나로 센다. 12·8·3km 세 구간이라면 각 위치와 특성, 합계 23km를 보존하고 이웃은 한 곳이다.

기대 검증 [TC24](REG-02_EXPECTED_VALIDATION.md#tc24)

## REG-02-D-Q14

**연결 단계 · B안**

직접 관계로부터 간접 단계를 분석한다. A–B–C에서 A와 C의 별도 경계가 없다면 2단계이며 직접 인접이나 사업 자격이 생기지 않는다.

기대 검증 [TC24](REG-02_EXPECTED_VALIDATION.md#tc24), [TC65](REG-02_EXPECTED_VALIDATION.md#tc65)

## REG-02-D-Q15

**대칭성 · B안**

A와 B의 지리적 인접은 양방향 공통이다. 회사마다 A만, B만, 양쪽 모두 접근할 수 있고 그 차이는 공통 지도를 바꾸지 않는다.

기대 검증 [TC25](REG-02_EXPECTED_VALIDATION.md#tc25)

## REG-02-D-Q16

**인접 재판정 · B안**

변경 효력일부터 새 경계로 다시 판정한다. 과거 관계·실적은 보존하고 해금 취소·자동 확대·노선 중단·계약 소멸 없이 승계와 실적 인정을 담당 정책으로 넘긴다.

기대 검증 [TC25](REG-02_EXPECTED_VALIDATION.md#tc25), [TC68](REG-02_EXPECTED_VALIDATION.md#tc68)
