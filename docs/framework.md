---
doc_kind: project-material
status: canonical
version: 2026-06-27_v1
canonical_path: self
---

# Tensei Slime Framework

> AI 에이전트가 장기적으로 관리하는 레포지토리를 위한 프로젝트 일관성 모델.

## 1 Core Idea

Tensei Slime은 agent-made chaos를 하나의 coherent project tree로 되돌립니다.

AI 에이전트는 유용한 작업물과 우발적 잡템을 동시에 만듭니다. 해결책은 파일 생성을 막는 것이 아닙니다. 모든 파일과 작업이 작은 수의 정본 구조로 돌아오게 만드는 것입니다.

## 2 Accounting Origin

Tensei Slime의 계층 모델은 회계의 `비목 / 세목 / 세세목` 사고에서 출발했습니다.

회계에서는 항목을 명확히 나눕니다. 서로 다른 성격의 비용을 섞지 않고, 같은 비용을 중복 인식하지 않고, 근거 없는 계정과목을 만들지 않습니다.

Tensei Slime은 이 원칙을 AI 프로젝트에 적용합니다.

| 회계적 원칙 | 프로젝트 원칙 |
|---|---|
| 비목과 세목을 구분한다 | 최상위 프로젝트와 하위 프로젝트를 구분한다 |
| 서로 섞이면 안 된다 | 문서는 한 Drawer에만 속한다 |
| 중복 인식하면 안 된다 | 같은 작업과 문서를 여러 정본으로 만들지 않는다 |
| 증빙을 남긴다 | 결정은 Chronicle에 남긴다 |
| 계정 체계를 임의로 늘리지 않는다 | Four Drawers 밖의 문서를 만들지 않는다 |

## 3 The Four Weapons

| Weapon | 답하는 질문 | 막는 실패 |
|---|---|---|
| MasterMap | 이 작업은 프로젝트 어디에 속하는가 | 떠도는 작업과 중복 지도 |
| Chronicle | 왜 이 변경이 생겼는가 | 사라지는 결정 이유 |
| Four Drawers | 이 문서는 어떤 성격인가 | 문서 난립 |
| Gatekeeper | 레포가 아직 계약을 지키는가 | 조용한 구조 드리프트 |

## 4 MasterMap

`MasterMap`은 프로젝트의 입구입니다. 진행 메모나 랜덤 README가 아니라 프로젝트 계층 구조를 소유하는 정본입니다.

```text
MasterMap
  1. 최상위 프로젝트      # 비목에 해당
    1.1 하위 프로젝트    # 세목에 해당
    1.2 하위 프로젝트
      1.2.1 작업 단위   # 세세목에 해당
      1.2.2 작업 단위
```

에이전트는 상위 계층을 한 번에 완료할 수 없을 때만 하위 작업을 만듭니다. 완료된 작업은 상태 갱신과 정본 포인터를 통해 다시 `MasterMap`으로 돌아옵니다.

## 5 Chronicle

`Chronicle`은 세션이 끝나면 사라질 결정, 발견, 수동 조치, 보류 사항을 기록합니다. append-only인 이유는 이 문서가 “그 시점에 프로젝트가 무엇을 믿었는가”를 증명하기 때문입니다.

## 6 Four Drawers

Tensei Slime은 문서 서랍을 네 개만 허용합니다.

| Drawer | Meaning | Default location |
|---|---|---|
| Map | Current project shape and status | `docs/MASTER-MAP.md` |
| Decision | Why something changed | `docs/CHRONICLE.md` |
| Material | Source material, specs, analysis | `docs/` |
| Work | Temporary execution artifacts | workflow-owned folders |

Machine-readable `doc_kind` values are limited to `project-map`, `project-decision`, `project-material`, and `project-work`.
문서가 하나의 Drawer에 들어가지 않으면 쪼개거나 만들지 않습니다. 회계에서 계정과목을 임의로 늘리지 않는 것과 같은 원칙입니다.

## 7 Gatekeeper

`Gatekeeper`는 결정론 검사 계층입니다. 자연어 지시만으로 안정적으로 강제하기 어려운 것을 검사합니다.

- `MasterMap`은 `docs/MASTER-MAP.md`에 있어야 합니다.
- 중첩 `MasterMap`은 차단됩니다.
- Material 문서는 `MasterMap`에 등록되어야 합니다.
- 정본 문서는 Four Drawers 중 하나의 metadata를 선언해야 합니다.
- project scaffold는 항상 같은 최소 구조를 만들어야 합니다.

## 8 Workspace Root

레포지토리 내부만 정리해서는 부족합니다. AI 에이전트는 다운로드, scratch file, 임시 폴더, 로컬 workspace도 만듭니다. Tensei Slime은 workspace root를 별도 계층으로 다룹니다.

| Root area | Purpose |
|---|---|
| `projects/` | Canonical repositories and products |
| `workspace/` | Active workspaces and agent runtime work |
| `staging/` | Temporary intake and loose files |
| `storage/` | Archives and backups |

공개 사용자는 이름을 바꿔도 됩니다. 다만 projects, workspace, staging, storage의 분리는 유지해야 합니다.

## 9 Change History

- 2026-06-27 v1 - Initial public framework document.
- 2026-06-27 v2 - Added accounting-origin explanation and Korean technical framing.
- 2026-06-27 v3 - Documented the Four Drawers machine-readable doc_kind contract.
