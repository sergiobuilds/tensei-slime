---
doc_kind: project-material
status: canonical
version: 2026-06-27_v1
canonical_path: self
---

# Hooks

> Sample hooks connect the Gatekeeper checks to normal repository actions.

## 1 Pre-Push

`hooks/pre-push.sample` checks Markdown documents before push:

- `doc-meta-check` validates canonical document metadata.
- `doc-registry-check` blocks unregistered material docs.
- `master-map-check` validates MasterMap location and structure.

Install it by copying the file into `.git/hooks/pre-push` or into a configured `core.hooksPath`.

Set `TENSEI_SLIME_HOME` if the hook cannot find the toolkit automatically.

## 2 Chronicle Prompt

`hooks/pre-commit-chronicle.sample` is intentionally non-blocking. It reminds the human or agent to record off-code decisions in `docs/CHRONICLE.md`.

## 3 Design Rule

Hooks should enforce deterministic structure, not subjective judgment. They can tell whether a file is registered. They cannot decide whether a document is strategically necessary. That judgment remains visible in the MasterMap.

## 4 Change History

- 2026-06-27 v1 - Initial hook documentation.
