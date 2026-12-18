local fff = require("fff")

vim.keymap.set("n", "<leader>ff", fff.find_files)
vim.keymap.set("n", "<leader>fg", fff.live_grep)

vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    if vim.api.nvim_buf_get_name(0) == "" and not vim.bo.modified then
      fff.find_files()
    end
  end,
})
