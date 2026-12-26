## Why

Raph wants to write Blood (`github.com/anomalyco/blood`, a systems language) on athena, with coding-agent support and
LazyVim support. Blood's README asks the agent to "set up Blood and read its skill".

## What Changes

- Install the Blood toolchain 0.0.23 (macOS arm64) from mise's `github:` backend, on athena only.
- Install Blood's agent skill `blood` (`gh_skills`, pin `v0.0.23`, the tag its text says it matches), on athena only.
- Add `lua/plugins/blood.lua` to the LazyVim config, on athena only: filetype and indent runtime from
  `editors/nvim`, the `blood` tree-sitter parser, highlight and folds, and the `blood lsp` server.
- Document the setup in `docs/lazyvim.md` and `docs/tool-descriptions.yaml` (`docs/tools.md` is regenerated).

## Capabilities

### New Capabilities

- `blood-athena`: Blood toolchain, agent skill and Neovim support on athena.

### Modified Capabilities

None.

## Impact

- Files: `home/.chezmoidata/packages.yaml`, `home/.chezmoiignore`, new `home/dot_config/nvim/lua/plugins/blood.lua`,
  `docs/`.
- Blood is pre-alpha with no back-compat: every bump of the pin needs a read of its changelog.
- Out of scope: nabla-mac-raphael, Blood's other editors, formatting (the server has none yet).
- Rollback: delete the three entries and the plugin file, `mise uninstall github:anomalyco/blood`, delete
  `~/.claude/skills/blood`.
