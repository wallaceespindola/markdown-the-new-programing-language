## Decisions

Read the matching record in `docs/adr/` before you change one of these areas.

- 0001 Persistence: PostgreSQL only, no second database
- 0002 Money: `BigDecimal` with a currency code
- 0003 Exchange rates: read from PostgreSQL, no Redis, no in-memory cache

If your plan goes against a record, stop. Name the record, say what changed since it was written, and wait for an answer.
If you make a choice that is hard to reverse, draft a new record with status Proposed.
