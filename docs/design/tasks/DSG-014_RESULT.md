# DSG-014 회사 정보 입력 목업 검수 안내

Desktop 디자인 · AGT-DSG-0006 · 2026-12-13 KST

## 목업 열기

저장소에서 [metromanager-new-game.html](../assets/source/dsg_014/metromanager-new-game.html)을 내려받아 Chrome 등 데스크톱 브라우저로 연다. GitHub 파일 화면에서는 **Download raw file**을 사용한다. 스타일·도형·스크립트가 HTML 한 파일에 들어 있다.

| 확인할 장면 | 조작과 기대 결과 |
| --- | --- |
| 최초 진입 | 첫 화면에서 **게임 시작**을 클릭하거나 Enter를 누른다. 열차가 빨간 환승선을 따라 회사 정보 역에 정차하는 즉시 입력창이 열리고 회사명에 커서가 놓인다. |
| 필수 항목과 선로 개통 | 회사명과 대표자명을 입력하고 시철 또는 사철을 고른다. 앞뒤 공백을 제외한 두 이름과 운영 주체가 모두 채워지면 점선이 실선으로 바뀌고, 오른쪽 역과 **지역 선택으로** 버튼이 함께 활성화된다. 이름을 지우면 구간은 다시 점선이 된다. |
| 입력 유지 | 입력 중 **뒤로** 또는 Esc를 누른다. **취소**는 입력하던 위치로, **확인**은 값을 간직한 채 회사 정보 역으로 돌아간다. 역을 다시 열면 편집을 계속할 수 있다. |
| 다음 역과 복귀 | 필수값을 채운 뒤 오른쪽 역 또는 **지역 선택으로**를 누르면 열차가 다음 역 표식까지 이동한다. 그곳에서 Esc를 누르고 **회사 정보 입력 단계로 돌아가기**를 고르면 입력값이 유지된 폼이 열린다. |

이번 검수 범위는 **지역 선택** 역 표식까지다. 지역 선택 화면·지도와 도시 후보는 후속 기획에서 다룬다.

## 검증 결과

| 항목 | 결과 | 확인 내용 |
| --- | --- | --- |
| 원본 식별 | 일치 | 68,006바이트, SHA-256 `DECDC174343AE814EC346A3F85BDAEC4E85D1F04F16D2091DD797FC6F0744573`, Git blob `72f90aa8eb0e8f7ee15013a85342c1d7c1c78dab` |
| Chrome 브라우저 자동 검증 | PASS | 클릭·Enter·움직임 줄이기에서 정차와 같은 프레임에 폼이 열렸다. 오프라인으로 필수값 검증, 점선·실선 전환, 취소 후 초점, 폼 접기·재열기와 다음 역에서 복귀 후 값 보존을 확인했다. |
| 배치 | PASS | 1920×910 화면에서 입력창을 연 상태로 본선 **환경 설정** 역명과 폼 사이에 40px 여백이 남았다. |
| Godot 자동 테스트 · 프로젝트 로드 · 게임 플레이 · Windows 빌드 | 각각 NOT_RUN | 검수 대상은 독립 실행형 디자인 HTML이다. |

저장소 루트의 PowerShell에서 원본의 길이와 해시를 확인할 수 있다.

```powershell
$mockupPath = 'docs/design/assets/source/dsg_014/metromanager-new-game.html'
(Get-Item -LiteralPath $mockupPath).Length
(Get-FileHash -LiteralPath $mockupPath -Algorithm SHA256).Hash
```

검수 중 발견한 미해결 사항과 추가 명세 변경 요청은 없다. [작업 티켓과 승인 범위](DSG-014_NEW_GAME_COMPANY_MOCKUP.md)

Agent-ID: AGT-DSG-0006
Task-ID: DSG-014
