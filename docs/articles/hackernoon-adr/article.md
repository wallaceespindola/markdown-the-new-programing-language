<!--
HackerNoon metadata (adapted republish)
Title: Your AI Agent Keeps Undoing Decisions Nobody Wrote Down
Canonical (first published): https://medium.com/@wallaceespindola/architecture-decision-records-made-easy-e2a0934dbc64
Original on HackerNoon: No
Category: Software Engineering
Tags: architecture decision records, software architecture, documentation, ai coding, ai agents, technical debt, software engineering, developer productivity
Meta description: Architecture Decision Records capture the why behind your system in short Markdown files that teammates and AI coding agents can read before they change it.
tldr: Teams lose the reasons behind their big decisions, and AI coding agents make that worse by cheerfully proposing what you already rejected. Architecture Decision Records fix it with a short Markdown file per decision: context, choice, consequences.
Featured image: banner.jpg (1400x600)
-->

# Your AI Agent Keeps Undoing Decisions Nobody Wrote Down

![Laptop showing an architecture decision record with status, context, decision and consequences, in front of a neon sunset](banner.jpg)

**TL;DR:** Teams lose the reasons behind their big decisions, and AI coding agents make that worse by cheerfully proposing what you already rejected. Architecture Decision Records fix it with a short Markdown file per decision: context, choice, consequences.

Ask a coding agent to add caching to a service and there's a fair chance it suggests the exact library your team ruled out last spring. It isn't being careless. The reason you ruled it out lives in a Slack thread, a meeting nobody recorded and the memory of someone who has since changed teams (and, honestly, jobs). The agent can read every line of your code, and none of it says why. It's not hallucinating. It's just new here.

Humans have the same bug, just with a slower clock. Sooner or later someone asks "why did we choose this database?" or "who decided we needed microservices here?", and the room goes so quiet you can hear the CI runner. That silence is the reason **Architecture Decision Records** (ADRs) exist. They're a small, boring habit that keeps the reasoning behind your system next to the system itself, where both new teammates and AI tools can find it.

## What are ADRs really?

At the core, an **Architecture Decision Record** is just a short document that describes an important decision about your system. Nothing more, nothing less.

It captures:

- **The problem or context**: why was a decision needed?
- **The decision itself**: what did we choose?
- **The consequences**: what happens because of that choice, both good and bad.

Think of ADRs like a **travel diary for your project’s architecture**. Instead of writing *“we went to Rome and ate pizza”,* you write *“we chose PostgreSQL for the main database because it gives us strong ACID guarantees, and the consequence is that we’ll have to manage slightly more complex operations”.*

It’s lightweight, but it creates a clear memory that your future self (and your teammates) will thank you for.

## Why bother with ADRs?

If you’re like many developers, you may already feel the fatigue:
*“Another document? Do we really need more paperwork?”*

The good news is that ADRs are not bureaucracy. They are **your shield against future confusion**. Let’s look at the benefits:

1. **Traceability** Every decision leaves a mark. With ADRs, you can go back and see not just what was decided, but why.
2. **Onboarding made easier** New team members don’t need to guess or rely on tribal knowledge. They can read the ADRs and immediately understand the path taken.
3. **Clarity in trade-offs** Every choice has pros and cons. Documenting them makes sure the team is aligned and aware of what was sacrificed.
4. **Historical record** In two years, you might want to migrate from PostgreSQL to something else. The ADR from today will explain what was true back then, and whether the assumptions still hold.
5. **Shared understanding** Writing things down forces discussion. An ADR is as much about team communication as it is about memory.

To put it simply: ADRs **reduce future regrets**.

## The structure of an ADR

An ADR doesn’t need to be long. In fact, it should be short, preferably one or two pages at most.

Here’s a common structure that works well:

1. **Title**: clear and short (e.g. *“Use PostgreSQL for main database”*).
2. **Status**: Proposed, Accepted, Deprecated, or Superseded.
3. **Context**: what problem are we solving? What’s the situation?
4. **Decision**: the actual choice made.
5. **Consequences**: what happens now that we’ve made this choice.

![ADR status lifecycle: a record starts as Proposed, becomes Accepted after review or Rejected, and an accepted record later becomes Deprecated or Superseded by a newer ADR that links back to it](diagrams/adr-lifecycle.png)

## Example ADR

Here’s a practical example:

**ADR 001: Use PostgreSQL for the main database**

**Status:**

- Accepted

**Context:**

- We need a relational database with strong consistency guarantees and support for complex queries.

**Decision:**

- We will use PostgreSQL as the main database for the platform.

**Consequences:**

- *Strong support for ACID transactions and SQL features.*
- *Large community and ecosystem.*
- *Slightly higher operational complexity compared to a NoSQL database.*

