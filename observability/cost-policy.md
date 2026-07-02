# Cost Policy — Model Routing & Budgets

The single source of truth for tiering. `CLAUDE.md` and agent definitions reference this file.

## Tiers

| Tier | Alias | Relative cost | Work |
|---|---|---|---|
| Plan | `opus` | ~15–25× Haiku | Specs, plans, ADRs, review gate, security audit, hard debugging (escalated) |
| Build | `sonnet` | ~3–5× Haiku | Implementation, tests, refactors, CI/CD, routine debugging |
| Scout | `haiku` | 1× | Search, file reads, summaries, docs, changelogs, simple lookups |

Aliases auto-track the newest model per tier — never pin model IDs in agent files without an ADR. Three-tier routing typically cuts cost 50–80% vs all-Opus; expect Sonnet to carry 60–70% of volume when routing is healthy.

## Routing rules

1. Default down: if unsure which tier, try the cheaper one first.
2. Reconnaissance is ALWAYS Scout-tier. Plan/Build agents delegate searching to scout.
3. Escalate on evidence, not vibes: 2 failed attempts → one tier up, logged in `tasks.md`.
4. Review gate is always Plan-tier — this is where quality debt is caught; don't economize here.
5. Long sessions: use compaction/`/clear` between features; stale context is a silent token tax.

## Budgets <!-- POPULATE -->

| Scope | Budget | Alert at | Hard action |
|---|---|---|---|
| Per feature (spec→merge) | $<X> | 70% | Pause + /cost-report + human go/no-go |
| Per session | $<X> | 70% | Same |
| Per month | $<X> | 80% | Freeze non-critical work |

## Telemetry

Enable via `observability/telemetry.env` (OTel: metrics, logs, traces → any OTLP backend: Grafana, SigNoz, Datadog, Langfuse, Honeycomb). Minimum dashboard: cost by model, tokens by agent, cost per feature (spec ID as attribute), escalation count.

No backend? `/cost` + the append-only `observability/cost-log.md` (written by /cost-report) is the fallback.

## Token-efficiency checklist (applies to all agents)

- Load files on demand; grep before read; read sections, not files.
- Subagents return conclusions, not transcripts.
- Keep CLAUDE.md + standards lean; deep detail in referenced files.
- Batch independent tool calls; avoid re-reading unchanged files.
- Cache-friendly prompts: stable system content first (Claude Code handles this; don't fight it).
