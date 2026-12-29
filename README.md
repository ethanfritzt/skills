# skills

My personal AI skills, shaped around my workflow.

I had copies of these skills for different agents and machines, and I wanted
them in one repo. I liked how Matt Pocock structured his skills, so this repo
uses a similar layout.

I went through my T3/pi sessions to find the patterns in my development
workflows. Then I refined the prompts and workflows so I can prompt less.

## Setup

Run `scripts/link-skills.sh` to symlink every skill into `~/.claude/skills` and
`~/.agents/skills`.

## In progress

Still being refined.

- **bstorm:** test whether an idea would solve a problem, and compare alternatives
- **cap:** commit changes with a typed message
- **clean-code:** list dead, unused and duplicate code for removal
- **code-review:** review a branch, PR, commit, uncommitted changes or codebase
- **interview-me:** clarify a task by asking one small question at a time
- **show-diagram:** draw a diagram of a system, a change's impact on it, or a feature's lifecycle
- **show-diff:** show proposed code changes as a diff without applying them
- **to-pr:** open a pull request with the gh CLI
- **wait-what:** re-explain a confusing reply in five steps

## Credits

- [Matt Pocock's skills](https://github.com/mattpocock/skills): the category
  folders, including `in-progress/`, and a benchmark for refining these skills.

## References

**Skills**

- [obra/superpowers](https://github.com/obra/superpowers)
- [steipete/agent-scripts](https://github.com/steipete/agent-scripts)
- [Agent Skills specification](https://agentskills.io/specification)
- [Anthropic's skill best practices](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices)

**Explanations (`wait-what`)**

- [I want to learn how to explain things to others so they can understand well](https://www.reddit.com/r/IWantToLearn/comments/fhlmzl/i_want_to_learn_how_to_explain_things_to_others/), r/IWantToLearn: the 3P system

**Pull requests (`to-pr`)**

- [How to Make Your Code Reviewer Fall in Love with You](https://mtlynch.io/code-review-love/), Michael Lynch
- [Writing good CL descriptions](https://google.github.io/eng-practices/review/developer/cl-descriptions.html), Google
- [Small CLs](https://google.github.io/eng-practices/review/developer/small-cls.html), Google
- [How to write the perfect pull request](https://github.blog/2015-01-21-how-to-write-the-perfect-pull-request/), GitHub
- [The (written) unwritten guide to pull requests](https://www.atlassian.com/blog/git/written-unwritten-guide-pull-requests), Atlassian
- [How to Write a Git Commit Message](https://cbea.ms/git-commit/), Chris Beams
- [`gh pr create` manual](https://cli.github.com/manual/gh_pr_create)

## License

[0BSD](LICENSE)
