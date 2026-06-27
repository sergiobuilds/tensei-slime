---
name: slime-project
description: Use when answering whether something exists, deciding current versus legacy project state, cleaning project docs/routes/assets, placing work in a MasterMap tree, or preventing duplicate maps and document sprawl.
---

# Slime Project

## Overview

Use this skill inside a repository. The goal is to keep current source, runtime evidence, docs, and history from collapsing into one vague answer.

## Four-Source Check

Before saying something is missing, current, deprecated, or complete, check:

| Source | What to inspect |
|---|---|
| Current source | routes, APIs, data models, scripts, package state |
| Runtime | local smoke checks, deployed pages, CLI output, service status |
| Current docs | `docs/MASTER-MAP.md`, `docs/CHRONICLE.md`, registered material docs |
| History | git log, archive, old handoff only when the user asks about prior work or mismatch |

## Lifecycle Labels

Classify artifacts before deleting or rewriting them:

`active`, `alias`, `legacy`, `planned`, `deprecated`, `removed`, `discarded`.

## Answer Shape

Use this compact shape for existence questions:

```text
Current source:
- ...

Runtime:
- ...

Docs and history:
- ...

Status:
- active / alias / legacy / planned / deprecated / removed / discarded
```

## MasterMap Rule

Subprojects and leaf work do not get their own MasterMap. Add them to the top-level MasterMap Work Tree and Status sections.
