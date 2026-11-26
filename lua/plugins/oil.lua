-- oil.nvim: edit your filesystem like a buffer
-- https://github.com/stevearc/oil.nvim
--
-- NOTE: Everything that calls `require('oil...')` must live inside `config`.
--  lazy.nvim reads this file at startup *before* installing/loading plugins,
--  so requiring oil at the top level fails with "module 'oil.actions' not found".

-- helper function to parse output
local function parse_output(proc)
  local result = proc:wait()
  local ret = {}
  if result.code == 0 then
    for line in vim.gsplit(result.stdout, '\n', { plain = true, trimempty = true }) do
      -- Remove trailing slash
      line = line:gsub('/$', '')
      ret[line] = true
    end
  end
  return ret
end

-- build git status cache
local function new_git_status()
  return setmetatable({}, {
    __index = function(self, key)
      local in_repo = vim.system({ 'git', 'rev-parse', '--is-inside-work-tree' }, { cwd = key, text = true }):wait().code == 0
      local ignore_proc = vim.system({ 'git', 'ls-files', '--ignored', '--exclude-standard', '--others', '--directory' }, {
        cwd = key,
        text = true,
      })
      local tracked_proc = vim.system({ 'git', 'ls-tree', 'HEAD', '--name-only' }, {
        cwd = key,
        text = true,
      })
      local ret = {
        in_repo = in_repo,
        ignored = parse_output(ignore_proc),
        tracked = parse_output(tracked_proc),
      }

      rawset(self, key, ret)
      return ret
    end,
  })
end

return {
  'stevearc/oil.nvim',
  -- mini.icons is already set up in lua/plugins/mini.lua (part of mini.nvim)
  dependencies = { 'nvim-mini/mini.nvim' },
  -- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations.
  lazy = false,
  config = function()
    local git_status = new_git_status()

    -- Clear git status cache on refresh
    local refresh = require('oil.actions').refresh
    local orig_refresh = refresh.callback
    refresh.callback = function(...)
      git_status = new_git_status()
      orig_refresh(...)
    end

    ---@module 'oil'
    ---@type oil.SetupOpts
    require('oil').setup {
      view_options = {
        is_hidden_file = function(name, bufnr)
          local dir = require('oil').get_current_dir(bufnr)
          local is_dotfile = vim.startswith(name, '.') and name ~= '..'
          -- if no local directory (e.g. for ssh connections), just hide dotfiles
          if not dir then return is_dotfile end
          -- outside a git repo, show everything (including dotfiles)
          if not git_status[dir].in_repo then return false end
          -- dotfiles are considered hidden unless tracked
          if is_dotfile then
            return not git_status[dir].tracked[name]
          else
            -- Check if file is gitignored
            return git_status[dir].ignored[name]
          end
        end,
      },
    }

    vim.keymap.set('n', '-', '<CMD>Oil<CR>', { desc = 'Open parent directory' })
  end,
}
