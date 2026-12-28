# Invoice CSV export

## Goal
Finance downloads one month of invoices without asking a developer.

## Rules
- Only users with the FINANCE role can export.
- One calendar month per request, in UTC.
- Amounts keep two decimals and the ISO currency code.

## Out of scope
- PDF export, scheduled exports, email delivery.

## Acceptance criteria
- A user without the role gets 403 and no file.
- A month with no invoices returns the header row only.
- A customer name with a comma or a quote still parses as one field.
