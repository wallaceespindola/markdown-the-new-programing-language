<!--
HackerNoon metadata (adapted republish)
Status: submitted, not published. Repository link and banner updated in the submitted story on 2026-12-29
Title: Your AI Agent Doesn't Need a Better Prompt. It Needs a Spec.
Canonical (first published): https://medium.com/@wallaceespindola/markdown-is-becoming-the-language-of-software-engineering-in-the-ai-era-f727dbce788c
Original on HackerNoon: No
Category: Software Engineering
Tags: spec-driven development, ai coding, markdown, software engineering, software architecture, ai agents, developer productivity, documentation
Meta description: Follow-up prompts are missing context. Write the spec first, in version-controlled Markdown, and let the AI implement decisions you already made.
tldr: Most follow-up prompts to an AI coding agent add context that should have existed before it wrote a line. Spec-driven development puts that context in version-controlled Markdown files, and the spec, not the code, becomes the contract.
Featured image: banner.jpg (1400x600)
-->

# Your AI Agent Doesn't Need a Better Prompt. It Needs a Spec.

**TL;DR:** Most follow-up prompts to an AI coding agent add context that should have existed before it wrote a line. Spec-driven development puts that context in version-controlled Markdown files, and the spec, not the code, becomes the contract.

Count the follow-up prompts in your last AI coding session. Not the first one, the ones after it. "Use JWT." "No sessions." "Add tests too." Each one is a decision you had already made in your head and forgot to write down. The agent didn't get it wrong. It guessed, because you gave it nothing else to go on.

When I started using AI coding assistants I expected the big change to be speed. It wasn't. What changed was where the quality came from: the output depended far more on the quality of the **specification** than on how clever the prompt was.

That led me to a question I keep coming back to:

> ***What if code is no longer the primary artifact of software engineering?***

As AI gets better at turning intent into implementation, the most valuable file in a repository may not be source code anymore. It may be the spec.

That idea sits at the heart of **Spec-Driven Development (SDD)**, a way of working that is gaining ground through GitHub Spec Kit, Kiro and other AI-first engineering workflows. The tools differ, but they point the same way:

**Software starts with intent, not implementation.**

## We've always treated code as the source of truth

For decades, software engineering has followed a familiar path. Business requirements become technical designs. Designs become code. Code goes to production. Documentation tries to catch up.

Eventually the implementation is the only artifact anyone fully trusts.

Every experienced developer has met the outdated architecture diagram, the obsolete requirements document, the onboarding guide that no longer describes how the system works. The repository becomes the documentation. The code becomes the specification.

That model worked because humans did the translation from requirements to implementation. AI changes that assumption.

## AI doesn't need better prompts. It needs better specifications.

One of the most common patterns in AI-assisted development looks like this:

> *"Build me an authentication system."*

The AI produces a solution. Then the conversation continues:

*"Actually, it needs OAuth."*

*"Support multi-tenancy."*

*"Use JWT."*

*"It should be event-driven."*

*"Don't use sessions."*

*"Generate integration tests too."*

The AI isn't making mistakes. It's filling gaps. Every follow-up prompt carries context that should have existed before implementation began.

The problem isn't prompt engineering. The problem is missing specifications.

## From prompt engineering to specification engineering

Now replace that conversation with a structured specification. Instead of describing the solution one correction at a time, you define:

- business objectives
- user roles
- domain entities
- business rules
- security requirements
- performance expectations
- API contracts
- acceptance criteria
- edge cases

The implementation becomes almost mechanical. The AI is no longer guessing what you meant; it's implementing what you already decided. That small difference changes the whole relationship between the engineer and the tool.

## Why Markdown?

The obvious next question: why do so many spec-driven approaches center on Markdown?

Because Markdown has the properties you want in an interface between humans and AI. It is:

- readable
- version controlled
- reviewable
- diff-friendly
- simple enough for product teams
- structured enough for AI agents

A typical specification folder might look like this:

```text
/specs
├── constitution.md
├── product-spec.md
├── domain-model.md
├── api-spec.md
├── security.md
├── ux-spec.md
├── acceptance-tests.md
├── implementation-plan.md
└── tasks.md
```

