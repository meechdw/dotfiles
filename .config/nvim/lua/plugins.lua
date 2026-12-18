vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == "fff" and (kind == "install" or kind == "update") then
      if not ev.data.active then
        vim.cmd.packadd("fff")
      end
      require("fff.download").download_or_build_binary()
    end
  end,
})

vim.pack.add({
  "https://github.com/tpope/vim-fugitive",
  "https://github.com/windwp/nvim-autopairs",
  "https://github.com/stevearc/conform.nvim",
  "https://github.com/folke/flash.nvim",
  "https://github.com/dmtrKovalenko/fff",
  "https://github.com/nvim-lualine/lualine.nvim",
  "https://github.com/echasnovski/mini.icons",
  "https://github.com/stevearc/oil.nvim",
  "https://github.com/stevearc/snacks.nvim",
  "https://github.com/folke/tokyonight.nvim",
  "https://github.com/saghen/blink.lib",
  "https://github.com/saghen/blink.cmp",
  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/williamboman/mason.nvim",
  "https://github.com/williamboman/mason-lspconfig.nvim",
  "https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim",
  "https://github.com/folke/lazydev.nvim",
  "https://github.com/nvim-treesitter/nvim-treesitter",
  "https://github.com/lukas-reineke/indent-blankline.nvim",
  "https://github.com/MeanderingProgrammer/render-markdown.nvim",
})

local plugins_dir = vim.fn.stdpath("config") .. "/lua/plugins"
local plugin_files = vim.fn.readdir(plugins_dir)

for _, file in ipairs(plugin_files) do
  if file:match("%.lua$") then
    local module = file:gsub("%.lua$", "")
    require("plugins." .. module)
  end
end
