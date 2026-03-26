---
name: codex-plan-review
description: Use OpenAI Codex to review an implementation plan file
user_invocable: true
---

# Codex Plan Review

Review an implementation plan using OpenAI Codex.

## Steps

1. Identify the plan file path. If the user provided a path, use it. Otherwise, check for an active plan in the current conversation and use its file path.
2. Run the following command, replacing `<plan_file_path>` with the actual path:

```bash
codex exec --full-auto "请阅读 <plan_file_path> 中的实现计划，以一个资深工程师的视角进行 review。重点关注：1. 方案的合理性和完整性 2. 是否有遗漏的边界情况或依赖 3. 潜在的技术风险 4. 是否有更简洁或更优的替代方案 5. 实现顺序是否合理。请使用中文回答。" 2>/dev/null
```

3. Display the review result to the user as-is. Do not summarize or modify the output.
