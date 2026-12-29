<!-- markdownlint-disable MD033 -- centred header needs inline HTML -->
<h1 align="center">
  <img src=".github/logo.svg" width="72" alt="Rattlery"><br>
  renovate-config
</h1>

<p align="center">Shared Renovate settings for the Rattlery repos, and the rattle preset that updates Rattlery packages in your project.</p>

<p align="center">
  <a href="https://github.com/rattlery/renovate-config/actions/workflows/ci.yml"><img alt="CI" src="https://img.shields.io/github/actions/workflow/status/rattlery/renovate-config/ci.yml?branch=main&style=flat&label=CI"></a>
  <a href="https://github.com/rattlery/renovate-config/actions/workflows/codeql.yml"><img alt="CodeQL" src="https://img.shields.io/github/actions/workflow/status/rattlery/renovate-config/codeql.yml?branch=main&style=flat&label=CodeQL"></a>
  <a href="https://scorecard.dev/viewer/?uri=github.com/rattlery/renovate-config"><img alt="OpenSSF Scorecard" src="https://img.shields.io/ossf-scorecard/github.com/rattlery/renovate-config?style=flat&label=OpenSSF%20Scorecard"></a>
  <a href="LICENSE"><img alt="Licence" src="https://img.shields.io/badge/licence-Apache--2.0-blue?style=flat"></a>
</p>

If your [Rattle](https://github.com/anthropics/rattle) project depends on [Rattlery](https://rattlery.dev) packages through Bazel, extend the `rattle` preset in your `renovate.json`:

```json
{
  "extends": ["github>rattlery/renovate-config:rattle"]
}
```

Renovate then reads the `rtly_` lines of `bazel_dep` in `MODULE.bazel` and proposes new versions from <https://rattlery.dev/bcr>, grouped in one pull request. A bot cannot edit `rtly.lock`, so run `rtly update` and then `rtly verify` on that pull request.

`org-inherited-config.json` holds the settings every Rattlery repo inherits.

[Docs](https://rattlery.dev) · [rtly](https://github.com/rattlery/rtly) · [Security policy](.github/SECURITY.md)

Licensed under Apache-2.0.
