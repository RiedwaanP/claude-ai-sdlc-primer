---
name: spec
description: Turn an idea into an EARS-based specification. Use when starting any new feature or project work ("/spec <idea>").
---

# /spec — Idea → Specification

1. Delegate to the **architect** agent (Opus). Scout may gather existing-code context first.
2. Create `specs/NNN-<slug>/spec.md` from `specs/TEMPLATE-spec.md`, where NNN is the next number.
3. Interview the user with AskUserQuestion-style clarifications for anything ambiguous: audience, scope boundaries, non-goals, constraints, data, edge cases. Never invent requirements.
4. Write requirements as EARS statements with IDs (`REQ-001`…). Every requirement must be testable in isolation.
5. Include: outcomes, scope + explicit non-goals, constraints, prior decisions (link ADRs), open questions, verification criteria.
6. End by presenting open questions and requesting human approval. Mark the spec header `status: draft` until the human sets `status: approved`.

Do not proceed to /plan until the spec is approved.
