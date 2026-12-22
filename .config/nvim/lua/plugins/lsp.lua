local servers = {
  "cssls",
  "golangci_lint_ls",
  "gopls",
  "html",
  "jsonls",
  "lua_ls",
  "rust_analyzer",
  "taplo",
  "ts_ls",
  "yamlls",
  "zls",
}

require("mason").setup()

require("mason-lspconfig").setup({ ensure_installed = servers })

require("mason-tool-installer").setup({
  ensure_installed = {
    "stylua",
    "prettierd",
  },
})

local capabilities = { capabilities = require("blink.cmp").get_lsp_capabilities() }

for _, server in ipairs(servers) do
  vim.lsp.config(server, capabilities)
  vim.lsp.enable(server)
end

vim.keymap.set("n", "gd", vim.lsp.buf.definition)
vim.keymap.set("n", "fr", vim.lsp.buf.references)
vim.keymap.set("n", "rn", vim.lsp.buf.rename)

vim.keymap.set("n", "<C-k>", function()
  vim.lsp.buf.hover({ max_width = 100 })
end)
