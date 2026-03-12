---
name: prompt-templates
description: Adaptive prompt templates for PR visual summary — scales with PR complexity
---

# PR Prompt Templates

## Guiding Principle

**Help the reviewer build a mental model.** The image should answer: "What does this PR change, and how do the pieces fit together?" Adapt detail level to match the PR's actual complexity.

## Adaptive Density Rules

Before constructing the prompt, classify the PR:

| PR Size | Files | Visual Elements | Detail Level |
|---------|-------|-----------------|--------------|
| Small | 1-3 files, single concern | 2-3 elements | Show the core change and its immediate context |
| Medium | 4-10 files, 2-3 concerns | 3-5 elements | Show areas, relationships, and change types |
| Large | 10+ files, multiple concerns | 5-7 elements | Group by area, show key relationships, highlight most important changes |

**Never exceed 7 visual elements** — even for very large PRs, distill to the most important groupings.

## Default Composition Requirements

Apply to ALL prompts:

> Clean composition with clear visual hierarchy. Use semantic visual cues: solid borders for new, modified borders for changed, dashed/muted for existing context. Show relationships with arrows or proximity. Include a short title.

## Infographic (Change Overview)

Best for: Multi-area PRs, mixed changes, general overview.

```
[PR Title — what this PR does]

Layout: [centered / grouped by area]

CHANGE MAP:
- [Area/Component 1]: [what changed — e.g., "new endpoint added"]
- [Area/Component 2]: [what changed — e.g., "validation logic updated"]
- [Area/Component 3 if needed]: [what changed]

RELATIONSHIPS: [how these areas connect — e.g., "Component 1 calls Component 2"]

VISUAL TREATMENT:
- New components: solid green border
- Modified components: blue border
- Existing context (unchanged but relevant): gray dashed border

STYLE: [style characteristics]
ASPECT: 16:9
```

### Infographic + blueprint
```
Technical schematic on dark blue (#0D1B2A). Rounded boxes with cyan (#00BCD4) outlines. Short labels inside. Thin connecting lines where components interact. Green glow for new, orange for modified. Clean and spacious.
```

### Infographic + vector-illustration
```
Flat vector on cream (#F5F0E6). Geometric shapes with thick black outlines. Color-coded by change type: Mint Green (#81B29A) for new, Blue (#5B8BA0) for modified, light gray for context. Bold labels. Icons where helpful.
```

### Infographic + notion
```
Minimalist on white. Hand-drawn boxes with soft gray strokes. Subtle color dots or badges to indicate new/modified. Notebook-style feel. Simple connecting lines.
```

### Infographic + editorial
```
Magazine-style on off-white (#FAFAFA). Bold title at top. Visual blocks organized in clear grid. Strong typographic hierarchy. Color accents for change types.
```

## Framework (Architecture Impact)

Best for: New modules, structural changes, dependency shifts, wiring changes.

```
[PR Title]

COMPONENTS (show only what matters for understanding the PR):
- [Component A] — [new / modified / existing context]
- [Component B] — [new / modified / existing context]
- [Component C if needed] — [status]

KEY CONNECTIONS:
- [A] → [B]: [relationship — e.g., "imports", "calls", "extends"]
- [B] → [C]: [relationship]

CHANGE STORY: [e.g., "New auth module plugged into existing request pipeline"]

VISUAL TREATMENT:
- New: solid border, prominent color
- Modified: colored border
- Existing context: muted/dashed, shown only if needed to explain the change

STYLE: [style characteristics]
ASPECT: 16:9
```

### Framework + blueprint
```
Dark blue (#0D1B2A) background. Rectangular nodes with cyan borders. New nodes have green glow. Changed nodes have orange border. Existing context nodes are dimmed. Straight arrows for dependencies. Circuit-board minimal.
```

### Framework + vector-illustration
```
Cream background (#F5F0E6). Rounded rectangle nodes. Color-coded borders. Thick directional arrows. Bold labels inside nodes. Only show connections that are relevant to the change.
```

## Flowchart (Logic Changes)

Best for: Process/pipeline changes, algorithm changes, state transitions.

```
[PR Title]

FLOW (unified — show one flow with change annotations, NOT two parallel flows):
1. [Step] — [unchanged / new / changed / removed]
2. [Step] — [status]
3. [Step] — [status]
4. [Step if needed] — [status]

CHANGE ANNOTATIONS:
- New steps: highlighted with color
- Changed steps: different border or badge
- Removed steps: ghosted / strikethrough

WHAT CHANGED: [one sentence — e.g., "Added retry logic between fetch and parse steps"]

STYLE: [style characteristics]
ASPECT: 16:9
```

### Flowchart + blueprint
```
Dark blue background. Step boxes with cyan outlines. Green border for new steps. Red dashed for removed. Thick directional arrows. Diamond for decision points if applicable.
```

### Flowchart + vector-illustration
```
Cream background. Rounded step boxes with thick outlines. Color border by status. Bold arrows. Ghost outline for removed steps. Simple icon per step if helpful.
```

## Comparison (Before/After)

Best for: Refactoring, API redesign, migration, approach change.

```
[PR Title]

BEFORE (left side):
- [Concept/approach 1]
- [Concept/approach 2]
- [Concept/approach 3 if needed]

AFTER (right side):
- [New concept/approach 1]
- [New concept/approach 2]
- [New concept/approach 3 if needed]

TRANSFORMATION: [central arrow or visual showing the change direction]
WHY: [one sentence — what improvement this brings]

STYLE: [style characteristics]
ASPECT: 16:9
```

### Comparison + blueprint
```
Split dark blue background. Left side slightly faded. Right side full brightness. Central arrow. Matching layout on both sides for easy comparison. Minimal elements per side.
```

### Comparison + vector-illustration
```
Left: warm tint (#F8E8E4). Right: cool tint (#E4F8E8). Bold shapes on each side. Large central "→" arrow. Bold Before/After headers.
```

## What to Avoid

- Raw file paths (use module/component names)
- Detailed line counts or per-file stats
- Code snippets or technical syntax
- More than 7 visual elements regardless of PR size
- Multiple overlapping arrows creating visual noise
- Showing every file individually (group into logical areas)
- Being so abstract that the image doesn't convey useful information
- Being so detailed that it takes more than 5 seconds to understand

## What to Include

- Module/component names that match what the team calls them
- Visual distinction between new, modified, and existing-context elements
- Relationships between changed parts (if they interact)
- A short title that captures the PR's intent
- Enough context to understand where the change sits in the system
