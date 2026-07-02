# AI Architecture Primer — Reusable AI-Driven SDLC Template

A clone-and-populate foundation for running a full SDLC (spec → plan → tasks → implement → review → deploy) with Claude Code agents, cost-optimized model routing, and hard guardrails for maintainable output.

## What's in the box

| Path | Purpose |
|---|---|
| `CLAUDE.md` | Root operating manual every agent loads. Routing, workflow, guardrail pointers. |
| `constitution.md` | Non-negotiable project rules (EARS-style). The reviewer gate enforces these. |
| `dot-claude/agents/` | 8 role agents with model tiers (Opus plans/reviews, Sonnet builds, Haiku scouts). |
| `dot-claude/skills/` | Lifecycle slash-skills: `/spec`, `/plan`, `/tasks`, `/implement`, `/cost-report`. |
| `dot-claude/hooks/` + `dot-claude/settings.json` | Enforcement: file protection, secret blocking, auto format/lint. |
| `specs/` | Spec, plan, task, and ADR templates. Specs are the source of truth. |
| `standards/` | Engineering, testing, security, and design standards agents must follow. |
| `observability/` | OTel telemetry config + cost policy (budgets, routing tiers, escalation). |
| `stacks/` | Stack packs: web-app, api-service, mobile-app. Pick one, fill the blanks. |
|  `pipeline/` | SDLC playbook (phase gates), source-control & deploy-from-GitHub strategy, CI example. |

## Quick start (new project)

1. Copy this folder as your new repo root.
2. **Rename `dot-claude/` → `.claude/`** (shipped un-dotted so the template itself stays editable): `mv dot-claude .claude && chmod +x .claude/hooks/*.sh`
3. Fill the `<PLACEHOLDERS>` in `CLAUDE.md`, `constitution.md`, and one file from `stacks/`.
4. Set budgets in `observability/cost-policy.md`; source `observability/telemetry.env` if you want cost dashboards.
5. Run `claude` and use `/spec <your idea>` — the lifecycle takes it from there.

## The lifecycle

```
idea ──/spec──► specs/NNN-name/spec.md      (architect · Opus)
      ──/plan──► specs/NNN-name/plan.md     (architect · Opus)
      ──/tasks──► specs/NNN-name/tasks.md   (architect · Opus)
      ──/implement──► code + tests          (implementer/test-engineer · Sonnet, scout · Haiku)
      ──review gate──► approved diff        (reviewer · Opus, security-auditor)
      ──pipeline──► deploy                  (devops · Sonnet)
```

Every phase has an exit gate defined in `pipeline/sdlc-playbook.md`. No code is written before an approved spec; no merge before review + constitution check.

## Cost model (why routing matters)

Haiku is ~15× cheaper per token than Opus; three-tier routing typically cuts session cost 50–80% with no quality loss on tier-appropriate tasks. Tiers are defined once in `observability/cost-policy.md` and referenced by every agent definition.

## Notes

- Hooks are bash scripts; on Windows run Claude Code under Git Bash or WSL, or port scripts to `.cmd`/Node.
- Design-to-code integration (Figma/Penpot MCP) is covered in `standards/design-primer.md`.
- Model aliases (`opus`, `sonnet`, `haiku`) auto-track the latest model in each tier — the template never hardcodes model IDs.
