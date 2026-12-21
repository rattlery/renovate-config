# renovate-config

Org-wide Renovate preset for every Rattlery repo, applied by inheritance.

- One grouped update PR each Monday before 6, Europe/Zurich time. Lock files refresh on Tuesday.
- Go modules, GitHub Actions and tool versions in Makefiles are covered.
- Actions and images are pinned by digest, with the version kept as a comment.
- Nothing merges by itself.

Repos need no Renovate file.

## Rattle projects

Projects that depend on Rattlery packages through Bazel extend the `rattle` preset in their own `renovate.json`:

    {
      "extends": ["github>rattlery/renovate-config:rattle"]
    }

Renovate then reads `bazel_dep(name = "rtly_<owner>_<name>", ...)` lines in `MODULE.bazel` and proposes new versions from the Rattlery registry at https://rattlery.dev/bcr. The preset groups them in one PR.

`rtly.lock` records an archive hash and log position beside each version, so a bot cannot edit it by hand. Refresh it with `rtly update`, then run `rtly verify`. Validate a change with:

    npx --yes --package renovate -- renovate-config-validator --strict org-inherited-config.json
