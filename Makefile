.PHONY: gate

gate:
	npx --yes --package renovate -- renovate-config-validator --strict org-inherited-config.json rattle.json
