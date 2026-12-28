# Constitution

Rules that apply to every feature in this repository. A spec, plan or task that breaks one of them is wrong until this file changes.

1. **The spec comes first.** Behaviour changes start with a change in `specs/`, in the same pull request as the code.
2. **No server-side sessions.** A request is authorised from its access token alone.
3. **Access tokens are JWTs.** They are short-lived and signed with an asymmetric key.
4. **Every request belongs to one tenant.** The tenant comes from the token, never from the request body or a header.
5. **State changes publish events.** Other services react to events. They don't read this service's database.
6. **No passwords.** Users sign in through their company's identity provider.
7. **Tests come from the acceptance criteria.** Every `AT-nn` in [acceptance-tests.md](acceptance-tests.md) has at least one integration test that names it.
8. **Ask, don't guess.** An agent that finds a gap lists it as an open question in the spec and stops. It doesn't pick an answer in the code.
