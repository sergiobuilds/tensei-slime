# Tensei Slime - MasterMap

> The canonical project map for Tensei Slime.

## 1 Project Seed

- Goal: publish a public-safe project coherence toolkit for AI coding agents.
- Scope: MasterMap hierarchy, Chronicle decisions, Four Drawers document model, Gatekeeper checks, skills, templates, and hooks.
- Guardrails: no personal paths, no private infrastructure, no company-specific policy, no hidden auth assumptions.
- Non-goals: LLM runtime wrapper, task runner, model router, project management SaaS.

## 2 Current Map

| Area | Current state | Canonical pointer |
|---|---|---|
| Framework | draft | `docs/framework.md` |
| Hooks | draft | `docs/hooks.md` |
| Skills | draft | `docs/skill-adapters.md` |
| Checks | implemented | `bin/` |
| Templates | implemented | `templates/` |

## 3 Confirmed Scope

- Tensei Slime is a coherence layer for AI-maintained repositories.
- The public concept uses four weapons: MasterMap, Chronicle, Four Drawers, Gatekeeper.
- The MasterMap is the entry point and hierarchy owner.

## 4 Work Tree

| Number | Status | Item | Link |
|---|---|---|---|
| 1 | done | Gatekeeper shell checks | `bin/` |
| 2 | done | Public templates | `templates/` |
| 3 | done | Public skill adapters | `skills/` |
| 4 | done | Hook samples | `hooks/` |
| 5 | done | Framework docs | `docs/framework.md` |
| 6 | done | Test suite | `tests/` |

## 5 Open / Unconfirmed

- Package manager distribution format is not chosen.
- Logo and visual identity are not chosen.
- Final upstream contribution target is not chosen.

## 6 Canonical Documents

| Document | Drawer | Purpose |
|---|---|---|
| `docs/MASTER-MAP.md` | Map | This repo's canonical project map |
| `docs/CHRONICLE.md` | Decision | Append-only decision record |
| `docs/framework.md` | Material | Public concept and hierarchy |
| `docs/hooks.md` | Material | Hook installation and behavior |
| `docs/skill-adapters.md` | Material | Skill usage and adapter map |

## 7 Status

- Last verified signal: `./tests/run.sh` passed.
- Progress: public package draft assembled and self-checked.
- Next return point: upstream packaging and release decision.

## 8 Change History

- 2026-06-27 v1 - Initial public Tensei Slime MasterMap.
- 2026-06-27 v2 - Updated status after Gatekeeper tests and public safety scan passed.
