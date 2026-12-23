-- Type jj to exit insert mode quickly
vim.keymap.set('i', 'jj', '<Esc>', { noremap = true })

-- Press the space bar to type the : character in command mode
vim.keymap.set('n', '<space>', ':', { noremap = true })

-- Navigate split views easier
vim.keymap.set('n', '<C-j>', '<C-w>j', { noremap = true })
vim.keymap.set('n', '<C-k>', '<C-w>k', { noremap = true })
vim.keymap.set('n', '<M-i>', '<C-w>h', { noremap = true })
vim.keymap.set('n', '<M-o>', '<C-w>l', { noremap = true })

-- Resize split windows using arrow keys
vim.keymap.set('n', '<C-Up>', ':resize +2<CR>', { noremap = true })
vim.keymap.set('n', '<C-Down>', ':resize -2<CR>', { noremap = true })
vim.keymap.set('n', '<C-Right>', ':vertical resize -2<CR>', { noremap = true })
vim.keymap.set('n', '<C-Left>', ':vertical resize +2<CR>', { noremap = true })

-- Moving between tabs
vim.keymap.set('n', '<C-i>', ':tabp<CR>', { noremap = true })
vim.keymap.set('n', '<C-o>', ':tabn<CR>', { noremap = true })
vim.keymap.set('n', '<A-n>', ':tabnew<CR>', { noremap = true })
vim.keymap.set('n', '<A-d>', ':tabc<CR>', { noremap = true })

-- Remap Ctrl-V to Ctrl-Q for visual block mode
vim.keymap.set('n', '<C-Q>', '<C-V>', { noremap = true })
vim.keymap.set('v', '<C-Q>', '<C-V>', { noremap = true })

-- Show diagnostic (error/warning) message under the cursor
vim.keymap.set('n', 'ge', vim.diagnostic.open_float, { noremap = true, desc = 'Show diagnostic under cursor' })
