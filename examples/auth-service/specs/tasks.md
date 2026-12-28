# Tasks

One task, one pull request. An agent takes a task only when the ones it depends on are merged.

| Id   | Task                                                                                            | Depends on       | Done when                                                                               |
| ---- | ----------------------------------------------------------------------------------------------- | ---------------- | --------------------------------------------------------------------------------------- |
| T-01 | Create the schema for the entities in [domain-model.md](domain-model.md), plus the outbox table | -                | Migrations run on an empty database                                                     |
| T-02 | Resolve a tenant from its slug                                                                  | T-01             | An unknown slug shows the message from [ux-spec.md](ux-spec.md)                         |
| T-03 | Redirect to the identity provider and handle the callback                                       | T-02             | AT-02 passes                                                                            |
| T-04 | Issue access tokens and publish the public keys                                                 | T-03             | AT-01, AT-03, AT-04 and AT-12 pass, with the event checked in the outbox                |
| T-05 | Rotate refresh tokens                                                                           | T-04             | AT-05 passes                                                                            |
| T-06 | Detect refresh token reuse                                                                      | T-05             | AT-06 passes                                                                            |
| T-07 | Sign out                                                                                        | T-05             | AT-07 passes                                                                            |
| T-08 | Refresh from one browser tab at a time                                                          | T-06             | Two open tabs stay signed in through a refresh                                          |
| T-09 | List and remove members                                                                         | T-05             | AT-08 to AT-11 pass                                                                     |
| T-10 | Publish the outbox to Kafka                                                                     | T-06, T-07, T-09 | All four events arrive once the broker is back after an outage                          |
| T-11 | Load test the refresh endpoint                                                                  | T-06             | The target in [product-spec.md](product-spec.md) is met, or the result is written there |
