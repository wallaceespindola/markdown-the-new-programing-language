# Agent files: rules, imports, scope and skills

These files are the closest thing Markdown has to modules and scope. Copy them to the root of a project and change the content.

| File                                                                       | Loaded                                                                                      | Compare it to               |
| -------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------- | --------------------------- |
| [AGENTS.md](AGENTS.md)                                                     | At the start of a session, by agents that support the [AGENTS.md format](https://agents.md) | The main module             |
| [CLAUDE.md](CLAUDE.md)                                                     | At the start of a session, by Claude Code. The `@AGENTS.md` line imports the shared rules   | An import                   |
| [.claude/rules/api.md](.claude/rules/api.md)                               | Only when Claude Code works on files that match `paths`                                     | Scope                       |
| [.claude/skills/spec-review/SKILL.md](.claude/skills/spec-review/SKILL.md) | When the task matches the description, or when you type `/spec-review`                      | A function you call by name |

How Claude Code loads them is in its docs on [memory](https://code.claude.com/docs/en/memory) and [skills](https://code.claude.com/docs/en/skills).

They also have bugs like code does. The common ones are two rules that contradict each other and a rule nobody deleted after the project changed. Review these files in pull requests, and keep them short.
