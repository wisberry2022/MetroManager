# PM-028 검증 결과

HQ / AGT-PM-0004 · 2026-12-13 KST · [작업 티켓](PM-028_MVP_ACCEPTANCE_CLOSEOUT.md) · [인수 종료 기록](../PM-028_MVP_ACCEPTANCE_CLOSEOUT.md)

이번 제출은 위 두 파일과 [HQ 색인](../README.md), 이 결과 및 [출처 목록](PM-028_PROVENANCE.json)까지 5개 경로에 한정한다. 원본 이슈의 이전 판단·댓글, 제품 코드와 시험 자료는 보존한다. 게임 명세 변경 및 신규 RFC 필요 사항은 없다.

## 근거 대조

- [Owner 결정](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7663089469)을 기록했다. GitHub Sub-issues 조회에서 #222의 직계 하위는 #223~#227, #227의 직계 하위는 0건이었다. #223~#226은 각각 completed였다. #227과 #222의 최종 처리 및 이 제출의 병합 결과는 각 이슈와 PR에 남긴다.
- `Get-FileHash -Algorithm SHA256`으로 인수 EXE·PCK·제품 매니페스트를 [DEV-039 기록](https://github.com/wisberry2022/MetroManager/issues/227#issuecomment-7649650038)과 대조했다. 세 해시가 일치했다. `git cat-file --batch`로 #307 병합본과 매니페스트의 103개 경로를 대조했다. 102개는 바이트 일치, `scripts/ui/stage1_map.gd`는 LF를 CRLF로 바꾸면 SHA-256이 일치했다.
- `git diff --name-only 3ba0db3 db76ed7` 결과는 디자인 7개·기획 20개·인프라 3개로 모두 docs 아래였다. 이슈의 기존 인수 빌드와 문서 기준 main을 구분했다.
- GitHub에서 main 보호와 필수 검사 두 개를 확인했다. 아래는 제품 PR별 최종 제출 head의 성공한 Actions 실행이다. 제출 및 병합 SHA는 앞 10자리다.

| 제품 근거 | 제출 head | 병합 SHA | 성공한 검사 |
| --- | --- | --- | --- |
| [#249](https://github.com/wisberry2022/MetroManager/pull/249) · DEV-029 | `164f0fa887` | [9e8bcab952](https://github.com/wisberry2022/MetroManager/commit/9e8bcab952a799c825fbcc8795952d998b450315) | [policy](https://github.com/wisberry2022/MetroManager/actions/runs/47494798122) · [department-policy](https://github.com/wisberry2022/MetroManager/actions/runs/47494798631) |
| [#260](https://github.com/wisberry2022/MetroManager/pull/260) · DEV-030 | `dcf9687f19` | [715cde310b](https://github.com/wisberry2022/MetroManager/commit/715cde310b6a0741fd7145a7cd42ecd03d0d4f18) | [policy](https://github.com/wisberry2022/MetroManager/actions/runs/47521522314) · [department-policy](https://github.com/wisberry2022/MetroManager/actions/runs/47521522753) |
| [#269](https://github.com/wisberry2022/MetroManager/pull/269) · DEV-031 | `95217961c4` | [d8152c3428](https://github.com/wisberry2022/MetroManager/commit/d8152c34282c3b182f4c2e97921c9ef87cc4b836) | [policy](https://github.com/wisberry2022/MetroManager/actions/runs/47598176438) · [department-policy](https://github.com/wisberry2022/MetroManager/actions/runs/47598176832) |
| [#272](https://github.com/wisberry2022/MetroManager/pull/272) · DEV-031 | `716ba15bdc` | [4edc87ba30](https://github.com/wisberry2022/MetroManager/commit/4edc87ba3026490439f99bf23fa6f45b009e04e1) | [policy](https://github.com/wisberry2022/MetroManager/actions/runs/47606191638) · [department-policy](https://github.com/wisberry2022/MetroManager/actions/runs/47606192068) |
| [#273](https://github.com/wisberry2022/MetroManager/pull/273) · DEV-031 | `c4d084f105` | [e1a978f326](https://github.com/wisberry2022/MetroManager/commit/e1a978f3267a602506721921807be52ece745014) | [policy](https://github.com/wisberry2022/MetroManager/actions/runs/47610175457) · [department-policy](https://github.com/wisberry2022/MetroManager/actions/runs/47610175759) |
| [#279](https://github.com/wisberry2022/MetroManager/pull/279) · DEV-032 | `b74f3f7431` | [899ba3f16c](https://github.com/wisberry2022/MetroManager/commit/899ba3f16c15ee904fe540b1d43c979f2b7562ce) | [policy](https://github.com/wisberry2022/MetroManager/actions/runs/47617506199) · [department-policy](https://github.com/wisberry2022/MetroManager/actions/runs/47617506621) |
| [#284](https://github.com/wisberry2022/MetroManager/pull/284) · DEV-033 | `f122d1c849` | [af69d27e54](https://github.com/wisberry2022/MetroManager/commit/af69d27e54fb6cd6087830529adb129d8e502be1) | [policy](https://github.com/wisberry2022/MetroManager/actions/runs/47625588195) · [department-policy](https://github.com/wisberry2022/MetroManager/actions/runs/47625588666) |
| [#285](https://github.com/wisberry2022/MetroManager/pull/285) · DEV-035 | `ec3f087cfb` | [ac2066621a](https://github.com/wisberry2022/MetroManager/commit/ac2066621a3f3da38f951a0d8f1c28bef812e2ce) | [policy](https://github.com/wisberry2022/MetroManager/actions/runs/47630362269) · [department-policy](https://github.com/wisberry2022/MetroManager/actions/runs/47630362581) |
| [#292](https://github.com/wisberry2022/MetroManager/pull/292) · DEV-034 | `45833f1483` | [d632738dad](https://github.com/wisberry2022/MetroManager/commit/d632738dad51fbb786d1643ed60623119ca03710) | [policy](https://github.com/wisberry2022/MetroManager/actions/runs/48050466946) · [department-policy](https://github.com/wisberry2022/MetroManager/actions/runs/48050467462) |
| [#297](https://github.com/wisberry2022/MetroManager/pull/297) · DEV-036 | `dfd60fe9da` | [8123499c01](https://github.com/wisberry2022/MetroManager/commit/8123499c013470f87066bcfe0b97afec05493f1b) | [policy](https://github.com/wisberry2022/MetroManager/actions/runs/48542212267) · [department-policy](https://github.com/wisberry2022/MetroManager/actions/runs/48542212711) |
| [#301](https://github.com/wisberry2022/MetroManager/pull/301) · DEV-037 | `85c40e08ec` | [6a7e8f3ed2](https://github.com/wisberry2022/MetroManager/commit/6a7e8f3ed2498a12875aae86180c8e09d4bda459) | [policy](https://github.com/wisberry2022/MetroManager/actions/runs/48939346368) · [department-policy](https://github.com/wisberry2022/MetroManager/actions/runs/48939346545) |
| [#302](https://github.com/wisberry2022/MetroManager/pull/302) · DEV-038 | `6678b4c4cf` | [170f1e1442](https://github.com/wisberry2022/MetroManager/commit/170f1e1442c7a2bf60cfc1f92d667bf3b6de9f63) | [policy](https://github.com/wisberry2022/MetroManager/actions/runs/48950474380) · [department-policy](https://github.com/wisberry2022/MetroManager/actions/runs/48950474584) |
| [#307](https://github.com/wisberry2022/MetroManager/pull/307) · DEV-039 | `6e29fbfe65` | [3ba0db3224](https://github.com/wisberry2022/MetroManager/commit/3ba0db3224c58998b61688a847d519ec6e726739) | [policy](https://github.com/wisberry2022/MetroManager/actions/runs/48967522757) · [department-policy](https://github.com/wisberry2022/MetroManager/actions/runs/48967522879) |

## 이번 HQ 검증 범위

- `tools/policy.py doctor`로 로컬 훅과 도구를 확인했다. 문서·링크·출처·정책 검사, 커밋 후 `tools/policy.py preflight`, 이 PR의 필수 검사와 최종 SHA는 PR에 기록한다. 출처 진단은 `REPORT_ONLY`다.
- 이번 변경은 결정과 증거를 연결하는 문서 작업이다. 신규 게임 자동 테스트, Godot 프로젝트 로드, 플레이·GUI, Windows 빌드, 통합 성능, 참여자 사용성은 각각 `NOT_RUN`이다.
- 현 상태로 인수한 시각 차이, 원인 미확인 입력 관측, 성능 예외, 참여자 사용성 및 보관·복구 이월은 [후속 판단](../PM-028_MVP_ACCEPTANCE_CLOSEOUT.md#예외와-후속-판단)에 남긴다. 후속 범위의 검증 결과를 미리 확정하지 않는다.
