# Docs-only project: Markdown articles, examples and diagrams.
MMD := $(shell find docs -name '*.mmd')

.PHONY: help diagrams format lint links check

help: ## Show targets
	@grep -E '^[a-z-]+:.*## ' $(MAKEFILE_LIST) | awk -F':.*## ' '{printf "  %-10s %s\n", $$1, $$2}'

diagrams: ## Render all Mermaid sources to PNG next to their source
	@for f in $(MMD); do npx -y @mermaid-js/mermaid-cli -i "$$f" -o "$${f%.mmd}.png" -b white; done

format: ## Format Markdown (published copies are skipped, see .prettierignore)
	npx -y prettier --prose-wrap preserve --embedded-language-formatting=off --write "**/*.md"

lint: ## Lint Markdown
	npx -y markdownlint-cli2 "**/*.md" "#node_modules"

links: ## Check relative links between Markdown files (offline, needs lychee)
	lychee --offline --no-progress --hidden "**/*.md"

check: lint links ## Run all checks
