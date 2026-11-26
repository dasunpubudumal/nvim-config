-- [[ Snippet Engine ]]

-- NOTE: You can also specify a plugin using a version range for its git tag.
--  See `:help vim.version.range()` for more info
return {
  'L3MON4D3/LuaSnip',
  version = '2.*',
  -- Build Step is needed for regex support in snippets.
  build = (function()
    if vim.fn.has 'win32' == 1 or vim.fn.executable 'make' == 0 then return end
    return 'make install_jsregexp'
  end)(),
  dependencies = {
    -- `friendly-snippets` contains a variety of premade snippets.
    --    See the README about individual language/framework/plugin snippets:
    --    https://github.com/rafamadriz/friendly-snippets
    --
    -- {
    --   'rafamadriz/friendly-snippets',
    --   config = function() require('luasnip.loaders.from_vscode').lazy_load() end,
    -- },
  },
  opts = {},
}
