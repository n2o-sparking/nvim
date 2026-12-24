vim.pack.add({
    { src = 'https://github.com/folke/which-key.nvim' }
})

-- Basic settings
require('which-key').setup({
    preset = 'modern',
    delay = 300
})

-- Define keymap groups
require('which-key').add({
    { '<leader>f', group = 'Find' },
    { '<leader>c', group = 'Code' },
    { '<leader>p', group = 'Plugins' }
})
