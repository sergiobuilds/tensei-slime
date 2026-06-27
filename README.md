# Tensei Slime

> Tensei Slime turns agent-made chaos into a coherent project tree.

AI coding agents are good at changing files. They are less reliable at preserving the shape of a long-running project. After enough prompts, a repository starts to collect loose docs, stale plans, duplicate maps, forgotten decisions, half-finished handoffs, and unclear work boundaries.

Tensei Slime is a lightweight project coherence system for AI-maintained repositories. It gives agents four weapons:

| Weapon | Purpose |
|---|---|
| `MasterMap` | The project entry point. Every major work item lives in one numbered tree. |
| `Chronicle` | The append-only decision record. It explains why the project changed. |
| `Four Drawers` | The only document drawers: Map, Decision, Material, Work. |
| `Gatekeeper` | Deterministic checks that block unregistered docs, malformed maps, and misplaced project structure. |

## Why It Exists

`AGENTS.md` tells an agent how to work. Tensei Slime tells it what is true.

The core idea is simple:

- Start from the `MasterMap`.
- Put every task into the project tree.
- Record material decisions in the `Chronicle`.
- Create documents only inside the Four Drawers.
- Let the Gatekeeper catch drift.

The split is roughly 40 percent canon and 60 percent hierarchy. Canon prevents stale or conflicting truth. Hierarchy prevents work from floating outside the project shape.

## Project Tree

```text
MasterMap
  1. Major work item
    1.1 Sub-item
    1.2 Sub-item
      1.2.1 Leaf task
      1.2.2 Leaf task
  2. Major work item
```

Agents should not create their own separate map for each leaf. They should update the top-level `MasterMap` and link leaf work from there.

## Repository Layout

```text
bin/        deterministic Gatekeeper checks
docs/       framework docs and this repo's own MasterMap
hooks/      sample git hooks
skills/     agent skills for Tensei Slime workflows
templates/  MasterMap, Chronicle, and PASSDOWN templates
tests/      shell smoke tests for checks and templates
```

## Quick Start

```bash
bin/project-scaffold /path/to/project
cd /path/to/project
/path/to/tensei-slime/bin/master-map-check docs/MASTER-MAP.md
```

To use the git hook sample, copy `hooks/pre-push.sample` into a repository hook path and set `TENSEI_SLIME_HOME` to this toolkit directory.

## The Four Drawers

| Drawer | File or area | Rule |
|---|---|---|
| Map | `docs/MASTER-MAP.md` | One top-level project map. |
| Decision | `docs/CHRONICLE.md` | One append-only decision log. |
| Material | `docs/` | Source material, specs, analysis. Must be registered in the MasterMap. |
| Work | workflow-owned folders | Temporary plans, seeds, task docs. Fold results back into Map and Chronicle. |

## License

MIT.
