# no-long-comments

Fails a pull request or push that adds three or more comment lines in a row
(`//` or `#`). Lines starting with `#[` or `#!` are not counted, and only `//`
counts in C-family, Rust, Go, JavaScript, TypeScript and CSS files. In Rust
files only, a rustdoc section heading (`# Errors`, `# Panics`, `# Safety` or
`# Examples` after `///` or `//!`) is not counted and splits the lines around
it into separate blocks. Comment blocks that are already on the base commit do not fail. It runs [Opengrep](https://github.com/opengrep/opengrep)
with the rule in [rules.yaml](rules.yaml).

Use at your own risk.

## Usage

```yaml
name: Long comments

on:
  push:
    branches: [main]
  pull_request:

permissions: {}

jobs:
  long-comments:
    runs-on: ubuntu-latest
    timeout-minutes: 5
    permissions:
      contents: read
    steps:
      - uses: actions/checkout@v7
        with:
          persist-credentials: false
          fetch-depth: 0
      - uses: chaotic-ground/no-long-comments@<commit SHA>  # vX.Y.Z
```

`fetch-depth: 0` is needed so the baseline commit is in the clone. Pin the
commit SHA of a [release](https://github.com/chaotic-ground/no-long-comments/releases);
there is no moving `v1` tag.

## Inputs

| Name | Default | Meaning |
| --- | --- | --- |
| `baseline` | `auto`: the current base of the pull request, or the commit before the push | Only blocks added since this commit fail. Empty scans the whole tree. |
| `exclude` | | Newline-separated path globs to skip. `*.md` and `*.markdown` are always skipped. |

Opengrep's default ignore list (`dist/`, `node_modules/` and the like) also
applies. Generated files elsewhere are a common thing to exclude:

```yaml
      - uses: chaotic-ground/no-long-comments@<commit SHA>  # vX.Y.Z
        with:
          exclude: |
            generated/
```

The rule comes from femiwiki/.github's long-comments workflow.
