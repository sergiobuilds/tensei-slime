# Tensei Slime

> 전생해도 기억하고, 잡템은 먹어 치우는 레포 슬라임.

AI 에이전트가 만든 임시 문서, 중복 지도, 낡은 handoff, 흩어진 작업 기록을 먹고,
프로젝트를 하나의 `MasterMap`으로 다시 환생시킵니다.

여기까지가 은유입니다.
그 다음부터는 계약입니다.

Tensei Slime은 AI 에이전트가 장기적으로 관리하는 레포지토리를 위한
프로젝트 일관성 계층입니다. 프로젝트의 계층 구조, 결정 기록, 문서 생성 규칙,
검증 훅을 하나의 작동 방식으로 묶습니다.

## 왜 필요한가

AI 코딩 에이전트는 파일을 잘 만듭니다. 문제는 너무 잘 만든다는 것입니다.

한 번의 작업에서는 괜찮아 보입니다. 하지만 세션이 바뀌고, 에이전트가 바뀌고,
작업이 여러 갈래로 쌓이면 레포는 금방 흐려집니다.

- 어떤 문서가 현재 정본인지 알기 어려워집니다.
- 하위 프로젝트마다 별도 지도나 계획서가 생깁니다.
- 예전 handoff와 archive가 현재 상태처럼 읽힙니다.
- 결정의 이유는 채팅 로그 속으로 사라집니다.
- 다음 에이전트는 프로젝트를 이어받는 대신 다시 추측합니다.

Tensei Slime은 이 문제를 "더 좋은 프롬프트"로 해결하지 않습니다.
프로젝트가 반드시 돌아와야 하는 구조를 만듭니다.

## 회계에서 온 아이디어

Tensei Slime의 출발점은 회계의 `비목 / 세목 / 세세목` 사고방식입니다.

회계에서는 비용을 아무 데나 넣지 않습니다. 큰 항목과 작은 항목을 나누고,
서로 섞이면 안 되는 것들을 분리합니다. 같은 비용을 두 번 잡지 않고,
근거 없는 분류를 만들지 않습니다.

Tensei Slime은 이 사고방식을 AI 프로젝트에 적용합니다.

| 회계적 사고 | 프로젝트에서의 표현 |
|---|---|
| 비목 | 최상위 프로젝트 |
| 세목 | 하위 프로젝트 |
| 세세목 | 작업 단위 |
| 전표와 증빙 | `Chronicle`과 자료 문서 |
| 계정과목 통제 | `Four Drawers`와 `Gatekeeper` |

즉, 이 도구는 단순한 문서 정리기가 아닙니다.
회계사가 레포지토리를 본다면 어떻게 계층화하고, 분류하고, 중복을 막을지에 대한 구현입니다.

## 핵심 구성

| 구성요소 | 역할 |
|---|---|
| `MasterMap` | 프로젝트의 단일 입구이자 계층 구조입니다 |
| `Chronicle` | 결정과 운영 이력을 남기는 append-only 기록입니다 |
| `Four Drawers` | 문서를 네 종류로만 제한하는 문서 분류 모델입니다 |
| `Gatekeeper` | 구조가 깨지는 것을 막는 검사기와 훅입니다 |

## MasterMap

`MasterMap`은 프로젝트의 현재 상태를 보는 단일 입구입니다.

모든 작업은 이 계층 안에서 관리됩니다.

```text
MasterMap
  1. 최상위 프로젝트      # 회계의 비목에 해당
    1.1 하위 프로젝트    # 회계의 세목에 해당
    1.2 하위 프로젝트
      1.2.1 작업 단위   # 회계의 세세목에 해당
      1.2.2 작업 단위
  2. 최상위 프로젝트
```

에이전트는 아무 파일이나 열고 시작하지 않습니다.
먼저 `docs/MASTER-MAP.md`를 읽고, 현재 작업이 어느 계층에 속하는지 확인합니다.

작업이 끝나면 다시 `MasterMap`으로 돌아와 상태를 갱신합니다.
그래서 열 번째 에이전트가 와도 프로젝트를 처음부터 추측하지 않습니다.

## Chronicle

`Chronicle`은 결정 기록입니다.

