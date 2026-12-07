-- Lua
return {
  'folke/zen-mode.nvim',
  opts = {},
  vim.keymap.set('n', '<leader>z', '<cmd>ZenMode<cr>', { desc = 'Toggle Zen Mode' }),
}
