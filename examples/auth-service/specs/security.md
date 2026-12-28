# Security

## Tokens

| Rule                    | Value                                                                    |
| ----------------------- | ------------------------------------------------------------------------ |
| Access token lifetime   | 10 minutes                                                               |
| Access token signature  | ES256. Services reject any other `alg`                                   |
| Refresh token lifetime  | 30 days, renewed on each use                                             |
| Refresh token storage   | SHA-256 hash of a 256-bit random value                                   |
| Refresh token transport | Cookie with `HttpOnly`, `Secure`, `SameSite=Strict` and the refresh path |

- Refresh tokens rotate: each one works once and returns the next.
- If a used token comes back, revoke the whole family and publish `TokenReuseDetected`.
- Access tokens live in memory in the browser, never in local storage.

**Known limit:** a removed member's access token still works until it expires, up to 10 minutes later. This is the price of not having sessions, and the product owner accepted it.

## Sign-in

- Authorization code flow with PKCE. Check `state` and `nonce`, and validate the ID token's issuer, audience, expiry and signature.
- Redirect targets come from an allow list. Never redirect to a URL taken from the request.

## Tenants

- Every query on tenant data filters by the `tid` claim.
- Data from another tenant answers `404`, not `403`, so the API doesn't confirm that it exists.

## Secrets and logs

- Signing keys and client secrets live in the secret store. The repository holds references only.
- Never log tokens, cookies, authorization codes or email addresses.