코드 diff에는 남지 않지만 프로젝트 이해에 필요한 것들이 있습니다.

- 왜 이 방향을 선택했는지.
- 어떤 접근을 버렸는지.
- 어떤 수동 조치를 했는지.
- 무엇을 보류했는지.

이런 내용은 `docs/CHRONICLE.md`에 append-only로 남깁니다.
프로젝트가 전생해도 기억을 잃지 않게 하는 장치입니다.

## Four Drawers

Tensei Slime은 문서를 네 종류로만 나눕니다.
회계에서 계정과목을 아무렇게나 늘리지 않는 것처럼, 문서도 정해진 서랍 밖으로 늘리지 않습니다.

| 서랍 | 의미 | 기본 위치 |
|---|---|---|
| Map | 현재 프로젝트 구조와 상태 | `docs/MASTER-MAP.md` |
| Decision | 결정과 이유 | `docs/CHRONICLE.md` |
| Material | 원자료, 명세, 분석 | `docs/` |
| Work | 진행 중인 작업 산출물 | 워크플로우별 작업 폴더 |

검사기는 이를 `project-map`, `project-decision`, `project-material`, `project-work` 네 값으로만 받습니다.
새 문서를 만들기 전에 먼저 어느 서랍에 들어갈지 정해야 합니다.
들어갈 서랍이 없으면 새 문서를 만들지 않고 기존 정본에 흡수합니다.

## Gatekeeper

`Gatekeeper`는 말로만 존재하는 규칙을 검사 가능한 계약으로 바꿉니다.

포함된 검사기는 다음을 확인합니다.

- `MASTER-MAP.md`는 최상위 프로젝트의 `docs/` 아래 하나만 존재해야 합니다.
- 하위 프로젝트는 별도 `MASTER-MAP.md`를 만들지 않고 상위 `MasterMap`에 기록해야 합니다.
- `docs/` 안의 자료 문서는 `MasterMap`에 등록되어 있어야 합니다.
- 정본 문서는 Four Drawers 중 하나의 metadata 계약을 가져야 합니다.
- 프로젝트 scaffold는 항상 같은 최소 구조를 만들어야 합니다.

## 구성 파일

```text
bin/        Gatekeeper 검사기
docs/       Tensei Slime 자체의 MasterMap과 설명 문서
hooks/      git hook 샘플
skills/     에이전트용 skill adapter
templates/  MasterMap, Chronicle, PASSDOWN 템플릿
tests/      검사기와 템플릿 검증 테스트
```

## 빠른 시작

```bash
bin/project-scaffold /path/to/project
cd /path/to/project
/path/to/tensei-slime/bin/master-map-check docs/MASTER-MAP.md
```

git hook을 쓰려면 `hooks/pre-push.sample`을 프로젝트의 hook 경로에 복사하고,
필요하면 `TENSEI_SLIME_HOME`에 Tensei Slime 경로를 지정합니다.

## 에이전트 사용 규칙

에이전트는 다음 순서로 작업합니다.

1. `docs/MASTER-MAP.md`를 먼저 읽습니다.
2. 작업이 들어갈 Work Tree 위치를 확인합니다.
3. 새 문서는 Four Drawers 중 하나로 분류합니다.
4. 중요한 결정은 `docs/CHRONICLE.md`에 남깁니다.
5. 작업 완료 전 Gatekeeper 검사를 실행합니다.
6. 결과를 다시 `MasterMap`에 반영합니다.

## 포함된 스킬

| 스킬 | 원래 역할 |
|---|---|
| `tensei-slime` | 전체 Tensei Slime 모델 진입점 |
| `hygiene` | 현재/과거/문서/런타임을 나눠 보는 프로젝트 정리 |
| `tidy` | 레포 밖 workspace root 청소와 분류 |
| `savepoint` | 결정 기록, handoff, 작업 종료 반영 |
| `wiw` | 대화 중 의도와 성공기준을 정본 기준으로 다시 비추는 거울 |

## 한 줄 요약

Tensei Slime은 AI 에이전트가 만든 작업물 더미를 먹고,
프로젝트를 하나의 계층 구조와 기억을 가진 레포로 다시 정렬합니다.

## License

MIT.
