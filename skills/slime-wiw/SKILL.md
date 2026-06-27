---
name: slime-wiw
description: Use when a conversation is drifting, the user's intent has changed through corrections, the agent needs to restate what the user really wants, or work should return to the MasterMap/Chronicle before continuing.
---

# Slime WIW

## Overview

`WIW` means What I Want. Use it as an intent mirror during a live conversation.

The goal is not to add more process. The goal is to keep the agent's current work aligned with the user's latest intent and with the project's canonical truth.

## Procedure

1. Scan the conversation for the original request, corrections, scope changes, constraints, and explicit preferences.
2. Compress the current intent into four lines:
   - Purpose: why this matters.
   - Means: what approach the user now wants.
   - Success criteria: what counts as done.
   - Constraints: what not to do.
3. Compare that intent with `docs/MASTER-MAP.md`.
4. If decisions changed, propose a `Chronicle` entry.
5. Ask for correction if any part is inferred rather than stated.

## Output Shape

```text
Current intent:
- Purpose:
- Means:
- Success criteria:
- Constraints:

Canonical return:
- MasterMap:
- Chronicle:
```

## Rules

- Do not silently rewrite the user's goal.
- Do not lock guesses into the MasterMap or Chronicle.
- Do not create a new document just to capture intent.
- If the user approves, fold the refined intent into the existing MasterMap or Chronicle.

## Common Use

Use this when the user says things like:

- "What do I actually want here?"
- "Let's clarify the intent."
- "We're drifting."
- "Bring this back to the source of truth."
- "Before continuing, restate the goal."
