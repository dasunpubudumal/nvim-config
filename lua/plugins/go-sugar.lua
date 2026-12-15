return {
  'mcesar/go-sugar.nvim',
  ft = 'go',
  opts = {},
  keys = {
    {
      '<leader>uL',
      function() require('go-sugar').toggle() end,
      ft = 'go',
      desc = 'Toggle Go Sugar Display',
    },
  },
}
