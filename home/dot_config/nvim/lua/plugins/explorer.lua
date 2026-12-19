-- Show relative line numbers (absolute on the cursor line) in the snacks explorer, as in files.
return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          explorer = {
            win = { list = { wo = { number = true, relativenumber = true } } },
          },
        },
      },
    },
  },
}
