# PLN-024 — MVP 역명 승인본 게시 및 미래 작명 아이디어 등록

- 담당: Planning 추적 / AGT-PLN-0003 / 2026-11-29 (Asia/Seoul).
- 상태: **OWNER_CONTENT_APPROVED / OWNER_GIT_AND_MERGE_AUTHORIZED / SUBMISSION_PREPARED**.
- 저장소: `wisberry2022/MetroManager`.
- 제출 기준 main: `f88a0f9f94a9959afb496edc12d10c539802d4ba`.
- 작업 브랜치: `codex/PLN-024-station-name-content`; PR base: `main`.
- [승인 역명 정본](../PLN-024_MVP_STATION_NAMES_APPROVED.md) / [결과](PLN-024_RESULT.md).

## 1. Owner 콘텐츠 승인과 미래 아이디어 등록

현재 Planning 대화의 직접 지시:

> 좋습니다. 역명 12개 초안을 승인합니다. 승인 내용을 문서에 반영해주세요. 디자이너 에이전트에게도 통보해주세요. 단, 현재의 역명 12개는 MVP에서 사용하는 것이며, 추후에는 플레이어의 회사가 사업 착수 시 공사구간별 역명을 임의로 등록할 수 있도록 하는 기획을 아이디어 저장소에 등록해주세요

이에 따라 MVP용 12행의 콘텐츠 승인과 로컬 문서 반영·Design 통보를 완료하고, [PLN-IDEA-010](../idea-library/PLN-IDEA-010.md)을 로컬 등록했다. 이름·ID·행정 소속·좌표는 변경하지 않았다. 당시에는 Git 제출 권한을 포함하지 않았으며 아래 후속 지시로 갱신됐다.

선행 담당·공급 창구·적용 시점은 [OD-PM023-03](https://github.com/wisberry2022/MetroManager/issues/186#issuecomment-7249906985)을 유지한다. 실제 MVP 이름 적용은 Stage 3 이후·MVP 최종 인수 전이다. 미래 플레이어 작명은 상세 기획·기능 승인 대상인 BACKLOG다.

## 2. Owner Git 제출·main 병합 승인

현재 Planning 대화의 후속 직접 지시:

> 기획 에이전트. Git 원격 PR 생성해주고 main에 병합까지 진행해주세요

이 지시는 위 승인 산출물의 원격 제출과 main 병합을 허용한다. 대상 저장소·작업·브랜치는 본문 식별값을 따르며, 필요한 문서 정리·Commit·일반 Push·PR 생성·필수 검사 확인 후 squash 병합까지 이번 제출 및 같은 범위 검수 대응에 적용한다. 이전의 Git 미승인 표기를 현재 권한으로 사용하지 않는다.

제품 코드/데이터·타 부서 산출물·정책/CI 수정, 강제 Push·검사 우회·main 직접 쓰기·자동 병합·릴리스/배포는 포함하지 않는다. 이름 콘텐츠 승인과 병합을 Design 수용·실제 제품 적용·Stage 인수로 확대하지 않는다. 승인 원문은 Owner 보관 Planning 대화에 있으며 공개 원문 URL은 없다.

## 3. 변경 경로와 수용 기준

| 경로 | 변경 목적 |
| --- | --- |
| `docs/planning/PLN-024_MVP_STATION_NAMES_APPROVED.md` | 승인된 로컬 12행·표기 기준·MVP 한정·출처/버전을 공개 기획 정본으로 게시 |
| `docs/planning/idea-library/PLN-IDEA-010.md` | 미래 사업 착수 시 공사구간별 플레이어 역명 등록 아이디어·미결 세칙 |
| `docs/planning/idea-library/README.md` | 기존 9개 항목을 보존하고 신규 항목 연결 |
| 본 티켓 | 콘텐츠·Git·병합 승인 원문과 실행 범위 |
| `docs/planning/tasks/PLN-024_RESULT.md` | 검증·출처·전달 및 제출 상태 기록 |

12행 내용 불변, 현재 MVP와 미래 기능 분리, 링크·텍스트 형식·기획 경로만 변경, 일반 커밋 부모 1개와 필수 policy/department-policy SUCCESS를 확인한다. 공유 checkout의 기존 데이터 2개와 타 세션 작업을 보존한다. PLN-024/PLN-IDEA-010과 작업 브랜치는 제출 전 원격에서 충돌 없음으로 재확인했다.

API로 제출할 때 로컬 훅이 자동 실행되지 않는 점을 명시하고, GITHUB_SUBMISSION의 원격 main 포함·부모·정확한 경로·expected SHA 절차를 적용한다. 실제 head/CI/merge SHA는 PR과 완료 보고에 기록한다.

