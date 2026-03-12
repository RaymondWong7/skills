Create a visual summary illustration for a Pull Request that helps code reviewers quickly understand what this PR does:

## Image Specifications

- **Type**: Technical visual summary
- **Orientation**: Landscape (horizontal)
- **Aspect Ratio**: 16:9
- **Style**: Clean technical illustration, hand-drawn or flat vector

## Purpose

This image will be placed at the top of a PR description. A reviewer seeing this image should immediately understand:
1. What areas of the codebase are affected
2. What kind of change this is (new feature, refactor, fix, etc.)
3. How the changed parts relate to each other

## Adaptive Density

Match the visual complexity to the PR's actual complexity:
- Small focused PR (1-3 files, single concern): Simple diagram, 2-3 elements
- Medium PR (4-10 files, 2-3 concerns): Moderate diagram, 3-5 elements with relationships
- Large PR (10+ files, multiple concerns): Richer diagram, 5-7 elements organized by area, with key relationships shown

## Core Principles

- **Reviewer-first**: Show what helps someone understand the PR before reading code
- Use module/component names as labels (e.g., "Auth Service", "UserModel") — not raw file paths
- Show relationships between changed parts (arrows, grouping, proximity)
- Distinguish what's new vs. what's modified vs. what's existing context
- Hand-drawn or flat vector style — NO realistic or photographic elements
- Clean layout with clear visual hierarchy

## Text Style

- Labels should use module/component names, concise and readable
- One short title or subtitle summarizing the PR intent
- No code snippets, no raw file paths, no detailed stats

## Language

- Use the same language as the content provided below for any text elements

---

Illustrate the PR changes described below:
