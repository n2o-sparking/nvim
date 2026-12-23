vim.pack.add({
    { src = "https://github.com/ibhagwan/fzf-lua" }
})

local fzf = require("fzf-lua")
fzf.setup({})

local map = vim.keymap.set

map("n", "<leader>ff", fzf.files, { desc = "Find files" })
map("n", "<leader>fg", fzf.live_grep, { desc = "Live grep" })
map("n", "<leader>fb", fzf.buffers, { desc = "Buffers" })
map("n", "<leader>fr", fzf.resume, { desc = "Resume last search" })
map("n", "<leader>fh", fzf.help_tags, { desc = "Help tags" })
