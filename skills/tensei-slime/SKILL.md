---
name: tensei-slime
description: Use when a repository needs AI-agent project coherence, MasterMap hierarchy, Chronicle decisions, Four Drawers document control, Gatekeeper checks, public-safe skill packaging, or cleanup of agent-made project clutter.
---

# Tensei Slime

## Overview

Tensei Slime turns agent-made chaos into a coherent project tree.

Use four weapons:

| Weapon | Job |
|---|---|
| MasterMap | Put every substantial task into one project tree. |
| Chronicle | Record decisions, findings, manual operations, and deferrals. |
| Four Drawers | Create only Map, Decision, Material, or Work documents. |
| Gatekeeper | Run deterministic checks before claiming coherence. |

## Workflow

1. Read `docs/MASTER-MAP.md`.
2. Identify the relevant Work Tree item or add an Open / Unconfirmed question.
3. Read `docs/CHRONICLE.md` when decision history matters.
4. Classify new docs into the Four Drawers before creating them.
5. Run the relevant Gatekeeper checks from `bin/`.
6. Update the MasterMap and Chronicle before handoff or completion.

## References

- Read `docs/framework.md` for the full model.
- Read `docs/hooks.md` when installing checks.
- Read `docs/skill-adapters.md` when adapting this to another agent.

## Common Mistakes

| Mistake | Fix |
|---|---|
| Creating a nested `MASTER-MAP.md` for a leaf task | Record the leaf in the parent MasterMap Work Tree. |
| Writing a new doc because it feels useful | Put it in a Drawer first, or fold it into an existing canonical doc. |
| Treating archive material as current truth | Use it as evidence only, then classify current status. |
| Ending a session with only chat context | Write or update `PASSDOWN.md`, MasterMap, or Chronicle as appropriate. |
