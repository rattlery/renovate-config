# renovate-config

Org-wide Renovate preset for every Rattlery repo, applied by inheritance.

- One grouped update PR each Monday before 6, Europe/Zurich time. Lock files refresh on Tuesday.
- Go modules, GitHub Actions and tool versions in Makefiles are covered.
- Actions and images are pinned by digest, with the version kept as a comment.
- Nothing merges by itself.

Repos need no Renovate file. Validate a change with:

    npx --yes --package renovate -- renovate-config-validator --strict org-inherited-config.json
