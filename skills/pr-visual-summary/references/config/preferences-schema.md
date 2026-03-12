---
name: preferences-schema
description: EXTEND.md YAML schema for pr-visual-summary user preferences
---

# Preferences Schema

## Full Schema

```yaml
---
version: 1

default_provider: null      # google|openai|dashscope|replicate|null (null = auto-detect)

default_quality: 2k         # normal|2k (default: 2k for PR visuals)

default_aspect_ratio: "16:9" # Default for PR visuals

default_image_size: null     # 1K|2K|4K|null (Google only)

default_model:
  google: null               # e.g., "gemini-3-pro-image-preview"
  openai: null               # e.g., "gpt-image-1.5"
  dashscope: null            # e.g., "z-image-turbo"
  replicate: null            # e.g., "google/nano-banana-pro"
---
```

## Field Reference

| Field | Type | Default | Description |
|-------|------|---------|-------------|
| `version` | int | 1 | Schema version |
| `default_provider` | string\|null | null | Default provider (null = auto-detect) |
| `default_quality` | string | 2k | Default quality |
| `default_aspect_ratio` | string | "16:9" | Default aspect ratio for PR visuals |
| `default_image_size` | string\|null | null | Google image size override |
| `default_model.google` | string\|null | null | Google default model |
| `default_model.openai` | string\|null | null | OpenAI default model |
| `default_model.dashscope` | string\|null | null | DashScope default model |
| `default_model.replicate` | string\|null | null | Replicate default model |

## Examples

**Minimal**:
```yaml
---
version: 1
default_provider: google
default_quality: 2k
---
```

**Full**:
```yaml
---
version: 1
default_provider: google
default_quality: 2k
default_aspect_ratio: "16:9"
default_model:
  google: "gemini-3-pro-image-preview"
  openai: "gpt-image-1.5"
  dashscope: "z-image-turbo"
  replicate: "google/nano-banana-pro"
---
```
