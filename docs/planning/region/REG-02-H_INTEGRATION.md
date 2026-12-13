# REG-02-H 지도 및 공간 정보의 타 시스템 연계

v1.0 · 2026-12-13 KST · AGT-PLN-0029 · PLN-076 · OWNER 승인 · 범용 POST-MVP

[정본](REG-02_NATIONAL_MAP.md) · [결정 색인](REG-02_DECISION_INDEX.md) · [통합 검토](REG-02-I_INTEGRATION_REVIEW.md) · [기대 검증](REG-02_EXPECTED_VALIDATION.md)

## REG-02-H-Q01

**원본 책임 · B안**

REG는 행정 구조·경계·인접·지형·공간 판정 기준을 맡는다. 시설 설치와 운영, RIF 지표, EMP 배치, DPT 조직, 기관 승인·계약, 재무 거래는 담당 원본을 참조한다.

기대 검증 [TC54](REG-02_EXPECTED_VALIDATION.md#tc54)

## REG-02-H-Q02

**참조 기준 · B안**

행정·시설 ID, 위치·범위, 유효 시점, 경계 버전, 승계 이력을 조합한다. 개명 시 연속성을 보존하며 동명 신설지에 과거를 넘기지 않는다. 저장 형식은 개발 소관이다.

기대 검증 [TC54](REG-02_EXPECTED_VALIDATION.md#tc54)

## REG-02-H-Q03

**조회 범위 · B안**

미진출 지역의 공개 지형·교통·통계를 탐색할 수 있다. 확대, 공개 수준, 회사 조사 결과, 사업 접근을 구분한다. 확대만으로 상세 지질·비공개 심사·타사 자료를 열지 않는다.

기대 검증 [TC55](REG-02_EXPECTED_VALIDATION.md#tc55), [TC67](REG-02_EXPECTED_VALIDATION.md#tc67)

## REG-02-H-Q04

**인구 · B안**

시가지·주거지·개발 밀도·거주 가능 공간으로 분포를 설명한다. 산지와 공단에 평균 밀도를 일괄 적용하지 않는다. 증감·이동은 RIF-01을 따른다.

기대 검증 [TC55](REG-02_EXPECTED_VALIDATION.md#tc55)

## REG-02-H-Q05

**경제 · B안**

사업체·산업·상업·근무지 분포로 출퇴근·교대·방문·통학 후보를 검토한다. 실제 고용과 생산은 RIF-02에 두며 수송을 보장하지 않는다.

기대 검증 [TC56](REG-02_EXPECTED_VALIDATION.md#tc56)

## REG-02-H-Q06

**접근성 · B안**

직선거리가 같아도 실제 경로·이동시간·환승·장벽·공급을 RIF-03에 연계한다. 역 하나로 도시 전체에 균일한 접근성을 주지 않는다.

기대 검증 [TC56](REG-02_EXPECTED_VALIDATION.md#tc56), [TC66](REG-02_EXPECTED_VALIDATION.md#tc66)

## REG-02-H-Q07

**매력도 · B안**

거주·기업 입지·방문별로 접근 개선과 혼잡·소음·경관·토지 제약을 함께 검토한다. 실제 효과와 규모는 RIF-04·07을 따른다.

기대 검증 [TC57](REG-02_EXPECTED_VALIDATION.md#tc57)

## REG-02-H-Q08

**하위 통계 · B안**

승인된 구·동 및 세부 공간, 산업단지, 복수 지역 생활권과 역 이용권역을 분석한다. 중첩된 주민과 사업체를 단순 합산해 전체 규모를 부풀리지 않는다.

기대 검증 [TC57](REG-02_EXPECTED_VALIDATION.md#tc57)

## REG-02-H-Q09

**갱신 · B안**

편입·개발·개통·폐쇄·매립·출입구 신설의 관련 공간과 지표를 식별한다. 행정 재집계와 실제 변화를 분리하고 갱신·공개 시점은 RIF-06에 둔다.

기대 검증 [TC58](REG-02_EXPECTED_VALIDATION.md#tc58)

## REG-02-H-Q10

**성장 영향권 · B안**

실제 접근·생활권·용도·규제·수용력으로 검토한다. 가까운 보호지와 버스로 연결되는 외곽의 차이를 반영한다. 이전과 순증, 추정 기여를 RIF-07에 따라 구분한다.

기대 검증 [TC58](REG-02_EXPECTED_VALIDATION.md#tc58)

## REG-02-H-Q11

**직원 근무지 · B안**

본사 소속과 역·기지·현장 등 실제 근무 위치를 연결한다. 소속·직무·배치 및 근무 이력의 원본은 EMP가 유지한다.

기대 검증 [TC59](REG-02_EXPECTED_VALIDATION.md#tc59)

## REG-02-H-Q12

**출장 · B안**

조사·지원·출장·파견·인사이동·복수 사업장 관리에 거리와 교통 연결을 제공한다. 시간 차감·비용·피로·거부·만족도는 EMP·DPT·재무 소관이다.

기대 검증 [TC59](REG-02_EXPECTED_VALIDATION.md#tc59)

## REG-02-H-Q13

**조직 설치 · B안**

여러 조직의 건물 공유와 한 조직의 복수 활동 장소를 지원한다. 역 개통·지역 진출만으로 조직을 만들지 않는다. DPT-06 한도·비용·생애주기 및 조직 유형 결정권을 유지한다.

기대 검증 [TC60](REG-02_EXPECTED_VALIDATION.md#tc60)

## REG-02-H-Q14

**업무 범위 · B안**

지역·노선·시설·사업별 담당 범위를 조합할 수 있게 위치를 제공한다. 지휘·업무 중복·담당자·충돌 처리는 DPT에 둔다.

기대 검증 [TC60](REG-02_EXPECTED_VALIDATION.md#tc60)

## REG-02-H-Q15

**회사 상태값 · B안**

지역 해금이나 행정 통합으로 자동 평가하지 않는다. 실제 서비스·투자·위험·운영 결과를 승인 기준으로만 참조한다. v0.35의 평가 5개·규모 2개와 1차 종료를 유지한다.

기대 검증 [TC61](REG-02_EXPECTED_VALIDATION.md#tc61), [TC68](REG-02_EXPECTED_VALIDATION.md#tc68)

## REG-02-H-Q16

**재무 · B안**

지역·노선·시설·사업별 투자·유지비·승하차 수입 분석을 지원한다. 복수 표시에 따른 실제 거래 중복을 금한다. 세금·보조금·지가·수입과 비용 배분은 별도다.

기대 검증 [TC61](REG-02_EXPECTED_VALIDATION.md#tc61), [TC68](REG-02_EXPECTED_VALIDATION.md#tc68)

## REG-02-H-Q17

**사업성 · B안**

확정 전 후보 경로·지형·지질·부지·해역·환경·관할·수요·위험과 조사 신뢰도를 비교한다. 전망이나 다른 보고서로 미조사 정확값을 노출하지 않는다.

기대 검증 [TC62](REG-02_EXPECTED_VALIDATION.md#tc62), [TC67](REG-02_EXPECTED_VALIDATION.md#tc67)

## REG-02-H-Q18

**기관 · B안**

기종점 설치, 무정차 통과, 점유, 사업 범위와 잠재 영향을 구분해 관련 기관을 검토한다. 영향권만으로 거부권을 만들지 않는다. 대표 승인·협의 절차는 REG-07과 기관 소관이다.

기대 검증 [TC62](REG-02_EXPECTED_VALIDATION.md#tc62), [TC66](REG-02_EXPECTED_VALIDATION.md#tc66)

## REG-02-H-Q19

**시나리오 · B안**

공통 국토와 주요 지형을 유지하고 시대별 행정 이력·개발·교통·인구·경제·연결·시작 자격·조사·기술은 시나리오와 인피니트별 승인 범위로 설정한다. C01 대응은 REG-08에 남긴다.

기대 검증 [TC63](REG-02_EXPECTED_VALIDATION.md#tc63)

## REG-02-H-Q20

**연속성 · B안**

신설·개명·통합·분할·지도 정정·좌표 충돌·규칙 변경은 승인된 호환 조건으로 적용한다. 노선·시설·직원·부서·접근·계약·정산·통계·실적을 보존하고 자동 이전·해고·회수·소급 중복을 금한다. 전환 실패 처리는 REG-08·개발 소관이다.

기대 검증 [TC63](REG-02_EXPECTED_VALIDATION.md#tc63), [TC68](REG-02_EXPECTED_VALIDATION.md#tc68)
