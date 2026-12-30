# Examples

Markdown files you can copy into a project and hand to a coding agent. None of them execute. The products, numbers and names are made up for illustration.

| Folder                                             | What it shows                                                                                                         | Use it when                                                                     |
| -------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------- |
| [auth-service/specs](auth-service/README.md)       | A full `specs/` folder: constitution, product spec, domain model, API, security, UX, acceptance tests, plan and tasks | The feature is a system of its own, with several people or agents working on it |
| [billing-api/PRD.md](billing-api/PRD.md)           | One PRD instead of "Create a billing API"                                                                             | One service, one reviewer, a few days of work                                   |
| [crm/PRD_specs.md](crm/PRD_specs.md)               | One PRD instead of "Build me a CRM", with the scope cut to a first release                                            | The request is huge and vague                                                   |
| [invoice-csv-export](invoice-csv-export/README.md) | A one-page `spec.md`, then the same spec after the agent's questions were answered                                    | A normal ticket                                                                 |
| [agent-files](agent-files/README.md)               | `AGENTS.md`, `CLAUDE.md`, a path-scoped rule and a `SKILL.md`                                                         | You want the agent to know the project's rules before it starts                 |
| [adr](adr/README.md)                               | A decision record with the rejected options, and the index section for `AGENTS.md`                                    | The agent keeps suggesting something you already turned down                    |

For a blank starting point, use [templates/spec.md](../templates/spec.md) and [templates/prompts.md](../templates/prompts.md).
