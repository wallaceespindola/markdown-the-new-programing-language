---
paths:
  - "src/main/java/**/api/**/*.java"
---

# API rules

- Validate input at the controller and answer `400` with problem details (RFC 9457).
- Return DTO records, never JPA entities.
- A resource the caller may not see answers `404`, not `403`.
- Every new endpoint has a test for the caller without the right role.
