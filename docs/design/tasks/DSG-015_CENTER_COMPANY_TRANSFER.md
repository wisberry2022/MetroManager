# DSG-015 회사 정보 중앙 배치와 메뉴 노선도 축소

디자인 Track A · 2026-12-16 KST · Owner 목업 확정

Owner가 게임 시작을 누른 뒤 오른쪽에 몰린 환승선을 왼쪽으로 옮겨 회사 정보 입력란을 화면 가운데에 배치하도록 요청했다. [DSG-014 확정 원본](../assets/source/dsg_014/metromanager-new-game.html)을 보존하고 [DSG-015 확정 목업](../assets/source/dsg_015/metromanager-new-game.html)을 별도로 보관한다.

## 승인 범위

2026-12-16 KST 디자인 Track A에서 Owner가 중앙 배치와 메뉴 노선도 축소를 반영한 목업을 확정하고 원격 `main` 병합을 요청했다. 이번 요청은 `wisberry2022/MetroManager`의 DSG-015 목업과 디자인 기록에 한해 `codex/DSG-015-center-company-transfer`에서 커밋, 일반 푸시, PR 제출과 필수 검사 통과 후 squash 병합까지 적용한다. 기준 `main`은 `4752ec3ad1428ace1dc3d98bf9ca95bfe9325c2f`이다. 게임 구현, 릴리스와 배포는 범위에서 제외한다.

## 수용 기준

- 정차 시 열차, 회사 정보 역과 입력란의 가로 중심이 화면의 50% 지점에 일치한다. 좌우 두 역은 회사 정보 역에서 같은 거리로 둔다.
- 본선과 빨간 환승선의 교점이 함께 움직인다. 로고와 우하단 메뉴 노선도의 자리를 유지하고 환경 설정 역명과 하단 버튼을 가리지 않는다.
- [회사 정보 기획](../../planning/title-screen/COMPANY_INFORMATION.md)의 도착 즉시 입력, 구간 개통과 재잠금, 초안 보존과 폐기 동작을 유지한다.
- Owner의 추가 요청에 따라 메뉴 노선도를 줄이고 사각 테두리와 배경, 현재 역 순번과 전체 개수 표시를 제거한다. 역명, 현재 위치 강조, 미개통 표시는 유지한다.
- 지역 선택은 역 표식과 회사 정보로 돌아가는 동작까지만 다룬다.

[검수 기록](DSG-015_RESULT.md)

Agent-ID: AGT-DSG-0007
Task-ID: DSG-015
