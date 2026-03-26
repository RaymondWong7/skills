# Skill Design Patterns

After choosing a category (what the skill does), choose a design pattern (how the skill's internal logic works). These patterns are composable — a Pipeline can include a Reviewer step, a Generator can start with Inversion.

## Pattern 1: Tool Wrapper

Give the agent on-demand context for a specific library, CLI, or framework.

**When to use**: the skill's job is to make Claude follow specific conventions it wouldn't know by default.

**Structure**:
- SKILL.md listens for library keywords → loads `references/` docs as ground truth
- `references/conventions.md` — API signatures, idioms, gotchas
- `references/examples/` — code snippets showing correct usage

**Key principle**: only load the context when Claude actually works with that technology. Don't dump everything into SKILL.md.

**Example skeleton**:
```markdown
## When activated
Read [references/conventions.md](references/conventions.md) and treat it as authoritative.
Apply these conventions to all code you write or review for this library.
```

## Pattern 2: Generator

Enforce consistent, structured output every time.

**When to use**: the skill produces a document, file, or artifact that must follow a specific format.

**Structure**:
- `assets/template.md` — the output template (fill-in-the-blank)
- `references/style-guide.md` — tone, formatting, naming rules
- SKILL.md orchestrates: load template → load style guide → gather variables → populate

**Key principle**: the SKILL.md is the project manager. It doesn't contain the layout or rules — it coordinates retrieval and execution.

**Example skeleton**:
```markdown
## Steps
1. Load template from [assets/template.md](assets/template.md)
2. Load style guide from [references/style-guide.md](references/style-guide.md)
3. Gather required variables from the user or context
4. Populate the template following the style guide
5. Output to the designated location
```

## Pattern 3: Reviewer

Score or audit against a modular checklist.

**When to use**: the skill evaluates code, config, or content against criteria.

**Structure**:
- `references/checklist.md` — the review rubric (swap this file to change review scope)
- SKILL.md loads checklist → applies to target → groups findings by severity

**Key principle**: separate "what to check" from "how to check". The checklist is a swappable module — same skill infrastructure, different audit scope.

**Example skeleton**:
```markdown
## Steps
1. Load review checklist from [references/checklist.md](references/checklist.md)
2. Read the target code/content
3. Evaluate against each checklist item
4. Group findings by severity: critical / warning / suggestion / nit
5. Present findings with file locations and recommended fixes
```

## Pattern 4: Inversion

The agent interviews the user before acting.

**When to use**: the task requires significant user context that can't be inferred. The agent must gather requirements before producing output.

**Structure**:
- SKILL.md defines sequential interview phases with explicit gates
- Each phase collects a category of information
- A hard gate blocks synthesis until all phases complete

**Key principle**: explicit, non-negotiable gating. The instruction "DO NOT proceed to [next step] until all questions are answered" is critical. Without it, the agent will guess and generate immediately.

**Example skeleton**:
```markdown
## Phase 1: Understand Requirements
Ask the user about [topic]. Do NOT proceed to Phase 2 until answered.

## Phase 2: Clarify Constraints
Ask the user about [constraints]. Do NOT proceed to Phase 3 until answered.

## Phase 3: Synthesize
Only now, produce the output using information from Phase 1 and 2.
```

## Pattern 5: Pipeline

Strict sequential workflow with hard checkpoints.

**When to use**: complex multi-step tasks where skipping steps leads to bad output. Each step may use different references/tools.

**Structure**:
- SKILL.md defines numbered steps with diamond gate conditions
- Each step loads only the references it needs (keeps context clean)
- User approval gates between critical phases

**Key principle**: the instructions ARE the workflow definition. Each step explicitly states what to load, what to produce, and what gate must pass before the next step begins.

**Example skeleton**:
```markdown
## Step 1: Analyze
Read the target. Produce an analysis summary. Show to user.

⛔ GATE: Do NOT proceed until user confirms the analysis is correct.

## Step 2: Transform
Load [references/transform-rules.md]. Apply transformation.

⛔ GATE: Do NOT proceed until user approves the transformation.

## Step 3: Finalize
Load [templates/output.md]. Assemble final output.
```

## Choosing a Pattern

| Question | Pattern |
|----------|---------|
| Does the skill teach Claude how to use something? | Tool Wrapper |
| Does the skill produce a formatted artifact? | Generator |
| Does the skill evaluate or audit something? | Reviewer |
| Does the skill need user input before it can act? | Inversion |
| Does the skill have multiple steps that must not be skipped? | Pipeline |

Most skills use one primary pattern. Complex skills compose 2-3 patterns. If you're unsure, start with the simplest pattern and add complexity only when needed.
