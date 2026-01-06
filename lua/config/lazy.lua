local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

require("lazy").setup({
  spec = {
    { import = "plugins" },

    -- 1. Colorizer
    { "catgoose/nvim-colorizer.lua", event = "BufReadPre", opts = {} },

    -- 2. Smear Cursor
    { "sphamba/smear-cursor.nvim", opts = {} },

    -- 3. Nvim Tree
    {
      "nvim-tree/nvim-tree.lua",
      version = "*",
      lazy = false,
      dependencies = { "nvim-tree/nvim-web-devicons" },
      config = function()
        require("nvim-tree").setup {}
      end,
    },

    -- 4. Neoscroll
    { "karb94/neoscroll.nvim", opts = {} },

    -- 5. Treesitter (JAVA HIGHLIGHTING)
    {
      "nvim-treesitter/nvim-treesitter",
      build = ":TSUpdate",
      config = function()
        require("nvim-treesitter.configs").setup({
          ensure_installed = { "java", "lua", "vim", "vimdoc" },
          sync_install = false,
          highlight = { enable = true },
          indent = { enable = true },
        })
      end,
    },
-- 6. Kanagawa Theme
    {
      "rebelot/kanagawa.nvim",
      priority = 1000, -- Ensure this loads before other plugins
      config = function()
        -- This command actually turns the theme on
        vim.cmd("colorscheme kanagawa")
      end,
    },
  },
  install = { colorscheme = { "habamax" } },
  checker = { enabled = true },
})
