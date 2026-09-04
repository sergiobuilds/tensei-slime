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
| Framework | updated | `docs/framework.md` |
| Hooks | draft | `docs/hooks.md` |
| Skills | draft | `docs/skill-adapters.md` |
| Checks | implemented | `bin/` |
| Templates | implemented | `templates/` |

## 3 Confirmed Scope

- Tensei Slime is a coherence layer for AI-maintained repositories.
- The public concept uses four weapons: MasterMap, Chronicle, Four Drawers, Gatekeeper.
- The MasterMap is the entry point and hierarchy owner.

## 4 Work Tree

| 번호 | leaf ID | 상태 | 항목 | 완료 증거 · 전이 조건 |
|---|---|---|---|---|
| 1 | L1 | completed | Gatekeeper shell checks | `bin/` |
| 2 | L2 | completed | Public templates | `templates/` |
| 3 | L3 | completed | Public skill adapters | `skills/` |
| 4 | L4 | completed | Hook samples | `hooks/` |
| 5 | L5 | completed | Framework docs | `docs/framework.md` |
| 6 | L6 | completed | Test suite | `tests/` |
| 7 | L7 | completed | Intent mirror skill | `skills/wiw/SKILL.md` |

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
| `skills/wiw/SKILL.md` | Work | Intent mirror skill adapter |

## 7 Status

- Last verified signal: `./tests/run.sh` passed.
- Progress: public package draft assembled, self-checked, accounting-origin framing added, and WIW adapter added.
- Next return point: upstream packaging and release decision.

## 8 Change History

- 2026-06-27 v1 - Initial public Tensei Slime MasterMap.
- 2026-06-27 v2 - Updated status after Gatekeeper tests and public safety scan passed.
- 2026-06-27 v3 - Added accounting-origin framing to public narrative.
- 2026-06-27 v4 - Added Slime WIW adapter to keep live intent aligned with MasterMap and Chronicle.
- 2026-06-27 v5 - Shortened public skill names to hygiene, tidy, savepoint, and wiw.
- 2026-06-27 v6 - Tightened Gatekeeper metadata checks to enforce only the Four Drawers doc_kind values.
- 2026-06-27 v7 - Flattened README after the first three hook sentences into a numbered technical document structure.
- 2026-06-27 v8 - Strengthened the README opening three sentences while preserving the technical document structure.
- 2026-09-04 — Work Tree 5열 표준화
