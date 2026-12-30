# Glossary

## Terms

| Term                      | Meaning here                                                                                           |
| ------------------------- | ------------------------------------------------------------------------------------------------------ |
| Acceptance criterion      | A result someone can check, written before the code. Each one becomes a test                           |
| Agent (coding agent)      | An AI tool that reads files, edits code and runs commands, such as Claude Code, GitHub Copilot or Kiro |
| `AGENTS.md`               | A Markdown file with the project's rules, in a format many agents read                                 |
| `CLAUDE.md`               | The instructions file of Claude Code. It can import other files with `@path`                           |
| Constitution              | The rules that hold for every feature in a project. The word comes from Spec Kit                       |
| Control plane             | The part of a system that decides what the rest does. In the articles, the spec plays that role        |
| Path-scoped rule          | A rule file the agent loads only when it works on matching files                                       |
| Prompt engineering        | Improving the wording of a request to an AI                                                            |
| Skill                     | A folder with a `SKILL.md` that teaches an agent one repeatable job                                    |
| Spec, specification       | A document that says what should exist, precise enough to test                                         |
| Spec Kit                  | GitHub's open-source toolkit for spec-driven development                                               |
| Specification engineering | Improving the spec the AI works from, instead of the prompt                                            |
| Vibe coding               | Steering an AI through a chat, one correction at a time                                                |

## Acronyms

| Acronym | Stands for                                       | In this project                                                  |
| ------- | ------------------------------------------------ | ---------------------------------------------------------------- |
| AA      | Middle conformance level of WCAG                 | Accessibility target in the CRM example                          |
| ACID    | Atomicity, consistency, isolation, durability    | Database guarantees named in the decision records article        |
| ADR     | Architecture decision record                     | One decision, its reasons and what was rejected (`examples/adr`) |
| AI      | Artificial intelligence                          | The models behind coding agents                                  |
| API     | Application programming interface                | The endpoints a spec describes                                   |
| AT      | Acceptance test                                  | Case ids in the auth service example (`AT-01`)                   |
| AWS     | Amazon Web Services                              | Listed in the LinkedIn article's further reading                 |
| CI      | Continuous integration                           | Runs the lint and link checks                                    |
| CRM     | Customer relationship management                 | One of the PRD examples                                          |
| CSV     | Comma-separated values                           | The format of the invoice export example                         |
| DTO     | Data transfer object                             | What the sample API rule returns instead of entities             |
| ES256   | ECDSA signature with the P-256 curve and SHA-256 | Signs the access tokens in the auth service example              |
| FR      | Functional requirement                           | Requirement ids in the examples (`FR-1`)                         |
| HTTP    | Hypertext Transfer Protocol                      | Status codes in the API specs                                    |
| ID      | Identifier                                       | The OpenID Connect ID token                                      |
| ISO     | International Organization for Standardization   | ISO 4217 currency codes, ISO 8601 dates                          |
| JPA     | Jakarta Persistence API                          | Database entities in the sample rules                            |
| JSON    | JavaScript Object Notation                       | Body format in the API specs                                     |
| JWT     | JSON Web Token                                   | Access token format in the auth service example                  |
| LLM     | Large language model                             | The kind of AI a coding agent uses                               |
| MIT     | Massachusetts Institute of Technology            | The license of this repository                                   |
| PDF     | Portable Document Format                         | Out of scope in the invoice export spec                          |
| PKCE    | Proof Key for Code Exchange                      | Protects the OAuth sign-in                                       |
| PNG     | Portable Network Graphics                        | Rendered diagrams and banners                                    |
| PPTX    | PowerPoint file format                           | The editable version of the talk                                 |
| PRD     | Product requirements document                    | One file that holds the whole spec                               |
| REST    | Representational State Transfer                  | API style in the sample `AGENTS.md`                              |
| RFC     | Request for Comments                             | Internet standards: RFC 4180 (CSV), RFC 9457 (problem details)   |
| SDD     | Spec-driven development                          | The subject of this repository                                   |
| SHA     | Secure Hash Algorithm                            | Hash for stored refresh tokens                                   |
| SMS     | Short Message Service                            | Out of scope in the auth service example                         |
| SQL     | Structured Query Language                        | Part of the name PostgreSQL                                      |
| TL;DR   | Too long; didn't read                            | The short summary at the top of an article                       |
| URL     | Uniform Resource Locator                         | Web address                                                      |
| UTC     | Coordinated Universal Time                       | Time zone for all dates in the examples                          |
| UTF     | Unicode Transformation Format                    | UTF-8 text encoding                                              |
| UX      | User experience                                  | `ux-spec.md` in the auth service example                         |
| WCAG    | Web Content Accessibility Guidelines             | Accessibility rules in the CRM example                           |

OAuth, OpenID Connect, Kafka, Kiro and Tessl are names, not acronyms.
