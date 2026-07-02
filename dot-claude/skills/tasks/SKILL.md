---
name: tasks
description: Break an approved plan into atomic, ordered, testable tasks ("/tasks NNN").
---

# /tasks — Plan → Task List

1. Verify `plan.md` is approved; refuse otherwise.
2. Delegate to the **architect** agent (Opus).
3. Create `tasks.md` from `specs/TEMPLATE-tasks.md`. Each task must be:
   - **Atomic**: completable in one focused session (~1–2 files touched); split anything larger.
   - **Ordered**: dependencies explicit; independent tasks marked `[P]` for parallel execution.
   - **Traceable**: lists the requirement IDs it satisfies.
   - **Verifiable**: names its acceptance test and the command that proves it done.
   - **Tiered**: tagged with the routing tier (`build` default; `scout` for doc/lookup tasks; `plan` only with justification).
4. First tasks are always test-scaffolding/setup; last tasks are docs (doc-writer) and review-gate prep.
5. Sanity-check total scope against the cost budget in `observability/cost-policy.md`; flag if the estimate exceeds the feature budget.
