# renovate-config

The org-wide Renovate config for the rattlery org, inherited by every repo, and the `rattle` preset. Public under Apache-2.0, so write every file as public.

## Where things are

| Path | What |
| --- | --- |
| org-inherited-config.json | The org-wide config Renovate inherits. |
| rattle.json | The `rattle` preset for projects that depend on Rattlery packages. |
| .config/ | Lint configs. |
| .github/ | Community files and the CI workflows. |

The two JSON files stay at the root because Renovate reads presets there.

## Commands

- `make gate` runs every check. The pre-push hook and CI run it.

## Hard rules

- No local paths and no private repo names in any file.
- Repos carry no Renovate file.
- Commit subjects are Conventional Commits.
- Never skip a hook and never point git at another hooks folder.
