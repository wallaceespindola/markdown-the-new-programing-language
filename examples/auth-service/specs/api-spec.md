# API spec

Base path `/api/v1`. JSON in and out. Times are ISO 8601 in UTC.

| Method and path                             | Caller                     | Success                                     |
| ------------------------------------------- | -------------------------- | ------------------------------------------- |
| `GET /auth/{tenantSlug}/login`              | Browser                    | `302` to the identity provider              |
| `GET /auth/callback`                        | Identity provider redirect | `302` to the app, refresh token in a cookie |
| `POST /auth/refresh`                        | Browser, refresh cookie    | `200` with a new access token               |
| `POST /auth/logout`                         | Browser, refresh cookie    | `204`                                       |
| `GET /members`                              | Tenant admin               | `200` with the tenant's members             |
| `DELETE /members/{userId}`                  | Tenant admin               | `204`                                       |
| `GET /.well-known/jwks.json` (no base path) | Any service                | `200` with the public keys                  |

## Refresh response

```json
{
  "accessToken": "<jwt>",
  "tokenType": "Bearer",
  "expiresIn": 600
}
```

## Access token claims

| Claim                      | Meaning                           |
| -------------------------- | --------------------------------- |
| `iss`, `aud`, `iat`, `exp` | Standard JWT claims, all required |
| `sub`                      | Our user id                       |
| `tid`                      | Tenant id                         |
| `role`                     | `MEMBER` or `ADMIN`               |

## Errors

Errors use the problem details format (RFC 9457) with a stable `code`:

```json
{
  "type": "about:blank",
  "title": "Unauthorized",
  "status": 401,
  "code": "REFRESH_TOKEN_INVALID"
}
```

| Status | `code`                  | When                                                                          |
| ------ | ----------------------- | ----------------------------------------------------------------------------- |
| 401    | `REFRESH_TOKEN_INVALID` | Unknown, expired, used or revoked. The response doesn't say which             |
| 403    | `ADMIN_REQUIRED`        | A member calls an admin endpoint                                              |
| 404    | `MEMBER_NOT_FOUND`      | No such member in the caller's tenant, even if the user exists in another one |
| 409    | `LAST_ADMIN`            | Removing the last active admin                                                |
