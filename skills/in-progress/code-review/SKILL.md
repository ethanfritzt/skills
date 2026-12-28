---
name: code-review
description: "Review code for logic, intent, complexity, style, error handling and naming. Use when the user asks for a review of a branch, PR, commit, uncommitted changes or codebase, or whether changes are ready to commit."
---

Review target code changes. Choose a target in this order:

1. The branch, tag, PR, commit or codebase I name
2. Uncommitted changes

Clearly state the target and what it is compared against before you begin. If
there is no target, ask me for one before starting.

List files and functions that were changed, added or deleted.

Run the tests and lint. If any fail, report the failures and stop. If the repo
has no tests or lint, say so and continue with the review.

1. Are there any logic bugs?
2. What was the original ask and does the code accomplish what it was meant to?
3. How complicated is the code? A net reduction of code is preferred if we can accomplish the same solution without compromise with less lines of code.
4. How well do the changes match/use the style and architecture of the codebase?
5. How well do the changes handle errors? Is it clear where the error paths in the code are? How well does the code handle edge cases?
6. How well do functions and variable names describe their intent? Is the code self documenting?

Number each finding, most severe first, in this format:

````markdown
### 1. <Short description> (`path/to/file.ts:42`)

**Impact:** <what goes wrong, and when>

**Fix:** <one sentence>

```diff
- <current code>
+ <suggested code>
```
````

Every fix needs a code block. If there are several ways to fix it, show the one
you recommend.
