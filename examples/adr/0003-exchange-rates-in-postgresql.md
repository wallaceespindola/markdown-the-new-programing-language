# ADR-0003: Keep exchange rates in PostgreSQL, no cache server

Status: Accepted

## Context

Invoices in foreign currencies need the daily exchange rate. The table has one row per currency per day and changes once a day. Every lookup is by primary key.

## Decision

Read the rate from PostgreSQL on each request.

## Rejected

- Redis: one more service to run, secure and monitor, for data that changes once a day.
- In-memory cache: after a rate correction, two instances could price the same invoice differently.

## Consequences

- One extra query per foreign-currency invoice.
- A corrected rate applies to the next request.

## Revisit when

- Rates change more than once a day.
- The rate lookup shows up as a slow step in the request traces.
