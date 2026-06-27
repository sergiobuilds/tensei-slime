# Tensei Slime

전생한 레포도 기억을 잃으면 그냥 폐허입니다.
Tensei Slime은 임시 문서, 중복 지도, 낡은 handoff 같은 잡템을 보이는 대로 삼킵니다.
먹고 남기는 것은 하나의 `MasterMap`, 다시 이어받을 수 있는 프로젝트 기억입니다.

AI 에이전트가 장기간 다루는 레포지토리에 계층 구조, 결정 이력, 문서 분류, 검증 절차를 부여하는 프로젝트 일관성 레이어입니다.

**목차**: 1 개요 · 2 문제 · 3 회계 모델 · 4 핵심 계약 · 5 작동 방식 · 6 구성 파일 · 7 빠른 시작 · 8 에이전트 사용 규칙 · 9 포함된 스킬 · 10 한 줄 요약 · 11 License · 12 변경 이력

## 1 개요

Tensei Slime은 AI 에이전트가 만든 작업물을 하나의 운영 계약 안에서 관리합니다.

| 계약 | 역할 |
|---|---|
| `MasterMap` | 프로젝트의 단일 진입점과 계층 구조를 관리합니다. |
| `Chronicle` | 결정, 발견, 수동 조치, 보류 사항을 append-only로 기록합니다. |
| `Four Drawers` | 문서를 네 종류로 제한합니다. |
| `Gatekeeper` | 구조 규칙을 검사기와 훅으로 검증합니다. |

이 레이어의 목적은 다음 세션의 에이전트가 프로젝트를 다시 추측하지 않게 하는 것입니다.

## 2 문제

AI 코딩 에이전트는 파일을 빠르게 만듭니다.

세션이 바뀌고 작업이 누적되면 다음 문제가 생깁니다.

| 문제 | 결과 |
|---|---|
| 정본 문서가 여러 개 생깁니다. | 현재 기준을 찾기 어렵습니다. |
| 하위 프로젝트마다 별도 지도가 생깁니다. | 프로젝트 구조가 중복됩니다. |
| handoff와 archive가 섞입니다. | 과거 상태가 현재 상태처럼 읽힙니다. |
| 결정 이유가 채팅에만 남습니다. | 다음 에이전트가 맥락을 복원하지 못합니다. |
| 임시 산출물이 정리되지 않습니다. | 레포지토리의 작업 경계가 흐려집니다. |

Tensei Slime은 이 문제를 프롬프트 규칙만으로 해결하지 않습니다.
레포지토리 안에 반복 가능한 구조와 검증 절차를 둡니다.

## 3 회계 모델

Tensei Slime의 계층 모델은 회계의 `비목 / 세목 / 세세목` 사고에서 출발합니다.

회계에서는 항목을 명확히 나눕니다.
서로 다른 성격의 비용을 섞지 않습니다.
같은 비용을 중복 인식하지 않습니다.
근거 없는 계정과목을 만들지 않습니다.

Tensei Slime은 이 원칙을 AI 프로젝트 관리에 적용합니다.

| 회계적 사고 | 프로젝트 표현 |
|---|---|
| 비목 | 최상위 프로젝트 |
| 세목 | 하위 프로젝트 |
| 세세목 | 작업 단위 |
| 전표와 증빙 | `Chronicle`과 자료 문서 |
| 계정과목 통제 | `Four Drawers`와 `Gatekeeper` |

이 모델의 기준은 분리, 중복 방지, 증빙, 임의 분류 금지입니다.

## 4 핵심 계약

### 4.1 MasterMap

`MasterMap`은 프로젝트의 현재 상태를 보는 단일 진입점입니다.

모든 작업은 이 계층 안에서 관리됩니다.

```text
MasterMap
  1. 최상위 프로젝트
    1.1 하위 프로젝트
    1.2 하위 프로젝트
      1.2.1 작업 단위
      1.2.2 작업 단위
  2. 최상위 프로젝트
```

에이전트는 작업을 시작하기 전에 [docs/MASTER-MAP.md](docs/MASTER-MAP.md)를 읽습니다.
에이전트는 작업이 끝나면 `MasterMap`에 상태를 반영합니다.

### 4.2 Chronicle

`Chronicle`은 코드 diff에 남지 않는 프로젝트 맥락을 기록합니다.

| 기록 대상 | 예시 |
|---|---|
| decision | 방향 선택, 범위 변경 |
| finding | 확인된 사실, 구조 드리프트 |
| ops | 수동 조치, 운영 처리 |
| defer | 보류한 작업, 후속 확인 |

기록은 [docs/CHRONICLE.md](docs/CHRONICLE.md)에 append-only로 남깁니다.

### 4.3 Four Drawers

`Four Drawers`는 문서 생성을 네 종류로 제한합니다.

