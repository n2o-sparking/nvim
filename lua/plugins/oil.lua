vim.pack.add({
    { src = 'https://github.com/stevearc/oil.nvim' }
})

require('oil').setup({
    default_file_explorer = true,

    columns = {
        'icon',
        'size',
        'mtime'
    },

    view_options = {
        show_hidden = true
    }
})

vim.keymap.set('n', '-', '<CMD>Oil<CR>', { desc = "Open Oil" })
