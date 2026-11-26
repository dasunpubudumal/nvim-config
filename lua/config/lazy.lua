-- [[ Install `lazy.nvim` plugin manager ]]
--  See `:help lazy.nvim.txt` or https://github.com/folke/lazy.nvim for more info
--
--  To check the current status of your plugins, run
--    :Lazy
--
--  You can press `?` in that menu for help. Use `:q` to close the window.
--
--  To update plugins, run
--    :Lazy update
--
--  Plugin versions are pinned in `lazy-lock.json` at the root of this config.
--  Commit it to keep the same plugin versions across machines.
local lazypath = vim.fn.stdpath 'data' .. '/lazy/lazy.nvim'
if not vim.uv.fs_stat(lazypath) then
  local lazyrepo = 'https://github.com/folke/lazy.nvim.git'
  local out = vim.fn.system { 'git', 'clone', '--filter=blob:none', '--branch=stable', lazyrepo, lazypath }
  if vim.v.shell_error ~= 0 then error('Error cloning lazy.nvim:\n' .. out) end
end
vim.opt.rtp:prepend(lazypath)

-- [[ Plugin specs ]]
-- Every file in `lua/plugins/` returns a lazy.nvim "plugin spec" (or a list of specs),
-- and `{ import = 'plugins' }` below loads all of them. To add a plugin, create a
-- new file there, e.g. `lua/plugins/oil.lua`, that returns its spec.
--
-- A spec is a table whose first item is the plugin's GitHub `owner/repo`. Useful keys:
--  opts = { ... }           -- passed to `require('<plugin>').setup(opts)` for you
--  config = function() end  -- your own setup code, run after the plugin loads
--  dependencies = { ... }   -- plugins that must be loaded first
--  version / branch         -- pin to a version range (e.g. '1.*') or a branch
--  build = '...'            -- command to run after the plugin is installed or updated
--  event / cmd / keys / ft  -- lazy-load on an event, command, keypress or filetype
--  enabled = false          -- turn a plugin off without deleting its file
--
-- See `:help lazy.nvim-🔌-plugin-spec`
require('lazy').setup({
  spec = {
    { import = 'plugins' },

    -- NOTE: Next step on your Neovim journey: Add/Configure additional plugins for Kickstart
    --
    --  Here are some example plugins that I've included in the Kickstart repository
    --  (in `lua/kickstart/plugins/`). Uncomment any of the lines below to enable them
    --  (you will need to restart nvim).
    --
    -- require 'kickstart.plugins.debug',
    -- require 'kickstart.plugins.indent_line',
    -- require 'kickstart.plugins.lint',
    require 'kickstart.plugins.autopairs',
    -- require 'kickstart.plugins.neo-tree',
  },
  -- Use your colorscheme while lazy.nvim installs plugins on first start
  install = { colorscheme = { 'rose-pine' } },
})
