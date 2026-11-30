-- [[ Fuzzy Finder (files, lsp, etc) ]]
--
-- Telescope is a fuzzy finder that comes with a lot of different things that
-- it can fuzzy find! It's more than just a "file finder", it can search
-- many different aspects of Neovim, your workspace, LSP, and more!
--
-- There are lots of other alternative pickers (like snacks.picker, or fzf-lua)
-- so feel free to experiment and see what you like!
--
-- The easiest way to use Telescope, is to start by doing something like:
--  :Telescope help_tags
--
-- After running this command, a window will open up and you're able to
-- type in the prompt window. You'll see a list of `help_tags` options and
-- a corresponding preview of the help.
--
-- Two important keymaps to use while in Telescope are:
--  - Insert mode: <c-/>
--  - Normal mode: ?
--
-- This opens a window that shows you all of the keymaps for the current
-- Telescope picker. This is really useful to discover what Telescope can
-- do as well as how to actually do it!
local focus_preview = function(prompt_bufnr)
  local action_state = require 'telescope.actions.state'
  local picker = action_state.get_current_picker(prompt_bufnr)
  local prompt_win = picker.prompt_win
  local previewer = picker.previewer
  local winid = previewer.state.winid
  local bufnr = previewer.state.bufnr
  vim.keymap.set('n', '<Tab>', function() vim.cmd(string.format('noautocmd lua vim.api.nvim_set_current_win(%s)', prompt_win)) end, { buffer = bufnr })
  vim.cmd(string.format('noautocmd lua vim.api.nvim_set_current_win(%s)', winid))
  -- api.nvim_set_current_win(winid)
end

return {
  {
    'nvim-telescope/telescope.nvim',
    version = '*',
    config = function()
      local telescope = require 'telescope'
      local builtin = require 'telescope.builtin'
      telescope.setup {
        defaults = {
          mappings = {
            n = {
              ['<Tab>'] = focus_preview,
            },
          },
          -- Lua patterns: anchor to whole directory names so `.git/` is hidden
          -- but `.gitignore`, `.github/`, `.pre-commit-config.yaml` still show.
          file_ignore_patterns = {
            '^node_modules/', '/node_modules/',
            '^%.venv/', '/%.venv/',
            '^%.git/', '/%.git/',
          },
        },
        pickers = {
          find_files = {
            find_command = {
              'rg', '--files', '--hidden', '--color', 'never', '--no-require-git',
              '--glob', '!**/.git/*',
              '--glob', '!**/.venv/*',
              '--glob', '!**/node_modules/*',
            },
            layout_config = {
              height = 0.70,
            },
          },
        },
      }
      -- Keymaps
      vim.keymap.set('n', '<leader>ff', builtin.find_files, {
        desc = 'Telescope find files',
      })
      vim.keymap.set('n', '<leader>fg', builtin.live_grep, {
        desc = 'Telescope live grep',
      })
      vim.keymap.set('n', '<leader>fb', builtin.buffers, {
        desc = 'Telescope buffers',
      })

      vim.keymap.set('n', '<leader>fh', builtin.help_tags, {
        desc = 'Telescope help tags',
      })
      vim.keymap.set('n', '<leader>/', builtin.live_grep, {
        desc = 'Telescope live grep',
      })
    end,
    dependencies = {
      'nvim-lua/plenary.nvim',
      -- optional but recommended
      { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    },
  },
}
