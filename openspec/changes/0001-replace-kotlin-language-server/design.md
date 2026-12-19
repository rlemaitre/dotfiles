## Decision

Reuse the Homebrew `kotlin-lsp` binary and configure `kotlin_lsp` in a LazyVim plugin spec. No new install channel,
no wrapper script.

## Alternatives

- Keep `kotlin_language_server` and ignore the errors: hover and definitions stay unreliable on recent dependencies.
- Install `kotlin-lsp` from mise (`aqua:Kotlin/kotlin-lsp`): the same tool would then live in two channels, which
  the install policy forbids.