| Drawer | 의미 | 기본 위치 | `doc_kind` |
|---|---|---|---|
| Map | 현재 프로젝트 구조와 상태 | [docs/MASTER-MAP.md](docs/MASTER-MAP.md) | `project-map` |
| Decision | 결정과 이유 | [docs/CHRONICLE.md](docs/CHRONICLE.md) | `project-decision` |
| Material | 원자료, 명세, 분석 | [docs/](docs/) | `project-material` |
| Work | 진행 중인 작업 산출물 | 워크플로우별 작업 폴더 | `project-work` |

새 문서는 Four Drawers 중 하나에 들어가야 합니다.
들어갈 Drawer가 없으면 새 문서를 만들지 않고 기존 정본에 흡수합니다.

### 4.4 Gatekeeper

`Gatekeeper`는 자연어 규칙을 검사 가능한 계약으로 바꿉니다.

| 검사 | 내용 |
|---|---|
| `master-map-check` | [docs/MASTER-MAP.md](docs/MASTER-MAP.md) 위치, 중첩 지도, 필수 섹션을 검사합니다. |
| `doc-meta-check` | 정본 문서의 metadata와 Four Drawers `doc_kind`를 검사합니다. |
| `doc-registry-check` | [docs/](docs/) 문서가 `MasterMap`에 등록되어 있는지 검사합니다. |
| `project-scaffold` | 새 프로젝트의 최소 구조를 생성합니다. |

## 5 작동 방식

### 5.1 기본 흐름

에이전트는 다음 순서로 작업합니다.

1. [docs/MASTER-MAP.md](docs/MASTER-MAP.md)를 읽습니다.
2. 작업이 들어갈 Work Tree 위치를 확인합니다.
3. 새 문서를 Four Drawers 중 하나로 분류합니다.
4. 중요한 결정은 [docs/CHRONICLE.md](docs/CHRONICLE.md)에 기록합니다.
5. 작업 완료 전 Gatekeeper 검사를 실행합니다.
6. 결과를 다시 `MasterMap`에 반영합니다.

### 5.2 구조 규칙

| 규칙 | 설명 |
|---|---|
| 지도는 하나입니다. | 최상위 프로젝트의 [docs/MASTER-MAP.md](docs/MASTER-MAP.md)만 current map입니다. |
| 하위 프로젝트는 새 지도를 만들지 않습니다. | 상위 `MasterMap`의 Work Tree에 기록합니다. |
| 문서는 네 Drawer 중 하나입니다. | 임의의 문서 종류를 추가하지 않습니다. |
| 결정은 기록합니다. | 코드에 남지 않는 결정은 `Chronicle`에 남깁니다. |
| 검증 후 완료합니다. | Gatekeeper 통과 전에는 구조가 안정적이라고 말하지 않습니다. |

## 6 구성 파일

| 경로 | 역할 |
|---|---|
| [bin/](bin/) | Gatekeeper 검사기 |
| [docs/](docs/) | Tensei Slime 자체의 MasterMap과 설명 문서 |
| [hooks/](hooks/) | git hook 샘플 |
| [skills/](skills/) | 에이전트용 skill adapter |
| [templates/](templates/) | MasterMap, Chronicle, PASSDOWN 템플릿 |
| [tests/](tests/) | 검사기와 템플릿 검증 테스트 |

## 7 빠른 시작

```bash
bin/project-scaffold /path/to/project
cd /path/to/project
/path/to/tensei-slime/bin/master-map-check docs/MASTER-MAP.md
```

git hook을 쓰려면 [hooks/pre-push.sample](hooks/pre-push.sample)을 프로젝트의 hook 경로에 복사합니다.
필요하면 `TENSEI_SLIME_HOME`에 Tensei Slime 경로를 지정합니다.

## 8 에이전트 사용 규칙

| 상황 | 사용할 계약 |
|---|---|
| 프로젝트 구조를 확인합니다. | `MasterMap` |
| 결정 이유를 남깁니다. | `Chronicle` |
| 새 문서를 만듭니다. | `Four Drawers` |
| 구조 안정성을 확인합니다. | `Gatekeeper` |

## 9 포함된 스킬

| 스킬 | 역할 |
|---|---|
| `tensei-slime` | 전체 Tensei Slime 모델 진입점 |
| `hygiene` | 현재/과거/문서/런타임을 나눠 보는 프로젝트 정리 |
| `tidy` | 레포 밖 workspace root 청소와 분류 |
| `savepoint` | 결정 기록, handoff, 작업 종료 반영 |
| `wiw` | 대화 중 의도와 성공 기준을 정본 기준으로 재확인 |

## 10 한 줄 요약

Tensei Slime은 AI 에이전트가 만든 작업물 더미를 하나의 계층 구조, 결정 기록, 문서 규칙, 검증 절차로 정렬합니다.

## 11 License

MIT.

## 12 변경 이력

- 2026-06-27 v1 - README 문체를 첫 3문장 후킹과 기술 문서 구조로 평탄화했습니다.
