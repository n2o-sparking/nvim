local map = vim.keymap.set

local opts = { noremap = true, silent = true }

map("n", "<Space>", "<Nop>", opts)

-- Disable Space's default behavior
map({ 'n', 'v' }, '<Space>', '<Nop>', { silent = true } )

-- Fast save and quit
map('n', '<leader>w', '<cmd>write<CR>', { desc = 'Save file' })
map('n', '<leader>q', '<cmd>quit<CR>', { desc = 'Quit window' })
map('n', '<leader>Q', '<cmd>quitall!<CR>', { desc = 'Quit all (force)' })

-- Clear search highlight
map('n', '<Esc>', '<cmd>nohlsearch<CR>', { desc = 'Clear search highlight' })


-- Plugins
map('n', '<leader>pu', function()
    vim.pack.update()
end, { desc = 'Update plugins' })
map('n', '<leader>pr', '<cmd>source $MYVIMRC<CR>', { desc = 'Reload config' })


-- Files
map("n", "<leader>fs", "<cmd>write<CR>", { desc = "Save" })
map("n", "<leader>qq", "<cmd>quit<CR>", { desc = "Quit" })
map("n", "<leader>x", "<cmd>x<CR>", { desc = "Save and quit" })
-- map("n", "<leader>e", "<cmd>Explore<CR>", { desc = "File explorer" })

-- Terminal
-- map("n", "<leader>k", "<cmd>terminal<CR>", { desc = "Terminal" })

-- Tabs
-- map("n", "<leader>t", "<cmd>tabnew<CR>", { desc = "New tab" })
-- map("n", "<leader>c", "<cmd>tabclose<CR>", { desc = "Close tab" })
-- map("n", "<leader>h", "<cmd>tabprevious<CR>", { desc = "Previous tab" })
-- map("n", "<leader>l", "<cmd>tabnext<CR>", { desc = "Next tab" })
--
-- for i = 1, 9 do
--     map("n", "<leader>" .. i, i .. "gt", {
--         desc = "Go to tab " .. i,
--     })
-- end
--
-- map("n", "<leader>0", "<cmd>tablast<CR>", {
--     desc = "Last tab",
-- })

-- Plugins
map("n", "<leader>u", function()
    vim.pack.update()
end, { desc = "Update plugins" })

-- Search
map("n", "<Esc><Esc>", "<cmd>nohlsearch<CR>", {
    desc = "Clear search highlighting",
})

-- Configuration
map("n", "<leader>r", "<cmd>source $MYVIMRC<CR>", {
    desc = "Reload init.lua",
})

-- Window navigation
map("n", "<C-h>", "<C-w>h", { desc = "Left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Right window" })

-- Keep cursor centered
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")

-- Move selected lines
map("v", "J", ":m '>+1<CR>gv=gv")
map("v", "K", ":m '<-2<CR>gv=gv")
