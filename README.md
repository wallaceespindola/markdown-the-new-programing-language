# Markdown, the new programming language

![Abstract banner: a ribbon of light trails](docs/images/banner.png)

[![MIT License](https://img.shields.io/badge/License-MIT-yellow)](LICENSE)
[![Written in Markdown](https://img.shields.io/badge/Written_in-Markdown-000000?logo=markdown)](examples/README.md)
[![Spec-driven development](https://img.shields.io/badge/Spec--driven-development-2ea44f)](examples/auth-service/README.md)
[![docs CI](https://github.com/wallaceespindola/markdown-the-new-programing-language/actions/workflows/docs.yml/badge.svg)](https://github.com/wallaceespindola/markdown-the-new-programing-language/actions/workflows/docs.yml)

Coding agents act on Markdown files much like a machine acts on source code: change one line in a rules file or a spec and the software that comes out is different. This repository collects the files behind that idea, ready to copy into your own project.

Markdown isn't literally a programming language. Nothing here runs, and an agent guesses where a compiler would stop with an error. So the examples put as much work into acceptance criteria and open questions as into the feature itself.

## Start here

1. Copy [templates/spec.md](templates/spec.md) into your repository as `spec.md` and fill in one page for your next ticket.
2. Use the prompts in [templates/prompts.md](templates/prompts.md): find the gaps, write the tests, implement, check the result against the spec.
3. Commit the spec next to the code, in the same pull request.

[examples/invoice-csv-export](examples/invoice-csv-export/README.md) shows steps 1 and 2 on a small feature.

## If Markdown were a language

| In a programming language | In a repository with an agent                            | Example                                                                |
| ------------------------- | -------------------------------------------------------- | ---------------------------------------------------------------------- |
| Main module               | `AGENTS.md`                                              | [AGENTS.md](examples/agent-files/AGENTS.md)                            |
| Import                    | `@file` in `CLAUDE.md`                                   | [CLAUDE.md](examples/agent-files/CLAUDE.md)                            |
| Scope                     | A rule limited to some paths                             | [api.md](examples/agent-files/.claude/rules/api.md)                    |
| Function                  | A skill                                                  | [SKILL.md](examples/agent-files/.claude/skills/spec-review/SKILL.md)   |
| Program                   | A spec, or a folder of them                              | [auth-service](examples/auth-service/README.md)                        |
| Compile error             | The agent's list of open questions                       | [spec-clarified.md](examples/invoice-csv-export/spec-clarified.md)     |
| Type checker and tests    | Acceptance criteria turned into tests, plus human review | [acceptance-tests.md](examples/auth-service/specs/acceptance-tests.md) |

## One page, one PRD or a whole folder

| Size of the work                       | Write                           | Example                                                                      |
| -------------------------------------- | ------------------------------- | ---------------------------------------------------------------------------- |
| Small bug                              | A failing test and one sentence |                                                                              |
| Normal ticket                          | One-page `spec.md`              | [Invoice CSV export](examples/invoice-csv-export/spec.md)                    |
| One service or a first release         | One PRD                         | [Billing API](examples/billing-api/PRD.md), [CRM](examples/crm/PRD_specs.md) |
| A system with several people or agents | A `specs/` folder               | [Auth service](examples/auth-service/README.md)                              |

If nobody can review the spec in a few minutes, cut it or split it.

## Repository layout

| Path                  | Contents                                                                                            |
| --------------------- | --------------------------------------------------------------------------------------------------- |
| `examples/`           | Specs, PRDs and agent files, with an [index](examples/README.md)                                    |
| `templates/`          | A blank spec and the prompts that go with it                                                        |
| `docs/articles/`      | Local copies of the written pieces, with their images and diagram sources                           |
| `docs/presentations/` | The talk: Marp source, PDF, editable PPTX and [how to open it](docs/presentations/GOOGLE_SLIDES.md) |
| `docs/glossary.md`    | [Glossary](docs/glossary.md) of the terms and acronyms used here                                    |

## Development

The project is documentation only.

```bash
make help       # list targets
make lint       # markdownlint
make links      # offline link check (needs lychee: brew install lychee)
make diagrams   # render the Mermaid and SVG sources to PNG
make slides     # export the talk to PDF and PPTX
```

CI runs the lint and the link check on every push and pull request.

## Support

If you find this project helpful, please consider:

[![Buy Me A Coffee](https://img.shields.io/badge/Buy%20Me%20A%20Coffee-support%20my%20work-FFDD00?style=flat&labelColor=101010&logo=buy-me-a-coffee&logoColor=white)](https://www.buymeacoffee.com/wallace.espindola)
[![Star on GitHub](https://img.shields.io/badge/Star%20on%20GitHub-markdown--the--new--programing--language-181717?style=flat&logo=github)](https://github.com/wallaceespindola/markdown-the-new-programing-language)

[![GitHub stars](https://img.shields.io/github/stars/wallaceespindola/markdown-the-new-programing-language?style=social)](https://github.com/wallaceespindola/markdown-the-new-programing-language/stargazers)
[![GitHub forks](https://img.shields.io/github/forks/wallaceespindola/markdown-the-new-programing-language?style=social)](https://github.com/wallaceespindola/markdown-the-new-programing-language/network/members)
[![GitHub watchers](https://img.shields.io/github/watchers/wallaceespindola/markdown-the-new-programing-language?style=social)](https://github.com/wallaceespindola/markdown-the-new-programing-language/watchers)
[![GitHub issues](https://img.shields.io/github/issues/wallaceespindola/markdown-the-new-programing-language)](https://github.com/wallaceespindola/markdown-the-new-programing-language/issues)
[![GitHub last commit](https://img.shields.io/github/last-commit/wallaceespindola/markdown-the-new-programing-language)](https://github.com/wallaceespindola/markdown-the-new-programing-language/commits/main)

Star the repo on GitHub if a spec from here saves you a few follow-up prompts!

## Author

Wallace Espindola, Solution Architect

- Email: <wallace.espindola@gmail.com>
- LinkedIn: <https://www.linkedin.com/in/wallaceespindola/>
- GitHub: <https://github.com/wallaceespindola/>

## License

[MIT](LICENSE)
