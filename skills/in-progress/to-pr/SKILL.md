---
name: to-pr
description: "Open a pull request with the gh CLI. Use when the user asks to open a PR or send a branch for review."
---

Use the gh cli to put in a pull request for the committed changes. Write it for a reviewer with no context. If the repo has a PR template, use it. Otherwise, use this general template

```markdown
## Summary

<What changes and why, in 1-3 sentences. Lead with the problem or goal.>

## Changes

- <Notable change in behavior or design, not a file-by-file list>

## Why this approach

<Why this over the alternatives, and any known shortcomings. Omit if obvious.>

## Testing

<Commands run and their results, or "Not tested" and why.>

## Notes for reviewers

<Where to start, risks, breaking changes, and what feedback you want. Omit if none.>

Closes #<issue>
```

Only include `Closes` for a real issue that this PR fully resolves.

## Title

Use `<type>: <summary>`, unless the repo has its own convention. Write the summary as an order that makes sense on its own in the history.

- Bad: `fix: bug`, `feat: phase 1`
- Good: `fix: reject expired tokens on refresh`

## Steps

1. Check the state with `gh auth status`, `git status --short` and
   `git branch --show-current`. If there are uncommitted changes, tell me
   they won't be included. If I'm on the base branch, stop and ask.
2. Find the base with
   `gh repo view --json defaultBranchRef -q .defaultBranchRef.name`, unless I
   named one. Run `gh pr list --head <branch> --state open`. If a PR already
   exists, give me its link and ask before changing it.
3. Run `git fetch origin`, then read all of `git log origin/<base>..HEAD` and
   `git diff origin/<base>...HEAD` as the reviewer would. If you find debug
   code, stray files or secrets, stop and tell me before pushing.
4. Check the scope. If the PR mixes unrelated changes, or refactoring with
   behavior changes, suggest a split and ask before continuing. Do the same
   if it is too big to review in one sitting. Around 100 lines is comfortable
   and 1000 is usually too many, not counting generated files and deletions.
5. Write the title and body from the diff, not just the commit messages.
   Never claim a test that wasn't run.
6. Run `git push -u origin HEAD`, then
   `gh pr create --base <base> --title "<title>" --body-file <file>`.
   Add `--draft` if the work is unfinished.
7. Report the PR link, and anything I should follow up on.
