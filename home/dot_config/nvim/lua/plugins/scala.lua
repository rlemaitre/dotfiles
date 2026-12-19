-- The LazyVim scala extra opens the Metals commands menu with telescope, which this config does not install.
-- vim.ui.select is handled by the snacks picker.
return {
  {
    "scalameta/nvim-metals",
    keys = {
      {
        "<leader>me",
        function()
          require("metals").commands()
        end,
        desc = "Metals commands",
      },
    },
  },
}
