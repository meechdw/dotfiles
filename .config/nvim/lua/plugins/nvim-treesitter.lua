vim.api.nvim_create_autocmd("FileType", {
  callback = function(args)
    pcall(vim.treesitter.start, args.buf)
  end,
})

require("nvim-treesitter").install({
  "bash",
  "c",
  "cmake",
  "cpp",
  "css",
  "dockerfile",
  "go",
  "html",
  "javascript",
  "jsdoc",
  "json",
  "lua",
  "make",
  "markdown",
  "nix",
  "ruby",
  "rust",
  "sql",
  "svelte",
  "scala",
  "templ",
  "tsx",
  "typescript",
  "yaml",
  "zig",
})
