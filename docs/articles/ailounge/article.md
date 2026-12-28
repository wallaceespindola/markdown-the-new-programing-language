<!--
AI Lounge metadata (adapted from the July 2026 Markdown / spec-driven development articles)
Type: Article
Title: Markdown is the new programming language, minus the compiler
Spaces (max 4): AI Engineering, Agents, Vibe-coding
Tags: Spec-driven development, Markdown, Claude
Cover: banner.jpg (first image, 1600x900); second image: diagrams/missing-compiler.png
Live: https://ai.lounge.ai/p/markdown-is-the-new-programming-language-minus-the-compiler-dec-28-2026
Published: 2026-12-28
First published version of the idea: https://dev.to/wallaceespindola/markdown-the-new-programming-language-exploring-spec-driven-development-in-the-ai-era-2na2
-->

# Markdown is the new programming language, minus the compiler

**TL;DR:** Coding agents now act on Markdown files the way a machine acts on source code: rules, skills and specs change what gets built. What's missing is the compiler, so tests and review have to do that job.

Earlier this year I noticed I wasn't spending most of my time writing Java, Python or TypeScript anymore. I was writing Markdown: requirements, architecture decisions, acceptance criteria, plans. The code came afterwards, with an agent doing much of the typing.

I wrote about that in July and asked whether Markdown was becoming a programming language. My answer then was "not literally". I still think so, but the comparison holds up better than I expected, and the place where it breaks is the useful part for anyone building with agents.

## Look at what's in your repo

If you work with a coding agent, you probably have some of these already:

- **AGENTS.md or CLAUDE.md:** the rules the agent reads before it touches anything. The [AGENTS.md site](https://agents.md) says more than 60,000 open-source projects use the format.
- **Skills:** folders with a `SKILL.md` that teach the agent a repeatable job. My public [ai-agents repo](https://github.com/wallaceespindola/ai-agents) has more than 120 of them, nearly all plain Markdown.
- **Specs:** the requirements, design and task files that tools like [GitHub Spec Kit](https://github.com/github/spec-kit) and [Kiro](https://kiro.dev/docs/specs/) put in front of the code.

None of these files run. But change one line in them and the software that comes out is different. That's a fair working definition of source code.

It goes further than that. [Claude Code's docs](https://code.claude.com/docs/en/memory) describe imports between instruction files and rules scoped to certain paths. So we have modules and scope. We also have bugs: two rules that contradict each other, or a stale instruction nobody deleted, and the agent does something odd three steps later.

## A one-page program

Say you want an endpoint that exports invoices. The usual first prompt is "add a CSV export for invoices", followed by a string of corrections. Here's the same request as a small spec:

```markdown
# Invoice CSV export

## Goal
Finance downloads one month of invoices without asking a developer.

## Rules
- Only users with the FINANCE role can export.
- One calendar month per request, in UTC.
- Amounts keep two decimals and the ISO currency code.

## Out of scope
- PDF export, scheduled exports, email delivery.

## Acceptance criteria
- A user without the role gets 403 and no file.
- A month with no invoices returns the header row only.
- A customer name with a comma or a quote still parses as one field.
```

Two sections do most of the work. "Out of scope" stops the agent from being generous with features you didn't ask for. "Acceptance criteria" can be turned into tests almost line by line, and that matters more than it looks.

## The missing compiler

A compiler rejects a program it can't understand. An agent doesn't. Give it a vague spec and it fills the gap with a guess, then hands you code that looks finished.

It also isn't deterministic. Birgitta Böckeler tested three spec-driven tools for [an article on martinfowler.com](https://martinfowler.com/articles/exploring-gen-ai/sdd-3-tools.html) and got different code when she generated more than once from the same spec. She also saw an agent misread notes about existing classes and create duplicates of them.

So the checks a compiler would give you have to come from somewhere else: tests and human review, which either ship the code or send you back to `spec.md`. Here are both flows (the full diagram is at the end of the post):

```text
Classic:    source code -> compiler -> program
                 ^            |
                 +-- errors --+

Agent era:  spec.md -> agent (guesses if vague) -> code -> tests + review -> ship
               ^                                                 |
               +----------------- fix the spec ------------------+
```

![Two flows, one above the other. Classic: source code goes through a compiler that rejects errors, then becomes a program. Agent era: spec.md goes to an agent that guesses when the spec is vague, then code, then tests and human review, which either ship it or send a fix back to spec.md](diagrams/missing-compiler.png)

The arrow I care about is the one going back to the spec. When a test fails because the spec was unclear, fix the spec first and then the code. If you only patch the code, the next agent run starts from the same ambiguity.

## Where this doesn't pay off

Specs have a cost, and I wouldn't write one for everything.

- **Small bugs:** in the same article, one tool turned a small bug fix into four user stories with 16 acceptance criteria. A failing test and one sentence would do.
- **Prototypes:** if you're still finding out what you want, chat with the agent and throw the result away. Write the spec when you decide to keep it.
- **Long specs:** a pile of generated Markdown nobody reads is worse than no spec. If I can't review it in a few minutes, I'd cut it or split it.

And you still need people who can read the code. The spec says what should exist. Someone has to judge whether the thing that came out is safe, fast enough and maintainable.

## Try it on your next ticket

1. Write a one-page `spec.md` with a goal, rules, what's out of scope and acceptance criteria.
2. Ask the agent to list what's ambiguous before it writes any code, and answer in the file, not in the chat.
3. Have it write the tests from the acceptance criteria first, then review those tests yourself.
4. Commit the spec next to the code, in the same pull request.

Step 2 is the closest thing I know to a compile error for Markdown.

## Wrapping up

Markdown won't replace Java or Python, and it doesn't need to. It's becoming the layer where we state intent, and agents translate it downwards, a bit like compilers did for us before. The difference is that this translator guesses, so clear specs and good tests are worth more than clever prompts.

What's in your repo today: a rules file, skills, full specs, or still everything in the chat? And what do you use as the "compiler"? Let me know in the comments.

**Examples repository:** this invoice spec, a full specs folder, a rules file and a sample skill are in [github.com/wallaceespindola/markdown-the-new-programing-language](https://github.com/wallaceespindola/markdown-the-new-programing-language). My day-to-day skills and agents are in [github.com/wallaceespindola/ai-agents](https://github.com/wallaceespindola/ai-agents).

---

Need more tech insights?

Check out my [GitHub](https://github.com/wallaceespindola/), [LinkedIn](https://www.linkedin.com/in/wallaceespindola/), and [Speaker Deck](https://speakerdeck.com/wallacese).

Happy coding!

Wallace Espindola, Solution Architect
