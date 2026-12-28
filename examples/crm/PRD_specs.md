# PRD: CRM, first release

The one-line prompt this replaces: "Build me a CRM." A CRM can mean almost anything, so most of this document is about what the first release is.

## Business goals

- The sales team stops tracking deals in personal spreadsheets.
- On Monday morning, the sales lead sees every open deal and its next step on one page.

## Actors

| Actor      | Description                                    |
| ---------- | ---------------------------------------------- |
| Sales rep  | Owns contacts and deals                        |
| Sales lead | Sees the whole team's deals and reassigns them |

## User journeys

1. **After a call:** the rep opens the deal, writes a note, sets the next step and its date.
2. **Monday review:** the lead opens the pipeline, filters on deals without a next step and asks about each one.
3. **A rep leaves:** the lead moves all their open deals to a colleague in one action.

## Functional requirements

- **FR-1** Create, edit and archive contacts and companies.
- **FR-2** Create a deal with a company, an amount, a stage and an owner. Stages are `NEW`, `QUALIFIED`, `PROPOSAL`, `WON` and `LOST`.
- **FR-3** Add dated notes to a deal. Notes can't be edited after 24 hours.
- **FR-4** Show the pipeline by stage, with filters for owner and missing next step.
- **FR-5** Reassign all open deals from one rep to another.
- **FR-6** Import contacts from a CSV file.

## Non-functional requirements

- Works in the current versions of Chrome, Firefox and Safari, on a laptop and on a phone.
- Meets WCAG 2.2 level AA.
- Daily backup, with a restore tested before launch.

## Performance constraints

- The pipeline page loads in under 2 seconds with 5,000 open deals.
- A 10,000-row import finishes in under a minute.

## Security rules

- Sign-in through the company's identity provider only.
- A rep can read every deal and edit only their own. A lead can edit all of them.
- Contacts are personal data: a deletion request removes the contact and the name in its notes within 30 days.

## API contracts

| Method and path                             | Answer                                                 |
| ------------------------------------------- | ------------------------------------------------------ |
| `GET /deals?owner=&stage=&missingNextStep=` | `200` with a page of deals                             |
| `PATCH /deals/{id}`                         | `200`, or `409` if someone else changed the deal first |
| `POST /deals/reassignments`                 | `200` with the number of deals moved                   |
| `POST /contacts/imports`                    | `202` with an import id, then a result per row         |

## Acceptance criteria

- A rep who edits a colleague's deal gets `403` and the deal doesn't change.
- Reassigning moves open deals only. `WON` and `LOST` deals keep their owner.
- An import with 3 bad rows out of 100 creates 97 contacts and lists the 3 rows with the reason.
- A deal without a next step shows up in the "missing next step" filter right after it is saved.

## Edge cases

- Two contacts with the same email in one import: keep the first, report the second.
- A company is archived while it has open deals: refuse, and list the deals.
- A deal is reopened after `LOST`: it goes back to `QUALIFIED` and keeps its notes.

## Out of scope for this release

Email sync, marketing campaigns, reports, a mobile app and AI features.