Notice how simple it is. No endless explanations, no heavy diagrams. Just context, decision, and consequences.

## Where do ADRs live?

Best practice: keep them close to your code, inside your repository. A common structure is:

```text
/docs/adr/  
  001-use-postgresql.md  
  002-deploy-on-docker.md  
  003-move-to-kubernetes.md
```

This way, ADRs evolve with your system, and they are version-controlled along with your code.

If you number them sequentially (ADR-001, ADR-002…), it’s easy to follow the history. And when a decision changes, you don’t delete the old file. Instead, you mark it as **Superseded** status and create a new one. This way, the historical trail remains intact.

## How to use ADRs in real life

Here are some actionable steps to make ADRs work without becoming a burden:

### 1. Decide what’s worth documenting

Not every decision deserves an ADR. If you picked Python because your whole team already writes Python, that’s obvious. But if you debated Python vs Java vs Go for the backend, that’s worth capturing. You may think of ADRs as a tool for the **decisions that are hard to reverse**.

### 2. Keep them short

Nobody wants to read a novel about *“why we chose Docker”*. Keep it tight. One or two pages is enough.

### 3. Write them as soon as possible

Don’t wait six months to document something. The best ADRs are written **when the decision is fresh** and the reasoning is still clear.

### 4. Share with the team

ADRs are not for architects only. Developers, tech leads, and even DevOps engineers should contribute. A decision is stronger when multiple voices are heard.

### 5. Update, don’t delete

When circumstances change, write a new ADR that **supersedes** the old one. This shows the evolution of your system over time.

## Analogy: ADRs as “breadcrumbs”

Imagine you are walking in a forest, building a path with your team. Without breadcrumbs, if someone joins later, they will not know why you turned left instead of right.

ADRs are those breadcrumbs. They don’t map the whole forest, but they explain the important turns.

In software, those turns are the decisions about frameworks, cloud providers, databases, communication styles (REST vs gRPC), and more.

## Tools to help

You don’t need much. A Markdown file in Git is already perfect. But if you want to be more structured, there are tools like **adr-tools** that help you create and manage ADRs automatically.

Still, don’t get stuck on tools. The value is in writing them down, not in which format you use.

## Common mistakes to avoid

- **Documenting everything**: not needed. Focus on the impactful decisions.
- **Being too vague**: *“we chose Kubernetes because it’s popular”* is not helpful. Explain why it fits your context.
- **Treating ADRs as final truth**: they are living records. Decisions change. Mark them as deprecated or superseded when that happens.
- **Not sharing with the team**: an ADR written alone in a corner doesn’t solve much.

## Why advanced developers and architects love ADRs

At intermediate and senior levels, you start realizing that **code is not the hardest part**. Decisions, trade-offs, and communication are.

ADRs make that part easier. **They capture the “why” behind the “what”.** And in many projects, the “why” is the most valuable asset you can preserve.

They also help you fight the **architectural drift**: that slow deviation where nobody knows why the system looks the way it does. ADRs become anchors to keep everyone on the same page.

## Getting started today

Here’s a simple way to begin:

1. Create a folder /docs/adr/ in your repo.

2. Add a template file like this:

```markdown
# ADR Number: Title

## Status
Proposed / Accepted / Deprecated / Superseded

## Context
What problem are we trying to solve?

## Decision
What did we choose?

## Consequences
What happens because of this choice?
```

3. Next time you make a big decision (database, framework, deployment strategy), create an ADR file.

4. Share it with your team, get feedback, and accept it once everyone is aligned.

It’s that simple, no more, no less.

## Write down the next decision, not the last ten

Code tells you what a system does. It almost never tells you what was considered and rejected, and that's exactly the knowledge that disappears first, for people and for the AI tools now reading your repository alongside them.

You don't need to backfill years of history. Pick the next decision that's hard to reverse, write a one-page ADR in `docs/adr/`, and point your team (and your agent's instructions file) at that folder. In a few months you'll have a record that answers "why is it like this?" before anyone has to ask, and a coding assistant that finally stops suggesting the thing you already said no to. Twice.

**Examples repository:** a filled-in decision record, its index and the other Markdown examples are in [github.com/wallaceespindola/markdown-the-new-programing-language](https://github.com/wallaceespindola/markdown-the-new-programing-language).

---

Need more tech insights?<br>
Check out my GitHub, LinkedIn, and Speaker Deck.<br>
Happy coding!

Wallace Espindola, Solution Architect<br>
GitHub: [https://github.com/wallaceespindola/](https://github.com/wallaceespindola/)<br>
LinkedIn: [https://www.linkedin.com/in/wallaceespindola/](https://www.linkedin.com/in/wallaceespindola/)<br>
Speaker Deck: [https://speakerdeck.com/wallacese](https://speakerdeck.com/wallacese)
