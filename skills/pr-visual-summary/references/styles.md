---
name: styles
description: Style options and compatibility matrix for PR visual summary
---

# Style Reference

## Available Styles

| Style | Description | Best For |
|-------|-------------|----------|
| `blueprint` | Technical schematics on dark blue, cyan lines, monospace labels | Architecture, system design, infrastructure changes |
| `vector-illustration` | Clean flat vector art with bold shapes, cream background | General changes, feature additions, versatile |
| `notion` | Minimalist hand-drawn line art, white background | Small focused changes, clean and simple |
| `editorial` | Magazine-style with bold typography, data-focused | Metrics-heavy changes, data pipeline, config changes |

## Type x Style Compatibility

| | blueprint | vector-illustration | notion | editorial |
|---|:---:|:---:|:---:|:---:|
| infographic | ✓✓ | ✓✓ | ✓✓ | ✓✓ |
| framework | ✓✓ | ✓✓ | ✓ | ✓ |
| flowchart | ✓✓ | ✓✓ | ✓ | ✓ |
| comparison | ✓ | ✓✓ | ✓ | ✓ |

✓✓ = highly recommended | ✓ = compatible

## Auto Selection by Change Nature

| Change Nature | Recommended Type | Recommended Style |
|---------------|------------------|-------------------|
| Multi-module, broad scope | infographic | vector-illustration |
| New module/service added | framework | blueprint |
| Dependency/import restructure | framework | vector-illustration |
| Algorithm/logic rewrite | flowchart | blueprint |
| Pipeline/workflow change | flowchart | vector-illustration |
| API redesign / migration | comparison | vector-illustration |
| Refactoring (same behavior, new structure) | comparison | notion |
| Config / CI / build changes | infographic | notion |
| Data model / schema changes | framework | blueprint |
| Performance optimization | infographic | editorial |
| Bug fix (focused) | flowchart | notion |
