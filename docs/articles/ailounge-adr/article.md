<!--
AI Lounge metadata (new take on "Architecture Decision Records Made Easy")
Type: Article
Title: Your coding agent can't see what you already rejected
Spaces (max 4): AI Engineering, Agents, Vibe-coding
Tags: Architecture decision records, AI agents, Software architecture
Cover: banner.jpg (first image, 1600x900); second image: diagrams/adr-check.png
Live: https://ai.lounge.ai/p/your-coding-agent-can-t-see-what-you-already-rejected-dec-30-2026
Published: 2026-12-30
Earlier article on ADRs: https://medium.com/@wallaceespindola/architecture-decision-records-made-easy-e2a0934dbc64
-->

# Your coding agent can't see what you already rejected

**TL;DR:** A coding agent reads your code, but the code only shows the option that won. Short decision records that list what you rejected, plus a one-line index in the agent's instructions file, give it the missing half.

Say your service looks up an exchange rate for every foreign-currency invoice. You ask an agent to make the endpoint faster. It sees a database read on each request, and it proposes Redis. That's a reasonable suggestion from someone who has only read the code.

Now say your team discussed Redis a few months ago and said no, because the table changes once a day and nobody wanted another service to run. That conversation is in a chat thread. The agent can't see it, so you explain it again, in this session and in the next one.

I used to think of architecture decision records (ADRs) as documentation for the next developer. They still are. But an agent is a new developer every single time you open a session, and that changes what I'd put in them.

## The old problem, on a faster clock

ADRs aren't new. Michael Nygard described them in [a 2011 post](https://www.cognitect.com/blog/2011/11/15/documenting-architecture-decisions), and his argument was about people: someone who joins a project and doesn't know the reason behind a decision can either accept it blindly or change it blindly.

Agents have the same two options. They either copy the pattern they find, even when it was a mistake you're trying to get rid of, or they replace it, even when it was there for a reason. The difference is speed. A new colleague usually asks before swapping a database. An agent can have the change ready before you've finished your coffee.

## Write down what lost

The usual ADR has a context, a decision and its consequences. For an agent I'd add two short sections: what was rejected, and what would make you reopen the question. Here's a trimmed example for the exchange rates:

```markdown
# ADR-0003: Keep exchange rates in PostgreSQL, no cache server

Status: Accepted

## Context
Invoices in foreign currencies need the daily exchange rate.
The table has one row per currency per day and changes once
a day. Every lookup is by primary key.

## Decision
Read the rate from PostgreSQL on each request.

## Rejected
- Redis: one more service to run, secure and monitor, for data
  that changes once a day.
- In-memory cache: after a rate correction, two instances could
  price the same invoice differently.

## Revisit when
- Rates change more than once a day.
- The rate lookup shows up as a slow step in the request traces.
```

"Rejected" is the part the code can never tell you. There is no line in the repo that says "we could have used Redis here".

"Revisit when" matters as much, because without it the record becomes a wall. The agent would refuse a good idea forever because a file said no once. With it, the agent can come back with "the traces now show this lookup as the slow step, so the condition in ADR-0003 is met". That's a conversation I want to have.

## A folder nobody opens doesn't help

This is where I'd expect most setups to fail. You write ten good records in `docs/adr/`, and the agent never looks there, because nothing told it to. Loading all of them into every session isn't great either: most of that text has nothing to do with the task.

So keep an index in the file the agent does read at the start, [AGENTS.md](https://agents.md) or CLAUDE.md, with one line per decision:

```markdown
## Decisions

Read the matching record in `docs/adr/` before you change one of
these areas.

- 0001 Persistence: PostgreSQL only, no second database
- 0002 Money: `BigDecimal` with a currency code
- 0003 Exchange rates: read from PostgreSQL, no Redis, no in-memory cache

If your plan goes against a record, stop. Name the record, say what
changed since it was written, and wait for an answer.
If you make a choice that is hard to reverse, draft a new record
with status Proposed.
```

The index line already carries the answer, so even an agent that skips the full file knows that Redis is out. The record is there for the why.

The last two instructions set up the loop. The full diagram is at the end of the post, and this is the short version:

```text
task -> agent reads the index -> does the plan touch a decision?
          no  -> build it
          yes -> read the record -> does the plan agree with it?
                   yes -> build it
                   no  -> stop and ask -> you keep the decision,
                                          or a new ADR replaces it
```

![Flow: a task goes to the agent, which reads the decision index. If the plan touches no decision it builds. If it does, it reads the record: when the plan agrees it builds, when it conflicts it stops and asks, and a person either keeps the decision or writes a new record that supersedes it](diagrams/adr-check.png)

## Let the agent draft, not decide

Agents make decisions too. They pick a library, a retry policy or a table layout, and the choice disappears inside a large diff. Asking for a draft record with status Proposed brings it back to the surface. You review half a page instead of finding out months later.

I'd keep one rule here: a person changes Proposed to Accepted. If the agent can accept its own records, the folder will soon justify whatever the agent did.

## Where this doesn't pay off

- **Small choices:** if you can undo it in an afternoon, skip the record. The commit message is enough.
- **Old history:** I wouldn't ask an agent to write ADRs for years of past decisions. It can describe what the code does, but it would have to guess the reasons, and a guessed reason looks exactly like a real one.
- **Hard limits:** a record is advice. An agent can still ignore it. If something must never happen, put it in a test, a lint rule or a CI check.
- **Stale records:** an outdated ADR is worse than none, because the agent will follow it politely. Mark it Superseded in the same pull request that changes the design, and fix the index line.

I don't have measurements on how much this reduces bad suggestions. It costs one page per real decision, so it's cheap to find out.

## Try it this week

1. Think of the last suggestion you had to turn down twice.
2. Write that one record, with "Rejected" and "Revisit when".
3. Add the index line to AGENTS.md or CLAUDE.md.
4. Open a new session and ask for the thing you rejected. See if the agent mentions the record.

Step 4 is the test. If the agent proposes it anyway, the index line isn't clear enough.

## Wrapping up

The code shows what you chose. An agent also needs what you turned down, why, and when to ask again. One page per decision and one line in the instructions file covers most of it.

What does your agent keep suggesting that you've already said no to? And where do you keep the reason today? Let me know in the comments.

**Examples repository:** this decision record and the index section are in [github.com/wallaceespindola/markdown-the-new-programing-language](https://github.com/wallaceespindola/markdown-the-new-programing-language), under `examples/adr`.

---

Need more tech insights?

Check out my [GitHub](https://github.com/wallaceespindola/), [LinkedIn](https://www.linkedin.com/in/wallaceespindola/), and [Speaker Deck](https://speakerdeck.com/wallacese).

Happy coding!

Wallace Espindola, Solution Architect
