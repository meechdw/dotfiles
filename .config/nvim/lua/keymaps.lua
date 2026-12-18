vim.keymap.set("n", "<leader>j", "<C-^>")
vim.keymap.set({ "n", "v" }, "<leader>/", "<cmd>noh<cr>")
vim.keymap.set("t", "<C-ESC>", "<C-\\><C-n>")

vim.keymap.set("v", "<", "<gv")
vim.keymap.set("v", ">", ">gv")

vim.keymap.set({ "n", "v" }, "J", "<C-d>zz")
vim.keymap.set({ "n", "v" }, "K", "<C-u>zz")

vim.keymap.set("n", "<leader>sh", "<cmd>split<cr><C-w>j")
vim.keymap.set("n", "<leader>sv", "<cmd>vsplit<cr><C-w>l")

vim.keymap.set("n", "<leader>rr", "<cmd>checktime<cr>")

vim.keymap.set("n", "<leader>cp", function()
  local path = vim.fn.expand("%:.")
  vim.fn.setreg("+", path)
  vim.notify("Copied path: " .. path)
end)

vim.keymap.set("n", "<leader>w", function()
  if vim.api.nvim_win_get_config(0).relative ~= "" then
    vim.api.nvim_win_close(0, true)
    return
  end
  if vim.bo.buftype == "terminal" then
    vim.cmd("bd!")
    return
  end

  local buffers = vim.fn.getbufinfo({ buflisted = 1 })
  if #buffers <= 1 then
    vim.cmd("enew")
  else
    vim.cmd("bp | bd #")
  end
end, { desc = "Close buffer safely" })
