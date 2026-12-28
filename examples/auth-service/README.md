# Auth service: from a chat to a specs folder

The usual way to ask for this feature is one line, "Build me a user authentication system", followed by corrections. Each correction is a decision somebody had already made and not written down. Here is where each one lives once there is a spec:

| Follow-up prompt                  | Written down in                                                                    |
| --------------------------------- | ---------------------------------------------------------------------------------- |
| "Actually, I wanted JWT."         | [constitution.md](specs/constitution.md), [security.md](specs/security.md)         |
| "It also needs OAuth."            | [product-spec.md](specs/product-spec.md), [api-spec.md](specs/api-spec.md)         |
| "And multi-tenancy..."            | [domain-model.md](specs/domain-model.md), [security.md](specs/security.md)         |
| "It should be event-driven."      | [constitution.md](specs/constitution.md), [domain-model.md](specs/domain-model.md) |
| "Don't use sessions."             | [constitution.md](specs/constitution.md)                                           |
| "Generate integration tests too." | [acceptance-tests.md](specs/acceptance-tests.md), [tasks.md](specs/tasks.md)       |

## Reading order

1. [constitution.md](specs/constitution.md): rules that hold for every feature
2. [product-spec.md](specs/product-spec.md): what we build, for whom, and what we leave out
3. [domain-model.md](specs/domain-model.md): entities, invariants and events
4. [api-spec.md](specs/api-spec.md): endpoints and error format
5. [security.md](specs/security.md): token, tenant and secret rules
6. [ux-spec.md](specs/ux-spec.md): screens and messages
7. [acceptance-tests.md](specs/acceptance-tests.md): how we know it works
8. [implementation-plan.md](specs/implementation-plan.md): the order of work and the main technical choices
9. [tasks.md](specs/tasks.md): small tasks an agent can take one at a time

When two files disagree, the one higher in this list wins, and the other one gets fixed in the same pull request.
