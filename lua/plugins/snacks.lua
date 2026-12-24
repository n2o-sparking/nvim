vim.pack.add({
    { src = "https://github.com/folke/snacks.nvim" }
})

require("snacks").setup({
    -- A better dashboard
    dashboard = {
        enabled = true,
        sections = {
            { section = "header" },
            { section = "keys", gap = 1, padding = 1 },
            { section = "recent_files", limit = 5, padding = 1 },
        },
    },

    explorer = {
        enabled = true,
        replace_netrw = false
    }
})

vim.keymap.set('n', '<leader>e', function()
    Snacks.explorer()
end, { desc = 'Toggle Snacks explorer'})
