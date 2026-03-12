---
name: workflow
description: Detailed step-by-step workflow for PR visual summary generation
---

# Workflow Details

## Step 1: Get & Analyze Diff

### Determine Base Branch

```bash
# Try main first
git rev-parse --verify origin/main 2>/dev/null && echo "main"

# Fallback to master
git rev-parse --verify origin/master 2>/dev/null && echo "master"
```

If user provides PR number:
```bash
gh pr diff <number> --color=never
gh pr diff <number> --color=never | head -200  # If too large
```

### Get Change Statistics

```bash
# Summary stats
git diff --stat origin/<base>...HEAD

# Number of files changed
git diff --name-only origin/<base>...HEAD | wc -l

# Insertions/deletions
git diff --shortstat origin/<base>...HEAD
```

### Large Diff Strategy

When diff exceeds ~2000 lines:

1. **Start with `--stat`** to get the overview
2. **Categorize files** by directory/module
3. **Read selectively**:
   - New files first (they define the core change)
   - Files with most changes
   - Interface files (API contracts, types, schemas)
   - Test files (reveal intent)
4. **Skip**:
   - Lock files (package-lock.json, yarn.lock)
   - Auto-generated code
   - Pure formatting/whitespace changes
5. **Summarize** each area in 1-2 sentences

### Analysis Output Format

After analysis, structure findings as:

```
## Change Summary
- Nature: [feature/bugfix/refactor/config/deps]
- Scope: [N files, +X/-Y lines]
- Areas: [list of modules/directories]

## Core Changes (2-5 items)
1. [Most important change with context]
2. [Second most important change]
...

## File Relationships
- [How changed files connect to each other]
- [Which changes depend on which]
```

## Step 2: Type Selection Logic

### Auto-Detection Rules

| Signal | Recommended Type |
|--------|-----------------|
| Many files across directories, mixed changes | `infographic` |
| New directory/module added | `framework` |
| Imports/dependencies changed significantly | `framework` |
| Algorithm/logic rewrite in few files | `flowchart` |
| State machine or pipeline changes | `flowchart` |
| API interface redesign | `comparison` |
| Migration (old -> new pattern) | `comparison` |
| Single file with data/metrics changes | `infographic` |

### Style Auto-Detection

| Change Nature | Recommended Style |
|---------------|-------------------|
| System architecture, infrastructure | `blueprint` |
| General feature, mixed changes | `vector-illustration` |
| Small, focused changes | `notion` |
| Data/metrics heavy | `editorial` |

## Step 3: Prompt Construction

### Output Directory

```
./tmp/skills/pr-visuals/{branch-slug}/
├── prompt.md          # Generated prompt
└── pr-summary.png     # Generated image
```

**Branch slug**: kebab-case from branch name, e.g. `feature/add-auth` -> `feature-add-auth`

### Prompt File Structure

```markdown
---
type: [infographic|framework|flowchart|comparison]
style: [blueprint|vector-illustration|notion|editorial]
branch: [branch-name]
base: [base-branch]
---

[Type-specific prompt content following templates from prompt-templates.md]
```

## Step 4: Generation

### Pre-Generation Checklist

- [ ] Prompt file saved to `./tmp/skills/pr-visuals/{branch-slug}/prompt.md`
- [ ] Output directory exists
- [ ] Provider and model determined
- [ ] System prompt exists at `{baseDir}/prompts/system.md`

### Retry Logic

- First attempt: standard generation
- On failure: retry once with same parameters
- On second failure: report error, suggest checking API key or trying different provider

## Step 5: Output

Display to user:

```
Image generated: ./tmp/skills/pr-visuals/{branch-slug}/pr-summary.png
Type: [type] | Style: [style]
Summary: [1-sentence description of what the image shows]
```
