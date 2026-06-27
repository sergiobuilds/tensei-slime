---
name: slime-root
description: Use when checking or cleaning workspace root clutter, loose files, temporary folders, archive placement, duplicate root names, or agent-created files outside a repository.
---

# Slime Root

## Overview

Repository hygiene is not enough. Agents also create scratch folders, downloads, and temporary files outside the repo. Keep the workspace root separated into stable areas.

## Root Drawers

| Area | Purpose |
|---|---|
| `projects/` | Canonical repositories and products |
| `workspace/` | Active workspaces and agent runtime work |
| `staging/` | Temporary intake and loose files |
| `storage/` | Archives and backups |

## Procedure

1. Observe first. List unexpected root files and folders.
2. Classify each entry as active, move candidate, duplicate meaning, or root clutter.
3. Propose a dry-run plan.
4. Move, rename, or delete only after explicit approval.
5. Preserve compatibility with symlinks only when users still depend on old paths.

## Do Not Touch

- Tool-owned dot directories such as `.git`, `.config`, `.cache`, or agent runtime state.
- Secrets, credentials, auth stores, or production service folders.
- Anything destructive without explicit approval.
