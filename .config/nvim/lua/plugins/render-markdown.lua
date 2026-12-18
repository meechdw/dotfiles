require("render-markdown").setup({
  ignore = function(buf)
    local buftype = vim.bo[buf].buftype
    if buftype == "" then
      return true
    end
    return false
  end,
})
