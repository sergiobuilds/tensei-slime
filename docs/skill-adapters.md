---
doc_kind: project-material
status: canonical
version: 2026-06-27_v1
canonical_path: self
---

# Skill Adapters

> Tensei Slime ships small skills that route agents into the same project coherence model.

## 1 Skills

| Skill | Use it when |
|---|---|
| `tensei-slime` | The user asks for project coherence, hierarchy, cleanup, public-safe packaging, or Tensei Slime itself |
| `hygiene` | The user asks whether something exists, which docs are current, or where work fits in the MasterMap tree |
| `tidy` | The user asks about workspace root clutter, temporary folders, archives, or root layout |
| `savepoint` | The user ends a session, asks for handoff, or needs decisions recorded |
| `wiw` | The conversation is drifting and the agent needs to restate intent against the MasterMap and Chronicle |

## 2 Adapter Pattern

Agents that support skills can install the folders under `skills/`.

Agents that only support instruction files can copy this instruction into their project entrypoint:

```text
Before changing project structure or docs, read docs/MASTER-MAP.md. Put work into the Work Tree, record decisions in docs/CHRONICLE.md, create documents only inside the Four Drawers, and run the Gatekeeper checks before claiming the project is coherent.
```

## 3 Mapping From Earlier Skill Names

| Earlier/internal name | Public Tensei Slime skill |
|---|---|
| `project-hygiene` | `hygiene` |
| `home-tidy` | `tidy` |
| `save` | `savepoint` |
| `wiw` | `wiw` |

## 4 Change History

- 2026-06-27 v1 - Initial skill adapter documentation.
- 2026-06-27 v2 - Added Slime WIW and mapping from earlier/internal skill names.
- 2026-06-27 v3 - Shortened public skill names to hygiene, tidy, savepoint, and wiw.
