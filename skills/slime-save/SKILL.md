---
name: slime-save
description: Use when ending a session, handing off to another agent, recording decisions, closing work back into the MasterMap, or preventing completed work from staying only in chat history.
---

# Slime Save

## Overview

Close the loop. Work is not coherent until the MasterMap, Chronicle, and handoff state reflect what changed.

## Modes

| Situation | Mode |
|---|---|
| A decision was made | Chronicle |
| A task is complete | MasterMap update |
| The session is ending | PASSDOWN |
| Docs or work artifacts were created | Drawer cleanup |

## Chronicle

Append one line to `docs/CHRONICLE.md`:

```text
YYYY-MM-DD HH:MM | decision|ops|finding|defer | summary
```

## PASSDOWN

Keep one active `PASSDOWN.md` at the project root. It should say:

- where work stopped,
- what to do next,
- what not to touch,
- where the canonical pointers are.

Archive or remove stale passdowns only when the project policy says to do so.

## Completion Check

Before claiming completion:

1. Update the MasterMap Work Tree and Status.
2. Record material decisions in the Chronicle.
3. Register material docs in the MasterMap.
4. Run Gatekeeper checks.
