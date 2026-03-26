---
name: review-pr-comments
description: Review unresolved PR comments, analyze them, and help fix issues. Use when user asks to "review PR comments", "check PR feedback", "查看 PR 评论", "处理 PR 评论", or "review comments".
allowed-tools: Bash, Read, Edit, Grep, Glob, Agent
---

# Review PR Comments

Review all unresolved comments on the current PR, analyze them, and help the user decide which ones to address.

## Step 1: Fetch Unresolved Comments

Run the fetch script to get PR info and all unresolved review threads:

```bash
${CLAUDE_SKILL_DIR}/scripts/fetch-comments.sh
```

The script outputs JSON with two fields:
- `pr`: PR metadata (number, title, url, branch)
- `unresolved_threads`: array of unresolved threads, each with comments containing author, body, path, line, createdAt

If the script fails, inform the user that no PR was found for the current branch and stop.

If `unresolved_threads` is empty, inform the user there are no unresolved comments and stop.

## Step 2: Read Relevant Code

For each unresolved comment, read the referenced file and lines to understand the current state of the code being discussed.

## Step 3: Analyze and Present

For each unresolved comment thread, present:

1. **Location**: file path and line number
2. **Reviewer**: who left the comment
3. **Comment**: the original comment content
4. **Conversation**: any replies in the thread
5. **Analysis**: your assessment of the comment:
   - Is this a valid concern?
   - What is the severity? (critical / suggestion / nit / question)
   - What would be the recommended fix?

Present all unresolved comments in a numbered list with clear formatting.

## Step 4: Ask User

After presenting all comments with analysis, ask the user:

> Which comments would you like to address? You can specify by number, or say "all" to fix everything.

Then proceed to fix the selected items.
