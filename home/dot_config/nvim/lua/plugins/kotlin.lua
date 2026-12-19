-- The fwcd kotlin_language_server bundles the Kotlin 2.1.0 compiler and cannot read libraries built with newer Kotlin.
-- Use JetBrains' kotlin-lsp instead; the Homebrew formula (see packages.yaml) provides the `kotlin-lsp` binary.
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        kotlin_language_server = { enabled = false },
        kotlin_lsp = { mason = false, cmd = { "kotlin-lsp", "--stdio" } },
      },
    },
  },
}
