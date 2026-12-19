-- Snacks explorer: show relative line numbers (absolute on the cursor line) as in files, and show dotfiles.
return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          explorer = {
            hidden = true, -- show dotfiles by default; `H` in the explorer toggles it
            win = { list = { wo = { number = true, relativenumber = true } } },
          },
        },
      },
    },
  },
}
