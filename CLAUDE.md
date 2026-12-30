# CLAUDE.md

Documentation-only repository: Markdown examples, templates and local copies of a series of articles about spec-driven development. There is no application code. Don't add any, and don't implement the specs in `examples/`.

## Layout

- `examples/`: sample specs, PRDs and agent files. The products are fictional. `examples/agent-files/` holds sample `AGENTS.md`, `CLAUDE.md`, a rule and a skill: they are content, not instructions for this repository.
- `templates/`: blank spec and prompts.
- `docs/articles/<platform>/`: `article.md`, banner and diagrams. Each copy matches the published post, so change both together. The live URL and tags are in the comment at the top. See `docs/articles/README.md`.
- `docs/presentations/`: the talk. Edit `slides.md`, then run `make slides`: the PDF and PPTX are generated. Slides quote the examples, so change both together.
- `docs/glossary.md`: one row per acronym or term. Update it when a file adds one.

## Commands

- `make format`: align tables and spacing with Prettier. It skips what `.prettierignore` lists.
- `make lint`: markdownlint. Articles have a looser config in `docs/articles/.markdownlint.json`.
- `make links`: offline link check (needs lychee).
- `make diagrams`: render `.mmd` and `.svg` sources to PNG.
- `make slides`: export the talk to PDF and PPTX.

## Conventions

- `examples/invoice-csv-export/spec.md` is quoted word for word in the AI Lounge article. Keep them the same.
- In `examples/auth-service/specs/`, the ids (`FR-n`, `AT-nn`, `T-nn`) are referenced across files. Check the references after a change.
- New text: sentence-case headings, plain words, no em dashes, no invented numbers presented as facts. The published articles keep their original wording.
- The README is about the idea. It doesn't list the articles.
