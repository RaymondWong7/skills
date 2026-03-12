---
name: pr-visual-summary
description: Generate a visual summary image for a PR to aid code review. Analyzes git diff, creates an illustration showing change overview, architecture impact, or flow changes. Use when user asks to "illustrate PR", "PR image", "visualize PR changes", "PR visual summary".
version: 0.1.0
---

# PR Visual Summary

Generate a single illustration that visually summarizes a PR's changes, helping reviewers quickly understand the scope and nature of the changes.

## Script Directory

**Agent Execution**:
1. `{baseDir}` = this SKILL.md file's directory
2. Script path = `{baseDir}/scripts/main.ts`
3. Resolve `${BUN_X}` runtime: if `bun` installed -> `bun`; if `npx` available -> `npx -y bun`; else suggest installing bun

## Step 0: Load Preferences ⛔ BLOCKING

**CRITICAL**: This step MUST complete BEFORE any image generation. Do NOT skip or defer.

Check EXTEND.md existence (priority: project -> user):

```bash
test -f ./tmp/skills/pr-visual-summary/EXTEND.md && echo "project"
```

| Result | Action |
|--------|--------|
| Found | Load, parse, apply settings. If `default_model.[provider]` is null -> ask model only |
| Not found | ⛔ Run first-time setup ([references/config/first-time-setup.md](references/config/first-time-setup.md)) -> Save EXTEND.md -> Then continue |

**CRITICAL**: If not found, complete setup using AskUserQuestion BEFORE generating. Generation is BLOCKED until EXTEND.md is created.

Schema: [references/config/preferences-schema.md](references/config/preferences-schema.md)

## Step 1: Get & Analyze Diff

### 1.1 Determine Base Branch

Try in order:
1. If user provides a PR number: `gh pr diff <number>`
2. If on a branch: `git diff origin/main...HEAD` (try `main`, then `master`)
3. If user provides a base branch: `git diff origin/<base>...HEAD`

### 1.2 Get Diff Summary

```bash
# Get stat summary
git diff --stat origin/main...HEAD

# Get full diff (for analysis)
git diff origin/main...HEAD
```

### 1.3 Analyze Changes

The goal is to extract what a **reviewer needs to know before reading code**. Adapt depth to match the PR's complexity.

| Dimension | What to Extract |
|-----------|-----------------|
| **Intent** | What does this PR do? (one sentence) |
| **Nature** | New feature / bug fix / refactoring / config change / dependency update |
| **Size class** | Small (1-3 files, single concern) / Medium (4-10 files, 2-3 concerns) / Large (10+ files, multiple concerns) |
| **Changed areas** | Which modules/components are touched, using team-facing names (NOT raw file paths) |
| **Relationships** | How do the changed parts interact? (e.g., "new service called by existing controller") |
| **Key insight** | What's the most important thing a reviewer should notice? (e.g., "public API contract changed") |

**Adapt to PR size**:
- **Small PR**: Understand the single change deeply — what exactly changed and why
- **Medium PR**: Group files into 2-3 logical areas, understand how they connect
- **Large PR**: Focus on `--stat` first, identify 3-5 key areas, read selectively to understand relationships. Skip lock files, auto-generated code, pure formatting changes

**For the image**: Use module/component names as labels, not file paths. Show relationships that help reviewers understand the change structure.

## Step 2: Recommend & Confirm Settings ⚠️ ONE AskUserQuestion

Based on the analysis, recommend a **type + style** combination. Present ONE AskUserQuestion with up to 3 questions:

### Q1 (REQUIRED): Illustration Type

Recommend the best type based on change analysis. Show as default-selected.

| Type | Best For | When to Recommend |
|------|----------|-------------------|
| `infographic` | Change overview — files, stats, impact areas | Default for most PRs. Multi-file changes, mixed changes |
| `framework` | Architecture/module structure changes | New modules, dependency changes, structural refactoring |
| `flowchart` | Logic/process flow changes | Algorithm changes, pipeline modifications, state machine updates |
| `comparison` | Before/after conceptual diff | Refactoring, API redesign, migration |

### Q2 (REQUIRED): Style

Recommend compatible style. See [references/styles.md](references/styles.md) for compatibility matrix.

| Style | Best For |
|-------|----------|
| `blueprint` | System design, architecture, technical |
| `vector-illustration` | General, clean, versatile |
| `notion` | Minimal, clean, SaaS/productivity |
| `editorial` | Data-heavy, metrics-focused |

### Q3 (OPTIONAL): Language

Only ask if unsure. Default to user's input language.

## Step 3: Construct Prompt ⛔ BLOCKING

1. Create output directory: `./tmp/skills/pr-visuals/{branch-slug}/`
2. Save prompt file: `./tmp/skills/pr-visuals/{branch-slug}/prompt.md`
3. Follow type-specific templates from [references/prompt-templates.md](references/prompt-templates.md)

**CRITICAL**: Adapt detail level to PR size (see prompt-templates.md Adaptive Density Rules). Use module/component names, NOT file paths. Show relationships that help reviewers understand the change. Max 7 visual elements even for large PRs.

## Step 4: Generate Image ⛔ BLOCKING

Save prompt file BEFORE generation. Then generate:

```bash
${BUN_X} {baseDir}/scripts/main.ts \
  --promptfiles {baseDir}/prompts/system.md ./tmp/skills/pr-visuals/{branch-slug}/prompt.md \
  --image ./tmp/skills/pr-visuals/{branch-slug}/pr-summary.png \
  --ar 16:9
```

Display before generation:
- `Using [provider] / [model]`
- `Switch model: --model <id> | EXTEND.md default_model.[provider] | env <PROVIDER>_IMAGE_MODEL`

If generation fails, retry once. If still fails, report error.

## Step 5: Output

Display:
- Image path: `./tmp/skills/pr-visuals/{branch-slug}/pr-summary.png`
- Type and style used
- Brief description of what the image depicts

**Do NOT** automatically upload or edit the PR. The user will do this manually.

## Usage

```bash
# Current branch vs origin/main
/pr-visual-summary

# Specific PR number
/pr-visual-summary #123

# Specific base branch
/pr-visual-summary --base develop

# Specify type
/pr-visual-summary --type framework

# Specify style
/pr-visual-summary --style blueprint
```

## Environment Variables

API keys loaded from `./tmp/skills/.env`.

| Variable | Description |
|----------|-------------|
| `OPENAI_API_KEY` | OpenAI API key |
| `GOOGLE_API_KEY` | Google API key |
| `GEMINI_API_KEY` | Alias for Google API key |
| `DASHSCOPE_API_KEY` | DashScope API key |
| `REPLICATE_API_TOKEN` | Replicate API token |

**Load Priority**: CLI args > EXTEND.md > env vars > `<cwd>/tmp/skills/.env`
