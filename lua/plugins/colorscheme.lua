-- [[ Colorscheme ]]
-- You can easily change to a different colorscheme.
-- Change the name of the colorscheme plugin below, and then
-- change the command under that to load whatever the name of that colorscheme is.
--
-- If you want to see what colorschemes are already installed, you can use `:Telescope colorscheme`.
--
-- `lazy = true` installs tokyonight without loading it. lazy.nvim loads it if you run `:colorscheme tokyonight`.
return {
  { 'folke/tokyonight.nvim', lazy = true },
  {
    'rose-pine/neovim',
    name = 'rose-pine',
    priority = 1000, -- Make sure to load this before all the other start plugins.
    config = function()
      ---@diagnostic disable-next-line: missing-fields
      require('rose-pine').setup {
        styles = {
          transparency = true,
        },
      }

      vim.cmd 'colorscheme rose-pine'
    end,
  },
  {
    'catppuccin/nvim',
    name = 'catppuccin',
    priority = 1000,
    config = function()
      require('catppuccin').setup { transparent_background = true, background = { dark = 'mocha' } }
      -- vim.cmd 'colorscheme catppuccin'
    end,
  },
}
