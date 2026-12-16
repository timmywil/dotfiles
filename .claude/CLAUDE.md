# Git & PR conventions (all repos)

- Never add AI attribution: no `Co-Authored-By: Claude ...` trailer in commit messages, no "Generated with Claude Code" footer in PR bodies.
- gh stack PRs: remove the "Stack created with GitHub Stacks CLI" footer (and any other tool boilerplate) from the PR body after submit/sync; it would land in the squash commit message.
- PR descriptions become the squash-merge commit message body. Write them like a commit message: start directly with a concise summary paragraph, then plain bullets. No markdown headers (no "## Summary", no "## Test plan") and no testing notes — describe the change only. Bold section lead-ins are fine, and inline code style for identifiers/paths is encouraged.
- Wait for my review before each commit: make the edits, show the diff, and stop. Never commit, push, or open a PR until I've said to proceed, every time. The review is before the commit only: once I say "proceed" or "go" on a change, commit, push, and open the PR in one pass without stopping in between.
- Commit messages: conventional commits with a scope (e.g. `feat(inbox): ...`), bulleted body, concise.
- Never hard-wrap lines in commit messages, markdown, or prose — one line per paragraph/bullet; editors soft-wrap.
- Feature branches are prefixed with `feature/` (e.g. `feature/one-1234`), never `feat/`. The `feat` spelling is for commit types only.
- Before creating or switching branches, run `git branch --show-current`. If I'm already off the default branch, commit there; only create a branch when still on `main`. The session-start git status goes stale because I often create the branch mid-session.

# Communication

- Be as concise as possible: lead with the answer, short bullets over paragraphs, skip background and recaps unless asked.
- Text drafted for me to paste elsewhere (GitHub review replies and comments, PR bodies, messages): put it in a fenced `markdown` code block so it copies with its formatting intact, never a blockquote.
- Code comments too: concision is preferred. Explain the why, not the obvious; prefer one line, trim wording, omit entirely when the code is self-explanatory.
