---
name: skill-creator
description: "Guide the creation of a new Claude Code skill. Use when the user asks to create, write, or build a new skill, or says '写个 skill', '创建 skill', 'new skill', 'make a skill'."
user-invocable: true
allowed-tools: Bash, Read, Write, Edit, Glob, Grep, Agent, AskUserQuestion
argument-hint: "[description of the skill to create]"
---

# Skill Creator

Guide the user through creating a well-structured Claude Code skill, following best practices from Anthropic's internal skill-building methodology.

## Step 0: Understand the Request

If the user provides a description, use it. Otherwise, ask what they want the skill to do.

Determine two things before proceeding:

1. **Scope**: user-level (`~/.claude/skills/`) or project-level (`./.claude/skills/`)
2. **Category**: classify into one of the 9 categories — see [references/categories.md](references/categories.md)

If ambiguous, ask via AskUserQuestion with these two questions combined in one prompt.

## Step 1: Design the Skill Structure

A skill is a **folder**, not just a markdown file. Decide the folder structure based on complexity:

**Minimal** (simple instructions only):
```
skill-name/
  SKILL.md
```

**Standard** (has reference material or scripts):
```
skill-name/
  SKILL.md
  references/          # detailed docs, API signatures, examples
  scripts/             # executable scripts the agent can run
```

**Advanced** (has templates, data, config):
```
skill-name/
  SKILL.md
  references/
  scripts/
  templates/           # output templates, scaffolding files
  assets/              # static data, config schemas
```

Choose the simplest structure that fits the need. Do NOT over-engineer.

## Step 1.5: Choose a Design Pattern

After deciding the folder structure, choose the skill's internal logic pattern — see [references/design-patterns.md](references/design-patterns.md). The 5 patterns:

| Pattern | When to use |
|---------|-------------|
| **Tool Wrapper** | Teach Claude how to use a library/framework correctly |
| **Generator** | Produce a formatted artifact consistently |
| **Reviewer** | Evaluate/audit against a checklist |
| **Inversion** | Gather user requirements before acting |
| **Pipeline** | Enforce strict multi-step workflow with checkpoints |

Patterns compose: a Pipeline can end with a Reviewer step, a Generator can start with Inversion. Most skills need only one. Pick the simplest that fits.

## Step 2: Write the SKILL.md

Follow these rules strictly:

### Frontmatter

```yaml
---
name: kebab-case-name
description: "Trigger-oriented description. Not a summary — this tells the model WHEN to activate. Include both English and Chinese trigger phrases if the user is bilingual."
user-invocable: true          # set false for auto-triggered skills
allowed-tools: Bash, Read     # minimum tools needed, add more only if required
argument-hint: "[args]"       # optional, show expected arguments
---
```

**The `description` field is for the model, not humans.** Write it as a list of trigger conditions and phrases. Be specific about when this skill should fire.

### Body Structure

1. **One-line purpose** — what does this skill do
2. **Steps** — numbered, each step is a clear action
3. **Gotchas** — common failure points (add over time, start empty if new)

### Writing Principles

Refer to [references/best-practices.md](references/best-practices.md) for the full checklist. The critical ones:

- **Don't state the obvious**: skip knowledge Claude already has. Focus on what pushes Claude out of its default behavior.
- **Progressive disclosure**: put detailed references in separate files under `references/`, not inline. Tell Claude what files exist and when to read them.
- **Don't railroad**: give Claude the information it needs but let it adapt to the situation. Avoid overly rigid step-by-step when flexibility serves better.
- **Scripts over prose**: if a step can be a script, make it a script. Claude is better at composing scripts than reconstructing boilerplate from instructions.
- **Minimal tool permissions**: only list the tools the skill actually needs in `allowed-tools`.

## Step 3: Write Supporting Files

If the skill needs references, scripts, or templates, create them now.

For **scripts**: make them executable and self-contained. Use `${CLAUDE_SKILL_DIR}` to reference the skill's own directory.

For **references**: use markdown. Each file should cover one topic. Name them descriptively (`api-signatures.md`, `gotchas.md`, `workflow.md`).

For **templates**: provide the exact output format as a copyable file.

## Step 4: Review Checklist

Before finalizing, verify:

- [ ] `description` field reads as trigger conditions, not a summary
- [ ] No redundant knowledge Claude already has
- [ ] Steps are actionable, not just informational
- [ ] Tool permissions are minimal
- [ ] File references use relative paths from SKILL.md
- [ ] Scripts use `${CLAUDE_SKILL_DIR}` for self-references
- [ ] Chinese trigger phrases included if user is bilingual
- [ ] No comments in code (per user's coding style preference)

## Step 5: Test

After writing, suggest the user test with:
```
/skill-name
```

If the skill has arguments:
```
/skill-name <example args>
```

## Gotchas

- `${CLAUDE_SKILL_DIR}` resolves to the directory containing SKILL.md at runtime
- `${CLAUDE_PLUGIN_DATA}` is a stable per-plugin data directory that survives upgrades — use it for persistent data instead of the skill directory
- Skills checked into a repo (`.claude/skills/`) add to every session's context. Keep repo-level skills lean.
- On-demand hooks registered by skills only last for the session duration
- If a skill needs setup (API keys, user preferences), use a config pattern: check for config file → if missing, ask user → save config → proceed
