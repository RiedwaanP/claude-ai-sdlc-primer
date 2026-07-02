---
name: implement
description: Execute an approved task list with tiered agent delegation through to the review gate ("/implement NNN").
---

# /implement — Tasks → Reviewed Code

Orchestration loop (you are the orchestrator; stay lean, delegate everything):

1. Verify `tasks.md` is approved. Load only the next incomplete task, not the whole history.
2. Route by task tier: `build` → **implementer**, tests → **test-engineer**, `scout` → **scout**/**doc-writer**. Run `[P]`-marked tasks as parallel subagents.
3. After each task: acceptance test passes, lint/typecheck clean, checkbox ticked in `tasks.md`. A failing task never gets marked done.
4. Escalation: two failed attempts → escalate the task one tier and log `escalated: <reason>` in tasks.md. Three failures at Plan tier → stop and ask the human.
5. When all tasks are done, run the review gate: **reviewer** and **security-auditor** on the full diff. BLOCK findings become new tasks; loop until both APPROVE.
6. Finish with a completion report: requirements satisfied, tests added, escalations, and session cost (run /cost-report).

Guardrails: never edit protected paths; never skip the review gate; never batch multiple tasks into one giant diff.
