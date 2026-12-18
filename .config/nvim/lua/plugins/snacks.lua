require("snacks").setup({
  terminal = {},
  explorer = { enabled = true },
  picker = {
    actions = {
      find_files = function(_, item)
        require("fff").find_files_in_dir(Snacks.picker.util.dir(item))
      end,
      live_grep = function(_, item)
        require("fff").find_files_in_dir(Snacks.picker.util.dir(item))
      end
    },
    sources = {
      explorer = {
        hidden = true,
        ignored = true,
        win = {
          list = {
            keys = {
              ["<leader>ff"] = "fff_find_files",
              ["<leader>fg"] = "fff_live_grep",
            }
          }
        }
      }
    }
  }
})

vim.keymap.set("n", "<leader>e", function() Snacks.explorer() end)
