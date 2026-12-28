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
- The FINANCE role is checked on the server, and a direct call to the URL without it also gets 403.

## Clarifications

The agent asked these before writing any code.

- **Which date puts an invoice in a month?** The issue date.
- **Are drafts and cancelled invoices included?** Drafts no. Cancelled ones yes, with `CANCELLED` in the status column.
- **Which columns, in which order?** `number`, `issue_date`, `customer`, `amount`, `currency`, `status`.
- **Encoding and separator?** UTF-8, comma, quoting as in RFC 4180.
- **A customer name that starts with `=`, `+`, `-` or `@`?** Put a single quote in front of it, so a spreadsheet doesn't run it as a formula.
- **What happens with a very large month?** Stream the file. No row limit.
