require("tokyonight").setup({
  styles = {
    comments = { italic = false },
    keywords = { italic = false },
  },
  on_highlights = function(highlights, colors)
    highlights.IblScope = { fg = colors.bg_highlight }
  end,
})

vim.cmd("colorscheme tokyonight")
