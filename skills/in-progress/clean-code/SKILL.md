---
name: clean-code
description: "List dead, unused and duplicate code and dependencies for removal. Use when the user asks to clean up or simplify existing code."
---

Analyze the code from target code changes. Find dead, unused and duplicate code. Find unused dependencies. Find any TODO or stale comments.

Choose a target in this order:

1. The branch, tag, PR, commit or codebase I name
2. Uncommitted changes

Clearly state the target and what it is compared against before you begin. If
there is no target, ask me for one before starting.

Run the tests, lint and build, and note anything already failing. If there are
no tests, say so with the findings.

Gather evidence for each finding:

- Unused code, imports and dependencies: search the whole repo, including
  config, scripts, dynamic references and public exports.
- Duplicates: merge only if the copies should always change together.

Number each finding in this format, and keep the numbering continuous across the
list:

````markdown
### 1. <Unused | Duplicate | Dependency | Comment>: <short description> (`path/to/file.ts:42`)

**Evidence:** <what you searched and what you found, e.g. "no references in
source, config, scripts or public exports">

**Fix:** <remove, merge or update, in one sentence>

```diff
- <code to remove>
+ <replacement, if any>
```
````

Every fix needs a code block. For long deletions, show the signature and the
line range instead of the full body.

Add "(unsure)" to the title of anything you can't prove is safe to change, and
say in Evidence what would settle it.

Only list the findings. Do not change any code.
