# renovate-config

The org-wide Renovate config for the rattlery org, inherited by every repo. Private. Read ../docs/standards.md (in hq) first.

## Where things are

| Path | What |
| --- | --- |
| org-inherited-config.json | The org-wide config Renovate inherits. |
| rattle.json | The `rattle` preset for projects that depend on Rattlery packages. |
| .config/ | Lint configs, copied from the org's shared set. |

The two JSON files stay at the root because Renovate reads presets there.

## Commands

- `make gate` runs every check. The pre-push hook runs it.

## Hard rules

- Repos carry no Renovate file. Nothing public names a private repo.
- Plain commit subjects: capital first letter, no trailing full stop, at most 72 characters.
- Never skip a hook and never point git at another hooks folder.
