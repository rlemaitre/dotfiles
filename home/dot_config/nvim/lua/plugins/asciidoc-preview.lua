-- Browser preview for asciidoc. Uses Asciidoctor.js through node, so no local asciidoctor is needed.
return {
  {
    "tigion/nvim-asciidoc-preview",
    ft = { "asciidoc" },
    build = "cd server && npm install --omit=dev --no-save",
    opts = {},
    keys = {
      { "<leader>cp", "<cmd>AsciiDocPreview<cr>", ft = "asciidoc", desc = "AsciiDoc Preview" },
      { "<leader>cP", "<cmd>AsciiDocPreviewStop<cr>", ft = "asciidoc", desc = "AsciiDoc Preview Stop" },
    },
  },
}
