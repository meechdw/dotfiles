vim.filetype.add({ extension = { mdx = "mdx" } })

require("conform").setup({
  formatters_by_ft = {
    css = { "prettierd" },
    go = { "golangci-lint" },
    html = { "prettierd" },
    javascript = { "prettierd" },
    javascriptreact = { "prettierd" },
    json = { "prettierd" },
    jsonc = { "prettierd" },
    typescript = { "prettierd" },
    typescriptreact = { "prettierd" },
    lua = { "stylua" },
    markdown = { "prettierd" },
    mdx = { "prettierd" },
    yaml = { "prettierd" },
  },
  format_on_save = {
    timeout_ms = 500,
    lsp_format = "fallback",
  },
  formatters = {
    prettierd = { require_cwd = true },
  },
})
