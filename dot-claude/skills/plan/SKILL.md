---
name: plan
description: Turn an approved spec into an implementation plan with architecture decisions ("/plan NNN").
---

# /plan — Spec → Implementation Plan

1. Verify `specs/NNN-*/spec.md` has `status: approved`; refuse otherwise.
2. Delegate to the **architect** agent (Opus); use scout for all codebase reconnaissance.
3. Create `plan.md` from `specs/TEMPLATE-plan.md` covering: component breakdown, interfaces/contracts (exact signatures), data model changes, error handling strategy, test strategy, and rollout/migration approach.
4. Any significant decision (new dependency, pattern deviation, infra change) gets an ADR in `specs/adr/` and is referenced from the plan.
5. Check the plan against `constitution.md` and the active stack pack; state compliance explicitly.
6. Every plan element must trace to requirement IDs. Anything untraceable is scope creep — remove it or amend the spec.
7. Request human approval (`status: approved`) before /tasks.
