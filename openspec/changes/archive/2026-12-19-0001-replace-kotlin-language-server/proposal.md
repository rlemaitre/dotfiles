## Why

Hover, go to definition and diagnostics in Neovim fail on the Kotlin projects whose dependencies are built with a
recent Kotlin. On `golfcoach/backend` (Kotlin 2.3.10) the language server reports 26 diagnostics on `Application.kt`,
among them `Class 'io.ktor.server.netty.Netty' was compiled with an incompatible version of Kotlin. The actual
metadata version is 2.3.0, but the compiler version 2.1.0 …` and `Unresolved reference: toBoolean`.

## Root cause

LazyVim's `lang.kotlin` extra runs `kotlin_language_server` 1.3.13 (fwcd), installed by Mason. It bundles the
Kotlin 2.1.0 compiler and has had no release since 2025-01-18. A 2.1.0 compiler cannot read 2.3.0 metadata, so the
whole project classpath fails to resolve.

## What Changes

- Disable `kotlin_language_server` in Neovim.
- Enable `kotlin_lsp` (JetBrains' official Kotlin language server) with `mason = false`. It is the
  `jetbrains/utils/kotlin-lsp` Homebrew formula this repo already installs for Claude Code (`271.3588.0-EAP`), so no
  package is added or moved.
- Override the `kotlin_lsp` command to `kotlin-lsp --stdio`: the lspconfig default calls `intellij-server`, which is
  not on the PATH.
- Update the Kotlin section of `docs/lazyvim.md` and the cheatsheet if a key changes (none is expected).

## Capabilities

### New Capabilities

- `neovim-kotlin`: Kotlin language support in Neovim resolves dependencies built with the project's Kotlin version.

### Modified Capabilities

None.

## Impact

- New file `home/dot_config/nvim/lua/plugins/kotlin.lua`; edited `docs/lazyvim.md`.
- Risks: the server is an early-stage EAP and its builds expire, so `brew upgrade` must keep it current (already
  noted in `docs/tool-descriptions.yaml`). It was not tested on Raph's projects before this change.
- Rollback: delete `kotlin.lua`; LazyVim then uses `kotlin_language_server` again.
- `ktlint` formatting and linting are unchanged: they do not depend on the language server.
