# PRD: billing API

The one-line prompt this replaces: "Create a billing API."

## Business objectives

- Charge each customer once a month for the plan they are on.
- Let support answer "why was I charged this?" without asking a developer.

## User roles

| Role        | Can                                            |
| ----------- | ---------------------------------------------- |
| Customer    | See their own invoices                         |
| Support     | See any customer's invoices, add a credit note |
| Billing job | Create and issue invoices                      |

## Domain entities

- **Subscription:** customer, plan, start date, optional end date
- **Invoice:** number, customer, billing month, lines, total, status (`DRAFT`, `ISSUED`, `PAID`)
- **Credit note:** number, invoice, amount, reason

An issued invoice never changes. Corrections are credit notes.

## API contracts

| Method and path                        | Role              | Answer                                                                   |
| -------------------------------------- | ----------------- | ------------------------------------------------------------------------ |
| `GET /invoices?month=2026-07`          | Customer, Support | `200` with a page of invoices                                            |
| `GET /invoices/{number}`               | Customer, Support | `200`, or `404` if it isn't visible to the caller                        |
| `POST /invoices/runs`                  | Billing job       | `202`, needs an `Idempotency-Key` header                                 |
| `POST /invoices/{number}/credit-notes` | Support           | `201`, or `409` if the credit is larger than what is left on the invoice |

## Validation rules

- `month` is `YYYY-MM` and not in the future.
- Amounts are decimal strings with two decimals and an ISO 4217 currency code. No floating point.
- A credit note needs a reason of 10 to 500 characters.

## Security requirements

- A customer sees only their own invoices. Another customer's number answers `404`.
- Every credit note stores who created it and when.
- Card data never reaches this service.

## Performance targets

- `GET /invoices` answers in under 200 ms at the 95th percentile.
- A run for 50,000 subscriptions finishes in under 30 minutes.

## Acceptance criteria

- Running the same month twice with the same `Idempotency-Key` creates each invoice once.
- A run that stops halfway can start again and creates only the missing invoices.
- A subscription that starts on the 16th of a 30-day month is charged for 15 days, rounded half up to the cent.
- Two credit notes sent at the same time can't take an invoice below zero.

## Edge cases

- **Plan change in the middle of a month:** two lines, one per plan, by day.
- **Subscription that ends on the first of the month:** the end date isn't charged, so there is no invoice.
- **Month boundaries:** all in UTC, whatever the customer's time zone.

## Out of scope

Payments, taxes, dunning emails and currencies other than the customer's own.
