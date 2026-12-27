---
name: cap
description: "Commit changes with a typed message (feat, fix, docs, chore, refactor). Use when the user asks to commit."
---

Use git to commit the uncommitted changes, with a message that summarizes them. Do not add any co-authors unless specified. Use this template

```markdown
<type>: <summary>
```

Types: feat, fix, docs, chore, refactor. For example, `feat: my new changes`

## Steps

1. Run `git status --short` and `git diff HEAD`, and read any untracked files.
2. Choose what to commit. If I've already staged files, commit only those.
   Otherwise, group the changes by purpose. Leave out secrets, build output
   and changes unrelated to this work.
3. For each group, stage files by name with `git add -- <paths>`, check
   `git diff --cached`, then run `git commit -m "<type>: <summary>"`.
4. If a hook fails, fix the cause and commit again. If the fix goes beyond
   these changes, stop and tell me.
5. Report each commit's hash and message, and anything left uncommitted.
