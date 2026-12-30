# Docs-only project: Markdown articles, examples and diagrams.
MMD := $(shell find docs -name '*.mmd')
SVG := $(shell find docs -name '*.svg')
NAME := markdown-the-new-programing-language

.PHONY: help diagrams format lint links slides check

help: ## Show targets
	@grep -E '^[a-z-]+:.*## ' $(MAKEFILE_LIST) | awk -F':.*## ' '{printf "  %-10s %s\n", $$1, $$2}'

diagrams: ## Render all Mermaid and SVG sources to PNG next to their source
	@for f in $(MMD); do npx -y @mermaid-js/mermaid-cli -i "$$f" -o "$${f%.mmd}.png" -b white; done
	@for f in $(SVG); do rsvg-convert -z 2 -b white "$$f" -o "$${f%.svg}.png"; done

format: ## Format Markdown (published copies are skipped, see .prettierignore)
	npx -y prettier --prose-wrap preserve --embedded-language-formatting=off --write "**/*.md"

lint: ## Lint Markdown
	npx -y markdownlint-cli2 "**/*.md" "#node_modules"

links: ## Check relative links between Markdown files (offline, needs lychee)
	lychee --offline --no-progress --hidden "**/*.md"

slides: ## Export the deck to PDF (Speaker Deck) and editable PPTX (Google Slides, Keynote)
	npx -y @marp-team/marp-cli docs/presentations/slides.md --pdf --allow-local-files -o docs/presentations/$(NAME).pdf </dev/null
	uv run -q --with python-pptx --with pillow docs/presentations/build_pptx.py

check: lint links ## Run all checks
