return {
  'reybits/scratch.nvim',
  keys = {
    { '<leader>ts', '<cmd>ScratchToggle<cr>', desc = 'Toggle Scratch Buffer' },
    { '<leader>ti', '<cmd>ScratchIssues<cr>', desc = 'Toggle Scratch Issues' },
    { '<leader>tt', '<cmd>ScratchTask<cr>', desc = 'New Scratch Task' },
  },
  cmd = {
    'ScratchToggle',
    'ScratchIssues',
    'ScratchTask',
  },
  opts = {},
}
