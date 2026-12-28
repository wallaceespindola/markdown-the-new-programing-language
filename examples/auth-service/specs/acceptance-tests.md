# Acceptance tests

Each case becomes at least one integration test with the id in its name.

## Sign-in

- **AT-01** Given a member of `acme`, when they finish sign-in at the identity provider, then they get an access token with `tid` set to `acme`'s id and `MemberSignedIn` is published once.
- **AT-02** Given a callback with a wrong `state`, when it arrives, then no token is issued and no event is published.
- **AT-03** Given a user with no membership in `acme`, when they sign in there, then they see the "not part of this workspace" message and get no token.
- **AT-04** Given a user in `acme` and `globex`, when they sign in to `acme`, then the token doesn't mention `globex`.

## Refresh and sign-out

- **AT-05** Given a valid refresh token, when it is used, then the response has a new access token and a new refresh cookie, and the old refresh token no longer works.
- **AT-06** Given a refresh token that was already used, when it is used again, then the answer is `401`, every token in its family stops working and `TokenReuseDetected` is published.
- **AT-07** Given a signed-in member, when they sign out, then a refresh with the old cookie answers `401`.

## Tenants and roles

- **AT-08** Given an admin of `acme`, when they request a member of `globex` by id, then the answer is `404`.
- **AT-09** Given a member without the admin role, when they call `GET /members`, then the answer is `403`.
- **AT-10** Given a tenant with one admin, when that admin removes themselves, then the answer is `409` and nothing changes.
- **AT-11** Given a removed member, when they try to refresh, then the answer is `401`.

## Tokens in other services

- **AT-12** Given a service that holds only the public key, when it gets an expired token, a token with `alg` set to `none` or one signed with another key, then it rejects each of them.
