---
name: codex-code-review
description: Use OpenAI Codex to review code changes on the current branch against origin/master
user_invocable: true
---

# Codex Code Review

Review the current branch's code changes against `origin/master` using OpenAI Codex.

## Steps

1. Run `git fetch origin master` to ensure the local reference is up to date.
2. Run the following command and show the full output to the user:

```bash
codex exec --full-auto "请对比当前分支和 origin/master 的差异，以一个资深工程师的视角进行 code review。重点关注：1. 潜在的 bug 或逻辑错误 2. 性能问题 3. 安全隐患 4. 代码风格和可读性 5. 可能遗漏的边界情况。请使用中文回答。" 2>/dev/null
```

3. Display the review result to the user as-is. Do not summarize or modify the output.
