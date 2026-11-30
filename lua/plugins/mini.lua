-- [[ mini.nvim ]]
--  A collection of various small independent plugins/modules
return {
  'nvim-mini/mini.nvim',
  -- Provides the treesitter queries (@function.outer, @class.inner, ...) used by mini.ai below
  dependencies = { { 'nvim-treesitter/nvim-treesitter-textobjects', branch = 'main' } },
  config = function()
    -- If a nerd font is available, load the icons module for pretty icons in various plugins.
    if vim.g.have_nerd_font then
      require('mini.icons').setup()
      -- Used for backwards compatibility with plugins that require `nvim-web-devicons` (e.g. telescope.nvim)
      MiniIcons.mock_nvim_web_devicons()
    end

    -- Better Around/Inside textobjects
    --
    -- Examples:
    --  - va)  - [V]isually select [A]round [)]paren
    --  - yiiq - [Y]ank [I]nside [I]+1 [Q]uote
    --  - ci'  - [C]hange [I]nside [']quote
    local spec_ts = require('mini.ai').gen_spec.treesitter
    require('mini.ai').setup {
      custom_textobjects = {
        -- vif / vaf: inside / around function definition (overrides mini.ai's default "function call")
        f = spec_ts { a = '@function.outer', i = '@function.inner' },
        -- vic / vac: inside / around class
        c = spec_ts { a = '@class.outer', i = '@class.inner' },
      },
      -- NOTE: Avoid conflicts with the built-in incremental selection mappings on Neovim>=0.12 (see `:help treesitter-incremental-selection`)
      mappings = {
        around_next = 'aa',
        inside_next = 'ii',
      },
      n_lines = 500,
    }

    -- Add/delete/replace surroundings (brackets, quotes, etc.)
    --
    -- - saiw) - [S]urround [A]dd [I]nner [W]ord [)]Paren
    -- - sd'   - [S]urround [D]elete [']quotes
    -- - sr)'  - [S]urround [R]eplace [)] [']
    require('mini.surround').setup()

    -- Simple and easy statusline.
    --  You could remove this setup call if you don't like it,
    --  and try some other statusline plugin
    local statusline = require 'mini.statusline'
    -- Set `use_icons` to true if you have a Nerd Font
    statusline.setup { use_icons = vim.g.have_nerd_font }

    -- You can configure sections in the statusline by overriding their
    -- default behavior. For example, here we set the section for
    -- cursor location to LINE:COLUMN
    ---@diagnostic disable-next-line: duplicate-set-field
    statusline.section_location = function() return '%2l/%L:%-2v' end

    -- Drop the file encoding and format from the file info section,
    -- keeping filetype and size: "lua utf-8[unix] 1.2KiB" -> "lua 1.2KiB"
    local section_fileinfo = statusline.section_fileinfo
    ---@diagnostic disable-next-line: duplicate-set-field
    statusline.section_fileinfo = function(args)
      -- mirrors how mini.statusline builds the "<encoding>[<format>] " part
      local encoding = vim.bo.fileencoding or vim.bo.encoding
      local pattern = vim.pesc(encoding .. '[' .. vim.bo.fileformat .. '] ')
      return (section_fileinfo(args):gsub(pattern, '', 1))
    end

    -- Truncate long branch names in the git section: "feature/very-long-branch-name" -> "feature/very-long-b…"
    local max_branch_len = 20
    ---@diagnostic disable-next-line: duplicate-set-field
    statusline.section_git = function(args)
      if statusline.is_truncated(args.trunc_width) then return '' end
      local branch = vim.b.minigit_summary_string or vim.b.gitsigns_head
      if branch == nil then return '' end
      if branch == '' then branch = '-' end
      if vim.fn.strchars(branch) > max_branch_len then branch = vim.fn.strcharpart(branch, 0, max_branch_len - 1) .. '…' end
      local icon = args.icon or (vim.g.have_nerd_font and '' or 'Git')
      return icon .. ' ' .. branch
    end

    -- Enabling pairs.
    require('mini.pairs').setup()
    require('mini.comment').setup()
  end,
}
