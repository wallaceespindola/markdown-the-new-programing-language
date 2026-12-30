---
marp: true
theme: default
paginate: true
size: 16:9
footer: 'Markdown Is the New Programming Language'
style: |
  @import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&family=JetBrains+Mono:wght@400;500&display=swap');
  :root {
    --ink: #0b1530; --text: #1e293b; --muted: #64748b; --line: #e2e8f0;
    --teal: #14b8a6; --teal-dark: #0f766e; --teal-soft: #ecfdf9; --indigo: #6366f1;
  }
  section {
    font-family: 'Inter', 'Helvetica Neue', Arial, sans-serif;
    font-size: 26px; line-height: 1.5; color: var(--text);
    padding: 64px 80px 70px;
    background:
      radial-gradient(circle at 100% 0%, rgba(20, 184, 166, 0.10), transparent 32%),
      radial-gradient(circle at 0% 100%, rgba(99, 102, 241, 0.08), transparent 30%),
      #f8fafc;
    justify-content: flex-start;
  }
  h1 {
    position: relative; font-size: 44px; font-weight: 800; letter-spacing: -0.02em;
    color: var(--ink); margin: 0 0 26px; padding-top: 22px;
  }
  h1::before {
    content: ''; position: absolute; top: 0; left: 0; width: 72px; height: 6px; border-radius: 3px;
    background: linear-gradient(90deg, var(--teal), var(--indigo));
  }
  h2 { color: var(--ink); }
  strong { color: var(--teal-dark); font-weight: 700; }
  a { color: var(--teal-dark); text-decoration: none; }
  ul { list-style: none; padding-left: 0; margin: 0 0 18px; }
  ul > li { position: relative; padding-left: 34px; margin: 10px 0; }
  ul > li::before {
    content: ''; position: absolute; left: 4px; top: 0.55em; width: 12px; height: 12px; border-radius: 3px;
    background: linear-gradient(135deg, var(--teal), var(--indigo));
  }
  ol { list-style: none; counter-reset: step; padding-left: 0; margin: 0; }
  ol > li { counter-increment: step; position: relative; padding-left: 52px; margin: 9px 0; font-size: 24px; }
  ol > li::before {
    content: counter(step); position: absolute; left: 0; top: 2px; width: 34px; height: 34px; border-radius: 50%;
    background: var(--ink); color: #fff; font-size: 17px; font-weight: 700; text-align: center; line-height: 34px;
  }
  ul + p, ol + p, table + p {
    margin-top: 18px; padding: 16px 24px; border-left: 6px solid var(--teal); border-radius: 0 14px 14px 0;
    background: var(--teal-soft); color: var(--ink); font-weight: 500;
  }
  code {
    font-family: 'JetBrains Mono', Menlo, Consolas, monospace; font-size: 0.86em; font-variant-ligatures: none;
    background: #e6f7f4; color: var(--teal-dark); padding: 2px 8px; border-radius: 6px;
  }
  pre {
    background: #0f172a; border-radius: 16px; padding: 18px 26px; margin: 0;
    box-shadow: 0 18px 40px -18px rgba(15, 23, 42, 0.55); font-size: 0.62em; line-height: 1.42;
  }
  pre code { background: none; color: #e2e8f0; padding: 0; font-size: 1em; }
  pre + p { margin-top: 10px; font-size: 18px; color: var(--muted); }
  pre + p code { background: none; color: var(--muted); padding: 0; }
  .hljs-keyword, .hljs-built_in { color: #c4b5fd; }
  .hljs-title, .hljs-title.function_ { color: #5eead4; }
  .hljs-string { color: #fcd34d; }
  .hljs-comment { color: #94a3b8; font-style: italic; }
  .hljs-type, .hljs-class { color: #7dd3fc; }
  .hljs-literal, .hljs-number { color: #fda4af; }
  .hljs-variable, .hljs-params { color: #bae6fd; }
  .hljs-section { color: #5eead4; font-weight: 700; }
  .hljs-strong { color: #fcd34d; }
  .hljs-code, .hljs-bullet { color: #bae6fd; }
  table {
    display: table; border-collapse: separate; border-spacing: 0; width: 100%; font-size: 19px;
    border-radius: 14px; overflow: hidden; box-shadow: 0 10px 30px -18px rgba(15, 23, 42, 0.45);
  }
  th { background: var(--ink); color: #fff; font-weight: 600; text-align: left; padding: 7px 20px; border: none; }
  td { background: #fff; padding: 5px 20px; border: none; border-bottom: 1px solid var(--line); }
  tr:nth-child(even) td { background: #f1f5f9; }
  td:first-child { font-weight: 600; color: var(--ink); }
  footer { left: 80px; bottom: 26px; font-size: 15px; color: var(--muted); letter-spacing: 0.04em; }
  section::after {
    right: 64px; bottom: 22px; font-size: 15px; font-weight: 600; color: #fff;
    background: var(--ink); border-radius: 999px; padding: 4px 14px;
  }
  section.diagram p { text-align: center; }
  section.diagram img {
    background: #fff; border-radius: 18px; padding: 18px;
    box-shadow: 0 18px 40px -20px rgba(15, 23, 42, 0.45);
  }
  section.diagram p:last-child:not(:has(img)) {
    margin-top: 22px; font-size: 24px; color: var(--ink);
  }
  section.lead {
    justify-content: center; padding: 80px 110px;
    color: #e2e8f0;
    background:
      radial-gradient(circle at 85% 15%, rgba(45, 212, 191, 0.35), transparent 40%),
      radial-gradient(circle at 5% 95%, rgba(99, 102, 241, 0.45), transparent 45%),
      linear-gradient(135deg, #0b1530 0%, #111c44 60%, #1e1b4b 100%);
  }
  section.lead h1 {
    font-size: 76px; line-height: 1.08; margin-bottom: 18px; padding-top: 30px;
    color: #ffffff;
  }
  section.lead h1::before { width: 96px; height: 8px; border-radius: 4px; }
  section.lead h2 { color: #cbd5e1; font-size: 34px; font-weight: 500; margin: 0 0 46px; }
  section.lead p { color: #cbd5e1; font-size: 23px; margin: 4px 0; }
  section.lead strong { color: #fff; }
  section.lead a { color: #5eead4; }
---

<!-- _class: lead -->
<!-- _footer: '' -->
<!-- _paginate: false -->

# Markdown Is the New Programming Language

## Spec-driven development with coding agents

**Wallace Espindola**
Solution Architect

<wallace.espindola@gmail.com>
linkedin.com/in/wallaceespindola | github.com/wallaceespindola

<!--
Hi, I'm Wallace, a solution architect. The title is a claim I don't take literally, and by the end you'll know where it holds and where it breaks.
The part where it breaks is the useful one, because that's where your team's work moves to.
Every example I show is a Markdown file in a public repo. The link is on the last slide.
-->

---

# What I write most is no longer code

- Requirements, architecture decisions, acceptance criteria, plans
- The code comes **afterwards**, with an agent doing much of the typing
- The same ticket now starts with a file, not with a class

If a text file decides what gets built, how close is it to source code?

<!--
Earlier this year I noticed that most of my time wasn't going into Java, Python or TypeScript anymore. It was going into Markdown.
So I asked the obvious question: is Markdown becoming a programming language? My answer is still "not literally". But the comparison holds up better than I expected.
-->

---

# A chat is a spec, written in the wrong order

You ask: "Build me a user authentication system." Then:

- "Actually, I wanted JWT."
- "It also needs OAuth."
- "And multi-tenancy..."
- "Don't use sessions."
- "Generate integration tests too."

Every correction was a decision someone had already made and not written down.

<!--
This is the usual way to work with an agent. One line, then a string of corrections.
Look at the corrections. None of them is new information. You knew it at the start. The agent just couldn't.
And when the session ends, those decisions are gone. The next session starts from zero.
-->

---

# Markdown files that change the software

| File | What it does | In a programming language |
|---|---|---|
| `AGENTS.md` | Rules the agent reads first | Main module |
| `@AGENTS.md` in `CLAUDE.md` | Pulls in shared rules | Import |
| Rule with `paths` | Applies to matching files only | Scope |
| `SKILL.md` | Teaches one repeatable job | Function |
| `spec.md` | Says what should exist | Program |

None of these files run. Change one line and the software that comes out is different.

<!--
If you already work with a coding agent, you probably have some of these.
AGENTS.md is an open format that many agents read. CLAUDE.md is the one for Claude Code, and it can import other files. Rules can be limited to certain paths. A skill is a folder with instructions for one job.
So we have modules, imports, scope and functions. That's a fair working definition of source code.
-->

---

<!-- _class: diagram -->

# Your repo, read as a program

![w:940](diagrams/repo-as-program.png)

<!--
Read it from left to right. The shared rules load at the start. Path rules load when the agent touches matching files. Skills load when the task matches.
The spec is what you want built now, and the tests come from its acceptance criteria.
It also has bugs like a program: two rules that contradict each other, or an old instruction nobody deleted.
-->

---

# A rules file: short, and it says no

Trimmed from `examples/agent-files/AGENTS.md`:

```markdown
## Rules

- Read the spec in `specs/` before changing behaviour.
  If the spec is unclear, list your questions and stop.
- Change the spec and the code in the same pull request.
- Money is `BigDecimal` with a currency code. Never `double`.
- Don't add a dependency without asking.

## Never

- Edit a migration that is already on `main`. Add a new one.
- Weaken or delete a test to make the build pass.
```

The most useful line is "list your questions and stop".

<!--
This is a sample rules file for a small invoice service. It's short on purpose. A long one gets ignored, by people and by agents.
The line I'd keep if I could keep only one is "if the spec is unclear, list your questions and stop". Without it, the agent fills the gap with a guess and carries on.
-->

---

# A one-page program

From `examples/invoice-csv-export/spec.md`, trimmed:

```markdown
## Goal
Finance downloads one month of invoices without asking a developer.

## Rules
- Only users with the FINANCE role can export.
- One calendar month per request, in UTC.

## Out of scope
- PDF export, scheduled exports, email delivery.

## Acceptance criteria
- A user without the role gets 403 and no file.
- A month with no invoices returns the header row only.
- A customer name with a comma or a quote still parses as one field.
```

**Out of scope** and **acceptance criteria** do most of the work.

<!--
Compare this with "add a CSV export for invoices".
Out of scope stops the agent from being generous with features you didn't ask for.
Acceptance criteria turn into tests almost line by line. That matters a lot in a minute.
-->

---

<!-- _class: diagram -->

# The missing compiler

![w:1060](diagrams/missing-compiler.png)

<!--
Here's where the comparison breaks. A compiler rejects a program it can't understand. An agent doesn't. Give it a vague spec and it guesses, then hands you code that looks finished.
So the checks have to come from somewhere else: tests and human review.
The arrow I care about is the long one, back to the spec. If a test fails because the spec was unclear, fix the spec first. If you only patch the code, the next run starts from the same ambiguity.
-->

---

# Same spec, different code

- An agent is **not deterministic**: run it twice, get two versions
- Birgitta Böckeler saw it with three spec-driven tools, on martinfowler.com
- She also saw an agent misread notes and **duplicate existing classes**
- A better spec narrows the result, it doesn't fix it in place

So don't review the spec only. Test what came out.

<!--
This isn't only my impression. Birgitta Böckeler tried three spec-driven tools and wrote it up on martinfowler.com. She generated more than once from the same spec and got different code.
That's the honest limit of the metaphor. The spec is closer to a contract than to source code you compile.
-->

---

# The nearest thing to a compile error

The agent asks, you answer **in the file**. From `spec-clarified.md`:

```markdown
## Clarifications

- **Which date puts an invoice in a month?** The issue date.
- **Are drafts and cancelled invoices included?** Drafts no.
  Cancelled ones yes, with `CANCELLED` in the status column.
- **Encoding and separator?** UTF-8, comma, quoting as in RFC 4180.
- **What happens with a very large month?** Stream the file.
```

Answer in the chat and the next session asks again, or worse, guesses.

<!--
Before any code, ask the agent what's ambiguous. These are the kind of questions you get for the invoice export, and they're good ones.
"Which date puts an invoice in a month" is a question a finance person would argue about for ten minutes. Much better to have that now than after the export is live.
The answers go in the file, so they survive the session.
-->

---

<!-- _class: diagram -->

# The loop

![w:1100](diagrams/spec-loop.png)

<!--
Five steps. Write one page. Ask for the gaps. Write the tests. Build. Check the diff against the spec.
There are two ways back, and both end in the same file. The spec stays the place where decisions live.
You review the tests yourself in step three. They're your compiler, so that's not the part to delegate without looking.
-->

---

# Four prompts, the same for every feature

1. "Read spec.md. List what is **ambiguous or missing**. Don't write code."
2. "Write one **failing test** per acceptance criterion."
3. "Implement until the tests pass. **Don't change the tests.** If the spec doesn't answer something, stop and ask."
4. "Compare the diff with spec.md. List what the spec **doesn't ask for**, and what the diff doesn't cover."

The spec carries the content, so the prompts can stay boring.

<!--
These are shortened from templates/prompts.md in the repo.
Notice that nothing in them is about invoices or authentication. The feature is in the spec. That's what I mean by moving from prompt engineering to writing specifications.
Prompt four is the one people skip. It finds the extra feature nobody ordered.
-->

---

# One page, one PRD or a folder

| Size of the work | Write |
|---|---|
| Small bug | A failing test and one sentence |
| Normal ticket | One-page `spec.md` |
| One service or a first release | One PRD |
| A system with several people or agents | A `specs/` folder |

If nobody can review it in a few minutes, cut it or split it.

<!--
Match the document to the work. The repo has an example of each size: an invoice export, a billing API, a CRM cut down to a first release, and an auth service with a full specs folder.
A pile of generated Markdown nobody reads is worse than no spec.
-->

---

# Record what you rejected

From `examples/adr`, the two sections an agent can't read in the code:

```markdown
# ADR-0003: Keep exchange rates in PostgreSQL, no cache server

## Rejected
- Redis: one more service to run, secure and monitor,
  for data that changes once a day.

## Revisit when
- Rates change more than once a day.
- The rate lookup shows up as a slow step in the request traces.
```

Add one line per decision to `AGENTS.md`, or the agent won't look there.

<!--
Code shows the option that won. It never shows the ones that lost. So the agent keeps proposing Redis, politely, in every new session.
An architecture decision record with a Rejected section fixes that. "Revisit when" keeps it from becoming a wall.
And the index line in AGENTS.md matters. An agent doesn't open a folder just because it exists.
-->

---

# Where it doesn't pay off

- **Small bugs:** one tool turned a small fix into 4 user stories and 16 acceptance criteria
- **Prototypes:** still finding out what you want? Chat, and throw it away
- **Long specs:** more text means more to contradict
- **Teams that stop reading code:** the spec says what should exist, someone still judges what came out

Specs have a cost. Spend it where a wrong guess is expensive.

<!--
The first one is from the same article by Birgitta Böckeler. A failing test and one sentence would have done the job.
And you still need people who can read the code. Security, performance, maintainability: none of that is proven because the spec was nice.
-->

---

# What changes for engineers

- Less typing, more **deciding**: scope, rules, edge cases
- Reviews start **before** the code, on one page
- Tests become the part you **read most carefully**
- The reason behind a change sits in Git, next to the change

Java and Python stay. The layer where we state intent moves up.

<!--
Markdown won't replace Java or Python and it doesn't need to.
What moves is where we state the intent. We did that with higher-level languages before. The difference is that this translator guesses, so clear specs and good tests are worth more than clever prompts.
-->

---

# Try it on your next ticket

1. Write a one-page `spec.md`: goal, rules, out of scope, acceptance criteria
2. Ask the agent **what's ambiguous** before it writes any code
3. Answer in the file, not in the chat
4. Have it write the tests first, and review them yourself
5. Commit spec, tests and code in the **same pull request**

One ticket is enough to see if it helps you.

<!--
You don't need a new tool or a new process to test this. There's a blank spec and the prompts in the templates folder.
Pick a normal ticket, not the biggest one and not a typo.
-->

---

<!-- _class: lead -->
<!-- _footer: '' -->

# What do you use as the compiler?

## Tests, review, or hope?

<!--
That's my question for you. If an agent is writing part of your code, what stops a wrong guess from reaching production?
I'd like to hear how your team does it.
-->

---

<!-- _class: lead -->
<!-- _footer: '' -->
<!-- _paginate: false -->

# Thank you

## Specs, agent files, templates and slides

[github.com/wallaceespindola/markdown-the-new-programing-language](https://github.com/wallaceespindola/markdown-the-new-programing-language)

**Wallace Espindola**, Solution Architect
linkedin.com/in/wallaceespindola | speakerdeck.com/wallacese

<!--
Everything from this talk is in that repo, ready to copy. If it saves you a few follow-up prompts, a star helps others find it. Thank you.
-->
