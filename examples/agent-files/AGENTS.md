# Invoice service

REST service that stores and exports invoices. Java 25, Spring Boot, PostgreSQL.

## Commands

- Build and test: `mvn verify`
- One test: `mvn test -Dtest=InvoiceExportTest`
- Run locally: `docker compose up -d && mvn spring-boot:run`

## Rules

- Read the spec in `specs/` before changing behaviour. If the spec is unclear, list your questions and stop.
- Change the spec and the code in the same pull request.
- Write the test from the acceptance criterion first, and see it fail.
- Money is `BigDecimal` with a currency code. Never `double`.
- Store and compare times in UTC.
- Don't add a dependency without asking.

## Never

- Edit a migration that is already on `main`. Add a new one.
- Log customer names, tokens or invoice amounts.
- Weaken or delete a test to make the build pass.
