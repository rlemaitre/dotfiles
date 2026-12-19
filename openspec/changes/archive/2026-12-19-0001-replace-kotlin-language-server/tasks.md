## 1. Reproduce

- [x] 1.1 Probe script opens `Application.kt` headless and prints clients, diagnostics and a hover (before: 26
  diagnostics, incompatible-version error, client `kotlin_language_server`)

## 2. Implement

- [x] 2.1 Add `home/dot_config/nvim/lua/plugins/kotlin.lua`: disable `kotlin_language_server`, enable `kotlin_lsp`
  with `mason = false` and `cmd = { "kotlin-lsp", "--stdio" }`
- [x] 2.2 `chezmoi apply` the file and re-run the probe: client `kotlin_lsp`, no incompatible-version diagnostic
- [x] 2.3 Update the Kotlin lines in `docs/lazyvim.md`

## 3. Done

- [x] 3.1 `mise run check` passes
- [x] 3.2 Commit the OpenSpec change first, then the fix
