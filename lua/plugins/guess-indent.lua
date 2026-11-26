-- [[ Installing and Configuring Plugins ]]
--
-- To install a plugin, add a spec with its GitHub `owner/repo`.
--
-- For most plugins its not enough to install them, you also need to call their `.setup()` to start them.
-- Passing `opts = {}` makes lazy.nvim call `require('guess-indent').setup({})` for you.
--
-- For example, lets say we want to install `guess-indent.nvim` - a plugin for
-- automatically detecting and setting the indentation.
return { 'NMAC427/guess-indent.nvim', opts = {} }
