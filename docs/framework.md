---
doc_kind: project-material
status: canonical
version: 2026-06-27_v1
canonical_path: self
---

# Tensei Slime Framework

> A simple but strict coherence model for AI-maintained repositories.

## 1 Core Idea

Tensei Slime turns agent-made chaos into a coherent project tree.

The toolkit assumes AI agents will create useful work and accidental clutter at the same time. The answer is not to ban agents from creating files. The answer is to make every file return to a small set of canonical structures.

## 2 The Four Weapons

| Weapon | Question it answers | Failure it prevents |
|---|---|---|
| MasterMap | What is the project and where does this work fit? | Floating tasks and duplicate maps |
| Chronicle | Why did this change happen? | Forgotten decisions |
| Four Drawers | What kind of document is this? | Document sprawl |
| Gatekeeper | Does the repo still obey the contract? | Silent drift |

## 3 MasterMap

The MasterMap is the project entrance. It is not a progress note and not a random README. It owns the project tree.

```text
MasterMap
  1. Major work item
    1.1 Sub-item
    1.2 Sub-item
      1.2.1 Leaf task
      1.2.2 Leaf task
```

Agents should create leaf work only when the parent tree cannot be completed as one unit. Finished leaf work returns to the MasterMap through status updates and canonical pointers.

## 4 Chronicle

The Chronicle records decisions, findings, manual operations, and deferrals that would otherwise disappear after a session. It is append-only because the question is historical: what did the project believe at the time?

## 5 Four Drawers

Tensei Slime allows only four document drawers.

| Drawer | Meaning | Default location |
|---|---|---|
| Map | Current project shape and status | `docs/MASTER-MAP.md` |
| Decision | Why something changed | `docs/CHRONICLE.md` |
| Material | Source material, specs, analysis | `docs/` |
| Work | Temporary execution artifacts | workflow-owned folders |

If a document cannot fit one drawer, split it or do not create it.

## 6 Gatekeeper

The Gatekeeper is the deterministic layer. It checks what language instructions cannot reliably enforce:

- A MasterMap must live at `docs/MASTER-MAP.md`.
- Nested MasterMaps are blocked.
- Material docs must be registered in the MasterMap.
- Canonical docs must declare metadata.
- Project scaffold must create the same minimal base every time.

## 7 Workspace Root

Repository hygiene is not enough. AI agents also create downloads, scratch files, temporary folders, and local workspaces. Tensei Slime treats the workspace root as a separate layer:

| Root area | Purpose |
|---|---|
| `projects/` | Canonical repositories and products |
| `workspace/` | Active workspaces and agent runtime work |
| `staging/` | Temporary intake and loose files |
| `storage/` | Archives and backups |

Public adopters may rename these areas, but they should keep the separation.

## 8 Change History

- 2026-06-27 v1 - Initial public framework document.
