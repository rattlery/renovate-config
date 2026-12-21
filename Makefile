.PHONY: gate

gate:
	npx --yes --package renovate -- renovate-config-validator --strict org-inherited-config.json rattle.json
	markdownlint-cli2 --config .config/markdownlint.jsonc "**/*.md"
	typos --config .config/typos.toml
