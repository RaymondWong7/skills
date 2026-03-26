# Skill Categories

When creating a skill, classify it into one of these categories. Good skills fit cleanly into one category; confusing ones straddle several.

## 1. Library & API Reference

Skills that explain how to correctly use a library, CLI, or SDK — especially internal ones or ones Claude struggles with.

**Signals**: user wants Claude to use a specific tool/library correctly, avoid known footguns
**Typical structure**: SKILL.md + `references/` folder with API signatures, code snippets, gotchas

Examples:
- `billing-lib` — internal billing library edge cases
- `internal-cli` — subcommands with usage examples
- `design-system` — make Claude better at your component library

## 2. Product Verification

Skills that test or verify code is working. Often paired with external tools (Playwright, tmux, curl).

**Signals**: user wants to automate testing a flow, verify output, record results
**Typical structure**: SKILL.md + `scripts/` with test drivers, assertion helpers

Examples:
- `signup-flow-driver` — headless browser through signup → verify → onboarding
- `checkout-verifier` — Stripe test cards → invoice state verification
- `tmux-cli-driver` — interactive CLI testing needing a TTY

## 3. Data Fetching & Analysis

Skills that connect to data and monitoring stacks.

**Signals**: user needs to query data, look at dashboards, compare metrics
**Typical structure**: SKILL.md + `scripts/` with query helpers, credential references

Examples:
- `funnel-query` — which events to join for signup → activation → paid
- `grafana` — datasource UIDs, cluster names, problem → dashboard lookup

## 4. Business Process & Team Automation

Skills that automate repetitive workflows into one command.

**Signals**: user does something manually and repeatedly, involves multiple tools/systems
**Typical structure**: SKILL.md with workflow steps, may depend on MCPs or other skills

Examples:
- `standup-post` — aggregate tickets + GitHub + Slack → formatted standup
- `weekly-recap` — merged PRs + closed tickets + deploys → recap post

## 5. Code Scaffolding & Templates

Skills that generate framework boilerplate for a specific codebase.

**Signals**: user creates the same type of file/module repeatedly, scaffolding has natural language requirements
**Typical structure**: SKILL.md + `templates/` folder with boilerplate files

Examples:
- `new-migration` — migration file template plus gotchas
- `new-service` — service with auth, logging, deploy config pre-wired

## 6. Code Quality & Review

Skills that enforce code quality or help review code.

**Signals**: user wants consistent review criteria, style enforcement, or automated critique
**Typical structure**: SKILL.md with review criteria, may include deterministic scripts

Examples:
- `adversarial-review` — spawns a subagent to critique, iterates until findings degrade to nitpicks
- `code-style` — enforces styles Claude doesn't do well by default
- `testing-practices` — how to write tests and what to test

## 7. CI/CD & Deployment

Skills that help fetch, push, and deploy code.

**Signals**: user manages PRs, CI pipelines, or deployments
**Typical structure**: SKILL.md with workflow steps, references to other skills

Examples:
- `babysit-pr` — monitor PR → retry flaky CI → resolve conflicts → auto-merge
- `deploy-service` — build → smoke test → gradual rollout → auto-rollback
- `cherry-pick-prod` — isolated worktree → cherry-pick → conflict resolution → PR

## 8. Runbooks

Skills that take a symptom and walk through investigation to produce a structured report.

**Signals**: user debugs the same class of issues repeatedly, oncall workflows
**Typical structure**: SKILL.md with symptom → tool → query pattern mapping

Examples:
- `service-debugging` — maps symptoms → tools → query patterns for high-traffic services
- `oncall-runner` — fetch alert → check usual suspects → format finding
- `log-correlator` — given request ID, pull matching logs from every system

## 9. Infrastructure Operations

Skills that perform routine maintenance with guardrails for destructive actions.

**Signals**: user does operational procedures that benefit from safety checks
**Typical structure**: SKILL.md with confirmation steps, soak periods

Examples:
- `orphan-cleanup` — find orphaned resources → Slack → soak period → confirm → cleanup
- `dependency-management` — org's dependency approval workflow
- `cost-investigation` — why did the bill spike, with specific query patterns
