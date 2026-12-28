# Product spec: auth service

## Goal

Employees of our customers sign in with the account they already have at work, and each customer sees only its own data.

## Users

| Role              | Needs                                                               |
| ----------------- | ------------------------------------------------------------------- |
| Member            | Sign in once and keep working through the day                       |
| Tenant admin      | Connect the company's identity provider, see members, remove access |
| Service developer | Verify a caller without calling the auth service on every request   |

## Requirements

- **FR-1** A member signs in through the tenant's identity provider with OAuth 2.0 and OpenID Connect (authorization code flow with PKCE).
- **FR-2** A successful sign-in returns an access token and a refresh token.
- **FR-3** A member stays signed in for up to 30 days of activity without going back to the identity provider.
- **FR-4** A member can sign out. The refresh token stops working at once.
- **FR-5** A tenant admin can remove a member. The member can't get new tokens after that.
- **FR-6** A user who belongs to two tenants picks one at sign-in. A token never covers two tenants.

## Quality targets

- Token refresh answers in under 150 ms at the 95th percentile, at 200 requests per second.
- Other services can verify an access token offline, with the public key.

## Out of scope

- Password login, password reset, SMS codes
- Social login (personal Google, GitHub or Facebook accounts)
- Fine-grained permissions. This service says who you are and which role you have. Each service decides what that role may do.

## Open questions

None. Add new ones here, with a name next to each, and answer them in this file.
