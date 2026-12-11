vim.pack.add {
  { src = 'https://github.com/smnatale/remark.nvim' },
}

require('remark').setup {
  open = 'vsplit', -- where :RemarkView opens: "vsplit", "split", "tab", "current"
  snippets = true, -- include the commented code
  signs = true,
  sign_text = '▎',
  virtual_text = false, -- the first line of each remark at the end of its code
  github = {
    mode = 'copy', -- "run" creates the pending review w/o copy-pasting
    open = false, -- w/ "run", open the PR in the browser to submit the review
  },
}

vim.keymap.set({ 'n', 'x' }, '<leader>rc', '<cmd>RemarkComment<cr>')
vim.keymap.set('n', '<leader>rf', '<cmd>RemarkComment!<cr>')
vim.keymap.set('n', '<leader>rd', '<cmd>RemarkDone<cr>')
