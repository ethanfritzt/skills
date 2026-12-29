---
name: show-diff
description: "Show proposed code changes as a diff without applying them. Use when the user asks what a change or idea would look like in code, or to see changes before they are made."
---

Show me the proposed changes if we did this. Do not edit any files.

"This" is what I describe, or else the idea we were just discussing. If neither
is clear, ask.

Read the code first, including callers, tests and config the change would touch.
Base every diff on the current files, not on memory.

Start with one or two sentences on the approach. Then show each change, in the
order that makes it easiest to follow:

````markdown
### 1. <What changes and why> (`path/to/file.ts:42`)

```diff
@@ function or section name @@
  <unchanged context>
- <current code>
+ <proposed code>
```
````

- Write real code, with no pseudocode or "rest stays the same" inside a changed
  block.
- Keep a few lines of context around each change.
- Show new files in full as added lines. For long deletions, show the signature
  and line range.

End with anything the diff doesn't settle: assumptions, risks, and new
dependencies or migrations. Then ask whether to apply it.
