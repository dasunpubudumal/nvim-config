-- [[ Colorscheme ]]
-- You can easily change to a different colorscheme.
-- Change the name of the colorscheme plugin below, and then
-- change the command under that to load whatever the name of that colorscheme is.
--
-- If you want to see what colorschemes are already installed, you can use `:Telescope colorscheme`.
--
-- `lazy = true` installs tokyonight without loading it. lazy.nvim loads it if you run `:colorscheme tokyonight`.
return {
  {
    'thesimonho/kanagawa-paper',
    branch = 'neovim',
    lazy = false,
    priority = 1000,
    opts = {}, -- your configuration
    config = function(_, opts)
      require('kanagawa-paper').setup(opts)
      -- vim.cmd.colorscheme 'kanagawa-paper-ink'
    end,
  },
  {
    'Aejkatappaja/cendre',
    -- config = function() vim.cmd 'colorscheme cendre' end,
  },
  {
    'datsfilipe/vesper.nvim',
    config = function()
      require('vesper').setup {}
      -- vim.cmd 'colorscheme vesper'
    end,
  },
  {
    'vague-theme/vague.nvim',
    config = function()
      require('vague').setup {}
      -- vim.cmd 'colorscheme vague'
    end,
  },
  {
    'mitander/flume.nvim',
    version = '*',
    lazy = false,
    priority = 1000,
    config = function()
      vim.opt.termguicolors = true
      -- require('flume').setup { schema = 'mira' }

      -- vim.cmd 'colorscheme flume'
    end,
  },
  {
    'rebelot/kanagawa.nvim',
    config = function()
      -- Default optionse
      require('kanagawa').setup {
        compile = false, -- enable compiling the colorscheme
        undercurl = true, -- enable undercurls
        commentStyle = { italic = true },
        functionStyle = {},
        keywordStyle = { italic = true },
        statementStyle = { bold = true },
        typeStyle = {},
        transparent = false, -- do not set background color
        dimInactive = false, -- dim inactive window `:h hl-NormalNC`
        terminalColors = true, -- define vim.g.terminal_color_{0,17}
        colors = { -- add/modify theme and palette colors
          palette = {},
          theme = { wave = {}, lotus = {}, dragon = {}, all = {} },
        },
        overrides = function(colors) -- add/modify highlights
          return {}
        end,
        theme = 'wave', -- Load "wave" theme
        background = { -- map the value of 'background' option to a theme
          dark = 'wave', -- try "dragon" !
          light = 'lotus',
        },
      }

      -- setup must be called before loading
      -- vim.cmd 'colorscheme kanagawa'
    end,
  },
  {
    'folke/tokyonight.nvim',
    lazy = true,
    config = function()
      -- vim.cmd 'colorscheme posterpole'
    end,
  },
  {
    'ilof2/posterpole.nvim',
    priority = 1000,
    config = function()
      local posterpole = require 'posterpole'

      posterpole.setup {
        -- config here
        -- transparent = true,
      }
      -- vim.cmd 'colorscheme posterpole'
    end,
  },
  {
    'rose-pine/neovim',
    name = 'rose-pine',
    priority = 1000, -- Make sure to load this before all the other start plugins.
    config = function()
      ---@diagnostic disable-next-line: missing-fields
      require('rose-pine').setup {
        styles = {
          -- transparency = true,
        },
        variant = 'auto', -- auto, main, moon, or dawn
        dark_variant = 'main', -- main, moon, or dawn
        dim_inactive_windows = false,
        extend_background_behind_borders = true,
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
