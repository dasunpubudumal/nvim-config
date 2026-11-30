-- [[ Basic Autocommands ]]
--  See `:help lua-guide-autocommands`

-- Highlight when yanking (copying) text
--  Try it with `yap` in normal mode
--  See `:help vim.hl.on_yank()`
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
  callback = function() vim.hl.on_yank() end,
})

-- Fall back to `# %s` comments when a file buffer has no 'commentstring'
--  (plain text, unknown filetypes, ...), so `gc` / `gcc` always work.
--  BufReadPost/BufNewFile cover files with no filetype, where FileType never fires.
--  Special buffers (oil, help, terminals, ...) are left alone.
vim.api.nvim_create_autocmd({ 'FileType', 'BufReadPost', 'BufNewFile' }, {
  desc = 'Default commentstring when none is set',
  group = vim.api.nvim_create_augroup('default-commentstring', { clear = true }),
  callback = function(args)
    local bo = vim.bo[args.buf]
    if bo.buftype == '' and bo.filetype ~= 'oil' and bo.commentstring == '' then bo.commentstring = '# %s' end
  end,
})
