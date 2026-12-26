## Decisions (Raph, this session)

- Toolchain from the mise `github:anomalyco/blood` backend, as the install policy ranks it. Fallback, if the archive's
  `std-store/` does not work from mise's install dir: Blood's `install.sh` in a pinned `run_onchange` script.
- Scope: toolchain, skill and LazyVim. OpenSpec change and docs included.

## Facts checked

- Release 0.0.23 asset `blood-0.0.23-macos-arm64.tar.gz` matches `SHA256SUMS.txt`; it holds `blood`, `blood-dev`,
  `std-store/`, `share/`. Needs Clang 16+: Xcode's is 21.
- Skill: `skills/blood/SKILL.md` in the repo; text says "The `v0.0.23` snapshot matches the syntax below".
- Neovim is 0.13 and nvim-treesitter is on `main`, so the parser registers in a `User TSUpdate` autocmd; the nvim
  runtime comes from `{ "anomalyco/blood", rtp = "editors/nvim" }` in lazy.nvim, as Blood's guide says.
- The language server is read-only (diagnostics, hover, definition, symbols, folds): no format, rename or references.

## Per-machine

`blood.lua` is listed in `.chezmoiignore` for every machine except athena. The mise and skill entries go in the
`athena` data sections.

## Risks

- Blood's guide uses `rtp = "editors/nvim"`, which is not a lazy.nvim option, and a lazy clone of the repo is 316 MB.
  So the six runtime files are copied at v0.0.23 and ignored on nabla; re-copy them when the pin moves.
- Pre-alpha: syntax and the server change between releases.