None of these files execute. Together, they describe almost everything needed to build the application.

That's why I sometimes call Markdown **the new language of software engineering**. Not because it replaces programming languages, but because it is becoming the language humans use to tell AI what the software should do.

## The specification becomes the control plane

The biggest shift is this: the specification no longer exists to support development. Development exists to satisfy the specification.

Instead of documentation written after the fact, the implementation becomes one output of a specification that keeps evolving. The workflow starts to look like this:

![Spec-driven loop: a business idea becomes a structured Markdown specification in /specs, then planning, implementation tasks, AI code generation, automated validation and human review produce an updated specification that loops back as the contract](diagrams/spec-loop.png)

Notice what never moves: the specification stays at the center of the loop.

## Engineering becomes more human, not less

There's an understandable fear that AI shrinks the role of software engineers. I think the opposite is happening.

The repetitive mechanics of implementation get easier to automate. The hard parts get more valuable: understanding the domain, designing systems, balancing trade-offs, defining constraints, making architectural decisions, reviewing quality and communicating intent.

AI raises the value of the skills that always separated exceptional engineers from merely productive ones.

## Code doesn't disappear

Programming languages aren't going anywhere. Java, Go, Rust, Python, TypeScript, C# and the rest remain essential. Performance still matters. Algorithms still matter. Infrastructure still matters.

But source code may become one artifact among several instead of the single most important one. The most valuable knowledge in a repository may slowly move from `/src` to `/specs`.

## A thought experiment

Imagine starting a new project five years from now. Instead of creating:

```text
main.py
```

or

```text
App.java
```

you create:

```text
product-spec.md
```

Every AI agent reads it. Every engineer reviews it. Every test validates it. Every feature references it. The implementation changes; the specification remains the living contract.

That future doesn't feel hypothetical anymore. Plenty of teams are already moving that way.

## Try it on your next ticket

I don't think Markdown is becoming a programming language in the traditional sense. I do think it is becoming the medium where humans state intent and AI turns that intent into software.

You can test this on your next ticket without adopting any framework. Before you open the chat, write a one-page `spec.md`: goal, rules, constraints, acceptance criteria, the edge cases you already know. Hand that to the agent instead of a one-line prompt, then count the follow-ups again. If the number drops, you've just found out where your time was going. The skill worth building over the next few years isn't typing code faster. It's writing specs an agent can't misread.

**Examples repository:** the spec folder, the single-file PRD, `AGENTS.md` and the other Markdown examples behind this article are in [github.com/wallaceespindola/markdown-the-new-programing-language](https://github.com/wallaceespindola/markdown-the-new-programing-language).

## References

- Martin Fowler, *Exploring GenAI: Spec-Driven Development*: [https://martinfowler.com/articles/exploring-gen-ai/sdd-3-tools.html](https://martinfowler.com/articles/exploring-gen-ai/sdd-3-tools.html)
- GitHub Spec Kit: [https://github.com/github/spec-kit](https://github.com/github/spec-kit)
- Spec Kit documentation: [https://github.com/github/spec-kit/blob/main/spec-driven.md](https://github.com/github/spec-kit/blob/main/spec-driven.md)
- Kiro documentation: [https://kiro.dev/docs/specs/](https://kiro.dev/docs/specs/)
- Heeki Park, *Using Spec-Driven Development with Claude Code*: [https://medium.com/@heekipark](https://medium.com/@heekipark)
- CJ Roth, *Building an Elite Engineering Culture*: [https://www.cjroth.com/blog/2026-02-18-building-an-elite-engineering-culture](https://www.cjroth.com/blog/2026-02-18-building-an-elite-engineering-culture)

---

Need more tech insights?<br>
Check out my GitHub, LinkedIn, and Speaker Deck.<br>
Happy coding!

Wallace Espindola, Solution Architect<br>
GitHub: [https://github.com/wallaceespindola/](https://github.com/wallaceespindola/)<br>
LinkedIn: [https://www.linkedin.com/in/wallaceespindola/](https://www.linkedin.com/in/wallaceespindola/)<br>
Speaker Deck: [https://speakerdeck.com/wallacese](https://speakerdeck.com/wallacese)
