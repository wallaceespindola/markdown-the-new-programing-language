# Implementation plan

## Technical choices

| Choice            | Decision                                      | Why                                            |
| ----------------- | --------------------------------------------- | ---------------------------------------------- |
| Language          | Java 25, Spring Boot                          | What the team runs in production               |
| Database          | PostgreSQL                                    | Refresh token rotation needs a transaction     |
| Events            | Kafka, through an outbox table                | The event and the state change commit together |
| OpenID Connect    | Spring Security client                        | We don't write protocol code ourselves         |
| Integration tests | Testcontainers, with a mock identity provider | The tests cover the real database and broker   |

## Order of work

1. **Data and tenants.** Schema, tenant lookup, memberships.
2. **Sign-in.** Redirect, callback, token issue, public key endpoint.
3. **Refresh and sign-out.** Rotation, reuse detection, revocation.
4. **Admin.** List and remove members.
5. **Events.** Outbox and publisher. The outbox table is part of phase 1, so earlier phases can already write to it.

Each phase ends with its acceptance tests green and a human review. Don't start the next one before that.

## Risks

| Risk                                                                  | Answer                                                                                          |
| --------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------- |
| Two browser tabs refresh at the same moment and look like token reuse | Only one tab refreshes at a time (Web Locks API). T-08 covers it                                |
| A signing key leaks                                                   | Stop publishing it at once and sign with a new one. Everyone's access token fails and refreshes |
| Planned key rotation                                                  | Publish both keys, sign with the new one, drop the old one after 10 minutes                     |
