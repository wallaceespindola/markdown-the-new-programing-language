# Domain model

## Entities

| Entity           | Fields                                                                      | Rules                                                                               |
| ---------------- | --------------------------------------------------------------------------- | ----------------------------------------------------------------------------------- |
| Tenant           | `id`, `slug`, `name`, `status`                                              | `slug` is unique and never changes                                                  |
| IdentityProvider | `tenantId`, `issuer`, `clientId`, `secretRef`                               | Exactly one per tenant. `secretRef` points to the secret store                      |
| User             | `id`, `issuer`, `subject`, `email`                                          | Identified by `issuer` and `subject`. `email` can change and is never used as a key |
| Membership       | `userId`, `tenantId`, `role`, `status`                                      | `role` is `MEMBER` or `ADMIN`. One per user and tenant                              |
| RefreshToken     | `tokenHash`, `familyId`, `membershipId`, `expiresAt`, `usedAt`, `revokedAt` | Single use. Only the hash is stored                                                 |

## Invariants

- An active tenant always has at least one active admin.
- A refresh token belongs to one membership, so to one tenant.
- Using a refresh token twice revokes its whole family (see [security.md](security.md)).

## Events

Every event carries `eventId`, `occurredAt` (UTC) and `tenantId`. Events never carry tokens or email addresses.

| Event                | Published when                    | Extra fields          |
| -------------------- | --------------------------------- | --------------------- |
| `MemberSignedIn`     | Tokens are issued after a sign-in | `userId`              |
| `MemberSignedOut`    | A member signs out                | `userId`              |
| `MemberRemoved`      | An admin removes a member         | `userId`, `removedBy` |
| `TokenReuseDetected` | A used refresh token comes back   | `userId`, `familyId`  |
