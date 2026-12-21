<!-- markdownlint-disable MD033 -- centred header needs inline HTML -->
<h1 align="center">
  <img src=".github/logo.svg" width="72" alt="Rattlery"><br>
  renovate-config
</h1>

<p align="center">Org-wide Renovate preset for every Rattlery repo, applied by inheritance.</p>

<p align="center">
  <a href="https://rattlery.dev"><img alt="rattlery.dev" src="https://img.shields.io/badge/rattlery.dev-open-15231D?style=flat"></a>
</p>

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

Renovate then reads `bazel_dep(name = "rtly_<owner>_<name>", ...)` lines in `MODULE.bazel` and proposes new versions from the Rattlery registry at <https://rattlery.dev/bcr>. The preset groups them in one PR.

`rtly.lock` records an archive hash and log position beside each version, so a bot cannot edit it by hand. Refresh it with `rtly update`, then run `rtly verify`. Validate a change with:

    npx --yes --package renovate -- renovate-config-validator --strict org-inherited-config.json
