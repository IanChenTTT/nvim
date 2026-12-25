-- ~/.config/nvim-new/lua/keymaps.lua
local keymap = vim.keymap.set
local s = { silent = true }

vim.g.mapleader = " "

keymap("n", "<space>", "<Nop>")

keymap("n", "j", function()
    return tonumber(vim.api.nvim_get_vvar("count")) > 0 and "j" or "gj"
end, { expr = true, silent = true }) -- Move down, but use 'gj' if no count is given
keymap("n", "k", function()
    return tonumber(vim.api.nvim_get_vvar("count")) > 0 and "k" or "gk"
end, { expr = true, silent = true }) -- Move up, but use 'gk' if no count is given

-- Insert mode escape
keymap("i", "jk", "<ESC>", s)
keymap("n", "<C-d>", "<C-d>zz") -- Scroll down and center the cursor
keymap("n", "<C-u>", "<C-u>zz") -- Scroll up and center the cursor
keymap("n", "<Leader>w", "<cmd>w!<CR>", s) -- Save the current file
keymap("n", "<Leader>q", "<cmd>q<CR>", s) -- Quit Neovim
keymap("n", "<Leader>fo", ":lua vim.lsp.buf.format()<CR>", s) -- Format the current buffer using LSP
keymap("v", "<Leader>p", '"_dP') -- Paste without overwriting the default register
keymap("x", "y", [["+y]], s) -- Yank to the system clipboard in visual mode
keymap("t", "<Esc>", "<C-\\><C-N>") -- Exit terminal mode
-- Change directory to the current file's directory
keymap("n", "<leader>cd", '<cmd>lua vim.fn.chdir(vim.fn.expand("%:p:h"))<CR>')

-- FZF SETTING
keymap("n", "<leader>ff", "<cmd>FzfLua files<cr>",     { desc = "Find files" })
keymap("n", "<leader>fg", "<cmd>FzfLua live_grep<cr>", { desc = "Search text" })
keymap("n", "<leader>fb", "<cmd>FzfLua buffers<cr>",   { desc = "Open buffers" })
keymap("n", "<leader>fr", "<cmd>FzfLua oldfiles<cr>",  { desc = "Recent files" })
-- Lookup
keymap("n", "<leader>fk", "<cmd>FzfLua keymaps<cr>",  { desc = "Keymaps" })
keymap("n", "<leader>fc", "<cmd>FzfLua commands<cr>", { desc = "Commands" })

-- Window navigation
keymap("n", "<C-j>", "<C-W>j", s)
keymap("n", "<C-k>", "<C-W>k", s)
keymap("n", "<C-h>", "<C-W>h", s)
keymap("n", "<C-l>", "<C-W>l", s)

-- multicursor
keymap('n', '<C-m>', function()
    local mc_ns = vim.api.nvim_create_namespace('nvim.multicursor')
    vim.api.nvim_buf_clear_namespace(0, mc_ns, 0, -1)
end)

--Window resize
keymap("n", "<Del-Up>", "<cmd>resize +2<CR>")
keymap("n", "<Del-Down>", "<cmd>resize -2<CR>")
keymap("n", "<C-Left>", "<cmd>vertical resize -2<CR>")
keymap("n", "<C-Right>", "<cmd>vertical resize +2<CR>")

-- Replace
keymap("n", "<leader>rw", ":%s/Hello/HI/gc", s)
keymap("n", "<leader>rwc", ":%s/old/new/c", s)

-- Buffers
keymap("n", "<leader>b", ":buffers<CR>:buffer ", s)
keymap('n', '<Leader>bb', '<C-^>', s)
keymap('n', '<leader>bd', '<cmd>bdelete<CR>', s)
keymap('n', '<leader>e', ':40Vexplore<CR>', s)
keymap('n', '-', '<Plug>(nvim-dir-up)')

-- float term
keymap('n', '<leader>t', function()
  vim.cmd('Floaterminal')
end, { noremap = true, silent = true })

vim.keymap.set('n', '<leader>dp', function()
  vim.diagnostic.jump({ count = -1 })
end, { desc = 'Previous diagnostic' })

vim.keymap.set('n', '<leader>dn', function()
  vim.diagnostic.jump({ count = 1 })
end, { desc = 'Next diagnostic' })

local opts = { noremap = true, silent = true }
keymap("n", "grd", "<cmd>lua vim.lsp.buf.definition()<CR>", opts) -- Go to definition
