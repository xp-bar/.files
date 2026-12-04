-- xp-bar/plugins/gitsigns.lua
-- vim: set ts=2 sw=2:

require('gitsigns').setup({
  signs = {
    add          = { text = '+' },
    change       = { text = '~' },
    delete       = { text = '_' },
    topdelete    = { text = '‾' },
    changedelete = { text = '-' },
    untracked    = { text = '#' },
  },
  signs_staged = {
    add          = { text = '++' },
    change       = { text = '~~' },
    delete       = { text = '__' },
    topdelete    = { text = '‾_' },
    changedelete = { text = '--' },
    untracked    = { text = '##' },
  },
  signs_staged_enable = true,
  signcolumn = true,
  numhl      = true,
  linehl     = false,
  word_diff  = false,
  -- current_line_blame = true
})

vim.keymap.set({'n'}, 'gso', function ()
  require('gitsigns').nav_hunk('next')
end, {silent = true})

vim.keymap.set({'n'}, 'gsi', function ()
  require('gitsigns').nav_hunk('prev')
end, {silent = true})

vim.keymap.set({'n'}, 'gsk', function ()
  require('gitsigns').preview_hunk_inline()
end, {silent = true})

vim.keymap.set({'n'}, 'gsa', function ()
  require('gitsigns').stage_hunk()
end, {silent = true})

vim.keymap.set({'v'}, 'gsa', function ()
  require('gitsigns').stage_hunk({ vim.fn.line('.'), vim.fn.line('v') })
end, {silent = true})

vim.keymap.set({'n'}, 'gsr', function ()
  require('gitsigns').reset_hunk()
end, {silent = true})

vim.keymap.set({'v'}, 'gsr', function ()
  require('gitsigns').reset_hunk({ vim.fn.line('.'), vim.fn.line('v') })
end, {silent = true})
