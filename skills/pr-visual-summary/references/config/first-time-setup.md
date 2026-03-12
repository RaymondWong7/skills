---
name: first-time-setup
description: First-time setup and default model selection flow for pr-visual-summary
---

# First-Time Setup

## Overview

Triggered when:
1. No EXTEND.md found -> full setup (provider + model + preferences)
2. EXTEND.md found but `default_model.[provider]` is null -> model selection only

## Setup Flow

```
No EXTEND.md found          EXTEND.md found, model null
        |                            |
        v                            v
+---------------------+    +----------------------+
| AskUserQuestion     |    | AskUserQuestion      |
| (full setup)        |    | (model only)         |
+---------------------+    +----------------------+
        |                            |
        v                            v
+---------------------+    +----------------------+
| Create EXTEND.md    |    | Update EXTEND.md     |
+---------------------+    +----------------------+
        |                            |
        v                            v
    Continue                     Continue
```

## Flow 1: No EXTEND.md (Full Setup)

**Language**: Use user's input language or saved language preference.

Use AskUserQuestion with ALL questions in ONE call:

### Question 1: Default Provider

```yaml
header: "Provider"
question: "Default image generation provider?"
options:
  - label: "Google (Recommended)"
    description: "Gemini multimodal - high quality, reference images, flexible sizes"
  - label: "OpenAI"
    description: "GPT Image - consistent quality, reliable output"
  - label: "DashScope"
    description: "Alibaba Cloud - z-image-turbo, good for Chinese content"
  - label: "Replicate"
    description: "Community models - nano-banana-pro, flexible model selection"
```

### Question 2: Default Model (based on provider)

**Google**:
```yaml
header: "Google Model"
question: "Default Google image generation model?"
options:
  - label: "gemini-3-pro-image-preview (Recommended)"
    description: "Highest quality, best for production use"
  - label: "gemini-3.1-flash-image-preview"
    description: "Fast generation, good quality, lower cost"
  - label: "gemini-3-flash-preview"
    description: "Fast generation, balanced quality and speed"
```

**OpenAI**:
```yaml
header: "OpenAI Model"
question: "Default OpenAI image generation model?"
options:
  - label: "gpt-image-1.5 (Recommended)"
    description: "Latest GPT Image model, high quality"
  - label: "gpt-image-1"
    description: "Previous generation GPT Image model"
```

**DashScope**:
```yaml
header: "DashScope Model"
question: "Default DashScope model?"
options:
  - label: "z-image-turbo (Recommended)"
    description: "Fast generation, good quality"
  - label: "z-image-ultra"
    description: "Higher quality, slower generation"
```

**Replicate**:
```yaml
header: "Replicate Model"
question: "Default Replicate model?"
options:
  - label: "google/nano-banana-pro (Recommended)"
    description: "Google's fast image model on Replicate"
  - label: "google/nano-banana"
    description: "Google's base image model on Replicate"
```

### Save Location

Always save to project directory: `./tmp/skills/pr-visual-summary/EXTEND.md`

### EXTEND.md Template

```yaml
---
version: 1
default_provider: [selected provider or null]
default_quality: 2k
default_aspect_ratio: "16:9"
default_image_size: null
default_model:
  google: [selected google model or null]
  openai: null
  dashscope: null
  replicate: null
---
```

## Flow 2: EXTEND.md Exists, Model Null

When EXTEND.md exists but `default_model.[current_provider]` is null, ask ONLY the model question for the current provider (see Question 2 above).

## After Setup

1. Create directory if needed
2. Write/update EXTEND.md with frontmatter
3. Confirm: "Preferences saved to [path]"
4. Continue with PR visual generation
