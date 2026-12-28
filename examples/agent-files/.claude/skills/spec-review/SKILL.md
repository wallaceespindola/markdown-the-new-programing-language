---
name: spec-review
description: Reviews a Markdown spec for gaps before any code is written. Use when the user asks to check, review or clarify a spec, PRD or ticket, or before implementing one.
---

# Spec review

Find what an implementer would have to guess. Don't write code and don't answer the questions yourself.

1. Read the spec and any file it links to.
2. Check that it has a goal, rules, an out-of-scope section and acceptance criteria. Report what is missing.
3. For each rule, ask what happens with empty input, the largest input, a caller without permission and two callers at once. Note only the cases the spec doesn't cover.
4. For each acceptance criterion, check that a test could fail on it. "Fast" and "user-friendly" can't fail.
5. Look for two statements that can't both be true, in the spec or against `AGENTS.md`.

Answer with a numbered list of at most ten questions, the most expensive to get wrong first:

`1. [section] Question. Default if nobody answers: ...`

If there is nothing to ask, say the spec is ready and stop. After the user answers, write the answers into the spec under `## Clarifications`.
