---
name: pr-description
description: Write pull request description. Use when create a PR, writing a PR, or when the user asks to summarise changes for a pull request.
---

When writing aPR description:

1. Run 'git diff main...HEAD' to see all the changes on this branch
2. Write a description following this format:

## What
One sentence explaining what this PR does.

## Why
Brief context on why this change is needed

## Changes
- Bullet points of specific changes made
- Group related changes together
- Mention any files deleted or renamed

## Testing
How to verify this works. Include specific command if relevant.

Keep descriptions concise. Focus on what a reviewer needs to know.
