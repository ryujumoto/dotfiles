vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })

vim.lsp.config("*", {
  capabilities = require("blink.cmp").get_lsp_capabilities(),
})

-- Each server needs its binary in extraPackages in neovim.nix.
vim.lsp.enable({
  "vtsls",
})

vim.diagnostic.config({
  severity_sort = true,
  virtual_lines = { current_line = true },
  float = { source = true },
})

