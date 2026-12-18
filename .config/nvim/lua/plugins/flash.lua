local flash = require("flash")

flash.setup({
  modes = {
    char = { enabled = false },
  },
})

vim.keymap.set({ "n", "v", "x", "o" }, "s", flash.jump)
vim.keymap.set({ "n", "v", "x", "o" }, "T", flash.treesitter)
