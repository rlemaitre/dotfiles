-- Blood (github.com/anomalyco/blood), athena only (see .chezmoiignore). Setup follows editors/nvim/README.md of the
-- Blood repo. The `blood lsp` server is read-only: diagnostics, hover, definition, symbols and folds.
-- Filetype detection, indent, comments and tree-sitter queries are copies of editors/nvim at v0.0.23 (MIT, Anomaly):
-- ftdetect/, ftplugin/, indent/, lua/blood/ and queries/blood/. Re-copy them when the blood pin changes.
return {
  {
    "nvim-treesitter/nvim-treesitter",
    init = function()
      vim.api.nvim_create_autocmd("User", {
        pattern = "TSUpdate",
        callback = function()
          require("nvim-treesitter.parsers").blood = {
            install_info = { url = "https://github.com/anomalyco/tree-sitter-blood" },
          }
        end,
      })
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "blood",
        callback = function()
          vim.treesitter.start()
          vim.wo[0][0].foldmethod = "expr"
          vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
          vim.wo[0][0].foldlevel = 99
        end,
      })
    end,
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      table.insert(opts.ensure_installed, "blood")
    end,
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        blood = {
          mason = false,
          cmd = { "blood", "lsp" },
          filetypes = { "blood" },
          root_dir = function(bufnr, on_dir)
            local name = vim.api.nvim_buf_get_name(bufnr)
            local root = vim.fs.root(name, "workspace.blood") or vim.fs.root(name, "package.blood") or vim.fs.root(name, ".git")
            if root then
              on_dir(root)
            end
          end,
        },
      },
    },
  },
}
