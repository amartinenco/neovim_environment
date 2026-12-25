vim.g.mapleader = ' '

vim.lsp.config('clangd', {
    cmd = { 'clangd' },
    filetypes = { 'c', 'cpp' },
    root_markers = { 'compile_commands.json', '.git' },
})

vim.lsp.enable('clangd')

vim.opt.number = true
vim.opt.relativenumber = false

vim.diagnostic.config({
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = "✘",
            [vim.diagnostic.severity.WARN] = "▲",
            [vim.diagnostic.severity.INFO] = "●",
            [vim.diagnostic.severity.HINT] = "◆",
        },
    },
})


vim.keymap.set('n', '<leader>e', function()
    vim.diagnostic.open_float()
end, { desc = 'Show diagnostic error' })

vim.keymap.set('n', '<leader>t', function()
    vim.cmd('botright 10split | terminal')
end, { desc = 'Open terminal' })

vim.opt.tabstop = 4       -- Display tabs as 4 spaces
vim.opt.shiftwidth = 4    -- Indent by 4 spaces
vim.opt.softtabstop = 4   -- Tab key behaves like 4 spaces
vim.opt.expandtab = true  -- Insert spaces instead of actual tabs


-- Editor → Terminal
vim.keymap.set('n', '<C-j>', function()
    vim.cmd('wincmd j')
    if vim.bo.buftype == 'terminal' then
        vim.cmd('startinsert')
    end
end)

-- Terminal → Editor (Normal mode)
vim.keymap.set('n', '<C-k>', '<C-w>k')

-- Terminal → Editor (Terminal mode)
vim.keymap.set('t', '<C-k>', '<C-\\><C-n><C-w>k')

-- Close terminal with Ctrl + Q
vim.keymap.set({'n', 't'}, '<C-q>', function()
    if vim.bo.buftype == 'terminal' then
        vim.cmd('close!')
    end
end, { desc = 'Close terminal' })

vim.keymap.set('n', '<C-a>', 'ggVG')

-- Paste from system clipboard using Ctrl + Shift + V
vim.keymap.set({'n', 'i'}, '<C-S-v>', '"+p')

-- Select all
vim.keymap.set('n', '<C-a>', 'ggVG')

-- Copy selection to system clipboard
vim.keymap.set('x', '<C-c>', '"+y')
