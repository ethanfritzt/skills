---
name: show-diagram
description: "Draw a diagram of a system, a change's impact on it, or a feature's lifecycle. Use when planning system architecture or a complex change, or when the user asks to see how something works or fits together."
---

Show me a diagram of what we are planning or discussing. Do not edit any project
files.

Read the code first and trace the real calls, data and config. Base the diagram
on what you find, not on file names or memory. For a system that doesn't exist
yet, use the plan and say so.

Pick the view that answers the question:

| Question | View |
| --- | --- |
| How does the system work? | Components, and what passes between them |
| What does this change affect? | The same components, marked new, changed or removed |
| What happens to a feature or request over time? | Sequence of steps between components |
| What states can something be in? | States, and what triggers each move |

Use one diagram by default. Add a second only if it answers a different
question.

## Draw it

- Keep to about 12 boxes. Group or leave out anything that doesn't help answer
  the question, and say what you left out.
- Use the names from the code, so I can search for them.
- Label every arrow with what it carries or does, such as `POST /orders` or
  `order.created`. Point it in the direction of the call or data.
- For a change, mark each affected box `[new]`, `[changed]` or `[removed]` in
  its text, not by color alone. Include unchanged neighbors that depend on them.
- For a lifecycle, include the main failure paths and where it ends.
- Mark anything you couldn't confirm with `?`.

Render it as an image or preview if a tool here can show one. Use Mermaid if the
chat is known to render it. Otherwise, draw it as plain text in a code block:

```
Web app ── POST /orders ──> Orders API [changed] ── insert ──> orders table
                                 │
                                 └── order.created ──> Email worker [new]
```

## Explain it

Above the diagram, say in one sentence what it shows. Below it, add:

- **Walkthrough:** the main path in a few short steps, with `path/to/file.ts:42`
  for the parts that exist.
- **Impact:** for a change, what could break, and any migration or rollout order.
- **Open questions:** anything marked `?`, and decisions still to make.

Leave out any that are empty. If the plan changes later, redraw the diagram.
