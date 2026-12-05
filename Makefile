APP := pgp
BUMP ?=

.DEFAULT_GOAL := help

.PHONY: help validate fmt fmt-check lint build deploy migrate dev preview deps version clean release changelog

help: ## Show available targets
	@awk 'BEGIN {FS = ":.*##"} /^[a-zA-Z0-9_.-]+:.*##/ {printf "\033[36m%-18s\033[0m %s\n", $$1, $$2}' $(MAKEFILE_LIST)

version: ## Print the project version
	@python3 scripts/release.py --version

release: ## Prepare a patch, minor, or major release (make release BUMP=minor)
	@test -n "$(BUMP)" || { printf 'Usage: make release BUMP=patch|minor|major\n' >&2; exit 2; }
	@python3 scripts/release.py "$(BUMP)"

changelog: ## Create a missing CHANGELOG.md from Git tags and commit subjects
	@python3 scripts/release.py --bootstrap

WRANGLER ?= npx --yes wrangler@4
PRETTIER ?= npx --yes prettier@3.9.10
FORMAT_PATHS := "src/**/*.{html,css,js,json,xml,svg,md}"

validate: fmt-check lint build ## Check formatting, Worker configuration, and assets

deps: ## Check the Wrangler CLI version used by the project
	$(WRANGLER) --version

fmt: ## Format supported static assets
	$(PRETTIER) --write --no-error-on-unmatched-pattern $(FORMAT_PATHS)

fmt-check: ## Check static asset formatting
	$(PRETTIER) --check --no-error-on-unmatched-pattern $(FORMAT_PATHS)

lint: fmt-check ## Validate static assets and formatting

build: ## Validate and bundle the static Worker without deploying
	$(WRANGLER) deploy --dry-run --config wrangler.toml

dev: ## Start the static Worker locally
	$(WRANGLER) dev --config wrangler.toml

preview: ## Preview the static Worker locally
	$(WRANGLER) dev --config wrangler.toml

deploy: build ## Validate and deploy the static Worker to Cloudflare
	$(WRANGLER) deploy --config wrangler.toml

migrate: ## Static Workers do not define database migrations
	@echo 'No database migrations are defined for $(APP).'

clean: ## Remove generated Wrangler cache
	rm -rf .wrangler
