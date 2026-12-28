-- ╭─────────────────────────────────────────────────────────╮
-- │ KEY MAPPINGS: Custom keybinds and workflow shortcuts   │
-- │ PHILOSOPHY: Leader-based, mnemonic, conflict-free      │
-- │ FEATURES: Smart navigation, clipboard, formatting      │
-- │ INTEGRATIONS: LSP, session management, terminal        │
-- ╰─────────────────────────────────────────────────────────╯

vim.keymap.set('n', '<leader>pv', vim.cmd.Ex, { desc = '[P]roject [V]iew' })

vim.keymap.set('v', 'J', ":m '>+1<CR>gv=gv") -- move highlighted line(s) down
vim.keymap.set('v', 'K', ":m '<-2<CR>gv=gv") -- move highlighted line(s) up

vim.keymap.set('n', 'J', 'mzJ`z') -- join lines without moving cursor
vim.keymap.set('n', '<C-d>', '<C-d>zz') -- move cursor down half a page and center it
vim.keymap.set('n', '<C-u>', '<C-u>zz') -- move cursor up half a page and center it
vim.keymap.set('n', 'G', 'Gzz') -- move to end of file and center it
vim.keymap.set('n', 'n', 'nzzzv') -- move to next search result and center it
vim.keymap.set('n', 'N', 'Nzzzv') -- move to previous search result and center it

-- greatest remap ever
vim.keymap.set('x', '<leader>p', [["_dP]], { desc = 'Paste without overwriting clipboard' })

-- Note: C-c mapping removed to avoid conflicts with avante.nvim dismiss suggestion

vim.keymap.set('n', 'Q', '<nop>') -- disable Ex mode
vim.keymap.set('n', '<leader>=', function()
  require('conform').format { lsp_format = 'fallback' }
end, { desc = 'Format buffer' })

-- replace word under cursor
vim.keymap.set('n', '<leader>rw', [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], { desc = '[R]eplace [W]ord' })
-- Make file executable
-- vim.keymap.set('n', '<leader>x', '<cmd>!chmod +x %<CR>', { silent = true, desc = 'Make file executable' })

vim.keymap.set('n', '<leader>w', ':w<CR>', { desc = 'Write buffer' })
vim.keymap.set('n', '<leader>q', ':q<CR>', { desc = 'Quit buffer' })
vim.keymap.set('n', '<leader>Q', ':q!<CR>', { desc = 'Force quit buffer' })

-- Separate clipboard for yank and paste
vim.keymap.set({ 'n', 'v' }, '<leader>y', [["+y]], { desc = 'Yank to system clipboard' })
vim.keymap.set({ 'n', 'v' }, '<M-c>', [["+y]], { desc = 'Copy to system clipboard' })
vim.keymap.set('n', '<leader>Y', [["+Y]], { desc = 'Yank to system clipboard' })

vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>') -- clear search highlights with <Esc>

-- Diagnostic keymaps
local function open_diagnostic_float(_, bufnr)
  vim.diagnostic.open_float { bufnr = bufnr, scope = 'cursor', focus = false }
end
vim.keymap.set('n', '[d', function()
  vim.diagnostic.jump { count = -1, on_jump = open_diagnostic_float }
end, { desc = 'Go to previous [D]iagnostic message' })
vim.keymap.set('n', ']d', function()
  vim.diagnostic.jump { count = 1, on_jump = open_diagnostic_float }
end, { desc = 'Go to next [D]iagnostic message' })
vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float, { desc = 'Show diagnostic [E]rror messages' })
