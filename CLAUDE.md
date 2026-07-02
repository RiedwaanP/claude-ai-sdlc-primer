# <PROJECT_NAME> — Agent Operating Manual

<!-- POPULATE: replace all <PLACEHOLDERS>. Delete comments when done. -->

**Project:** <PROJECT_NAME> — <ONE_LINE_DESCRIPTION>
**Stack pack:** `stacks/<web-app|api-service|mobile-app>.md`
**Constitution:** `constitution.md` (non-negotiable — read before any work)

## Prime directives

1. **Spec first.** No implementation without an approved spec in `specs/`. If asked to build without one, run `/spec` first.
2. **Cheapest capable model.** Delegate per the routing table below. Never use Opus for work Haiku can do.
3. **Maintainability over cleverness.** Code must be extensible by any agent or human. Follow `standards/engineering-standards.md` exactly.
4. **Small, verifiable steps.** One task from `tasks.md` at a time; tests must pass before the next.
5. **Never touch protected paths** (enforced by hooks): `.env*`, `secrets/`, `specs/**/spec.md` (approved specs), lockfiles, `constitution.md`.

## Model routing table

| Tier | Model | Use for | Agents |
|---|---|---|---|
| Plan | `opus` | Specs, architecture, plans, ADRs, code review, security review | architect, reviewer, security-auditor |
| Build | `sonnet` | Implementation, tests, refactors, CI/CD, debugging | implementer, test-engineer, devops |
| Scout | `haiku` | Codebase search, file reads, docs, changelogs, simple lookups | scout, doc-writer |

Escalation: if a Build-tier agent fails a task twice, escalate that task to the tier above and log it in the task file. Full policy: `observability/cost-policy.md`.

## Workflow

1. `/spec <idea>` → `specs/NNN-slug/spec.md` (EARS requirements). Human approves.
2. `/plan NNN` → `plan.md` (architecture, interfaces, ADRs for big decisions).
3. `/tasks NNN` → `tasks.md` (atomic, ordered, each with acceptance test).
4. `/implement NNN` → implementer + test-engineer execute tasks; scout does all searching.
5. Review gate: reviewer + security-auditor must approve the diff against spec + constitution before merge.
6. devops runs `pipeline/` to deploy. Post-deploy verification per stack pack.

## Context economy (token discipline)

- Use the **scout** agent (Haiku) for any search/read reconnaissance — never burn Plan-tier tokens exploring.
- Read only the file sections you need; prefer Grep/Glob over full-file reads.
- Keep this file and standards lean; deep detail lives in referenced files, loaded on demand.
- Subagents return conclusions, not raw file dumps.

## Standards (load when doing the relevant work)

- Code: `standards/engineering-standards.md`
- Tests: `standards/testing-standards.md`
- Security: `standards/security-baseline.md`
- UI/design: `standards/design-primer.md`

## Project specifics

<!-- POPULATE -->
- Language/runtime: <LANG_RUNTIME>
- Build: `<BUILD_CMD>` · Test: `<TEST_CMD>` · Lint: `<LINT_CMD>` · Typecheck: `<TYPECHECK_CMD>`
- Run locally: `<DEV_CMD>`
- Deploy target: <DEPLOY_TARGET>
