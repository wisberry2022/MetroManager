# PLN-024 — MVP 역명·미래 작명 아이디어 제출 결과

- 담당: AGT-PLN-0003 / 2026-11-29 (Asia/Seoul).
- 상태: **OWNER_CONTENT_APPROVED / DESIGN_NOTIFIED / OWNER_GIT_AND_MERGE_AUTHORIZED / SUBMISSION_PREPARED**.
- 승인: [PLN-024 티켓](PLN-024_STATION_NAME_CONTENT.md) §1·2.
- base: `f88a0f9f94a9959afb496edc12d10c539802d4ba`.
- [MVP 역명 정본](../PLN-024_MVP_STATION_NAMES_APPROVED.md) / [미래 작명 아이디어](../idea-library/PLN-IDEA-010.md).

## 변경 결과

승인된 MVP 역명 12행을 공개 기획 문서로 옮겼다. content_version `2026.11.29-approved.1`, locale `ko-KR` 및 이름·ID·구/동·좌표는 승인 로컬본과 같다. 원본 문서 SHA256은 `3d71ea7b77b164360bf44211a4eb2cd2cff6dcd8cacb0703fbadd2a3e435b343`이다.

미래 플레이어 회사의 사업 착수 시 공사구간별 역명 등록은 PLN-IDEA-010 / BACKLOG로 목록에 연결했다. 등록 자체를 현재 MVP 작명 UI·기능 구현 승인으로 확대하지 않는다. 변경 범위는 티켓의 기획 Markdown 5개이며 제품·타 부서·정책/CI 변경은 없다.

## 검증과 증거

| 확인 | 결과·범위 |
| --- | --- |
| 원격 기준 | 준비 base와 재조회 main이 f88a0f9…로 동일. 원본 대조 db41e122… 이후 변경은 PLN-023 기획3개이며 W01·DATA §2·관련 제품/검사 불변 |
| 기존 로컬 검사 | doctor PASS. policy check 845파일/GDScript70 PASS, exit0. 승인 이름 12행·소속/좌표·NFC·UTF-8/LF·링크 검사 PASS. 이전 로컬4개 문서 준비 기록이며 이번 공개5개 검증과 구별 |
| 공개 문서 검사 | Python 인라인 정적 대조 PASS: 승인 로컬본과 12행·명명 기준 불변, 원본 ID/소속/좌표 일치, 기획5개 경로·텍스트/상대 링크·기존 목록9행 보존. exit0 |
| 이번 제출 정책 검사 | `../../.venv/Scripts/python.exe tools/policy.py check`: 846파일/GDScript70 PASS, exit0. `git diff --check` PASS. 게임 실행은 아님 |
| Git/API 제출 | 최신 main과 작업 브랜치·중복 ID 확인. API 쓰기는 로컬 훅 자동 실행 없음; 원격 SHA·부모1개·base tree 보존·기획5개 경로와 expected SHA로 검증. head/CI/병합 결과는 PR·완료 보고에 기록 |
| 원격 보호 | main protected=true. 상세 보호 설정 GET은 연결 권한403으로 NOT_VERIFIED. 실제 PR의 필수 두 CI·mergeability를 확인하며 우회하지 않음 |
| Design 전달 | Owner 직접 지시로 AGT-DSG-0005에 승인 로컬본·해시·12행·MVP 한정·미래 아이디어·표현 검토 범위 전달 완료. 본 기획 문서에서 소관 표현 수용을 대신 판정하지 않음 |
| 기존 작업 보존 | 공유 main의 데이터2개 미커밋 변경 보존, 격리 사본에서 자기 기획 문서만 준비 |

문서/정책 검사를 실제 게임 검증으로 세지 않는다. 게임 자동검사·Godot 로드·실제/독립 GUI·빌드·export는 **NOT_RUN**. 현재 MVP 게임 규칙·경제·시간·행정·좌표 명세 변경 요구 **NONE**이다.

## 후속과 기록 해석

이 결과서는 제출 직전 상태로 작성됐다. PR head·필수 검사·main 병합은 실제 원격 기록으로 후속 확인하며, 이 파일만으로 이미 실행한 것으로 간주하지 않는다. Owner는 이번 PR 생성과 main 병합까지 승인했다.

이름의 제품 적용은 Stage 3 이후·MVP 최종 인수 전이며 Design 표현 검토와 DEV 실제 공급 계약/제품 적용을 연결한다. 미래 작명 세칙은 BACKLOG다. 기존 DI-03 제품 수용·DEV-027 DONE·S3-12 인수와 관측 한계 처분을 유지한다.

