# Skill Writing Best Practices

## Content Principles

### Don't State the Obvious
Claude knows a lot about coding and your codebase. Focus on information that pushes Claude out of its default behavior — internal conventions, non-obvious decisions, things that have historically gone wrong.

Bad: "Use `git diff` to see changes" (Claude knows this)
Good: "Always diff against `origin/master`, not `main` — this repo uses `master` as the default branch"

### Build a Gotchas Section
The highest-signal content in any skill is the Gotchas section. Start with known failure points. Update the skill over time as Claude hits new edge cases. If you don't have gotchas yet, leave a placeholder:

```markdown
## Gotchas
<!-- Add failure points as discovered -->
```

### Progressive Disclosure via File System
A skill is a folder. Use the file system for context engineering:

- **SKILL.md**: high-level flow, steps, key decisions
- **references/**: detailed API signatures, examples, schemas — Claude reads these when needed
- **scripts/**: executable code Claude can run directly
- **templates/**: output format files Claude can copy and fill

Tell Claude what files exist in the SKILL.md, and it will read them at appropriate times. Don't inline everything — it wastes context.

### Don't Railroad Claude
Give Claude the information it needs, but let it adapt. Avoid overly rigid instructions that break when the situation is slightly different.

Bad: "Always create exactly 3 files: handler.ex, handler_test.exs, migration.exs"
Good: "Create a handler module and its test. Add a migration if schema changes are needed."

## Structure Principles

### Description Field = Trigger Conditions
The description is scanned by Claude to decide "is there a skill for this request?" Write it as trigger conditions with specific phrases:

Bad: "A skill for creating database migrations"
Good: "Create a new database migration. Use when user asks to 'add migration', 'create migration', 'new migration', '写个 migration', or needs a schema change."

### Scripts Over Prose
If a step can be a script, make it a script. Claude composes scripts faster than it reconstructs boilerplate from natural language instructions.

Store helper scripts in `scripts/`. Use `${CLAUDE_SKILL_DIR}` to reference them:

```bash
python3 ${CLAUDE_SKILL_DIR}/scripts/fetch-data.py
```

### Minimal Tool Permissions
Only list the tools the skill actually needs in `allowed-tools`. Common sets:

- Read-only skill: `Bash, Read`
- Code modification: `Bash, Read, Edit, Glob, Grep`
- Interactive skill: `Bash, Read, Write, Edit, AskUserQuestion`
- Orchestration skill: `Bash, Read, Write, Edit, Glob, Grep, Agent`

### Config Pattern for Setup
If a skill needs user-specific configuration (API keys, preferences, channels):

1. Define a config file location (e.g., `${CLAUDE_PLUGIN_DATA}/config.json` or `./tmp/skills/<name>/EXTEND.md`)
2. On first run, check if config exists
3. If missing, use AskUserQuestion to gather info
4. Save config for future runs

### Data Persistence
- **Ephemeral data** (per-run): write to `./tmp/skills/<name>/`
- **Persistent data** (across upgrades): write to `${CLAUDE_PLUGIN_DATA}`
- **Logs/history**: use append-only files so Claude can read its own history on future runs

## Style Principles (User-Specific)

- Write in Chinese for user-facing commentary, keep code/technical terms in English
- Include both English and Chinese trigger phrases in descriptions
- No comments in code
- Keep skills concise — if the SKILL.md exceeds ~150 lines, split into references
