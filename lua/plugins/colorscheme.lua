vim.pack.add({
    -- catppuccin
    { src = 'https://github.com/catppuccin/nvim', name = 'catppuccin' },

    -- tokyonight
    { src = 'https://github.com/folke/tokyonight.nvim' },

    -- kanagawa
    { src = 'https://github.com/rebelot/kanagawa.nvim' },

    -- rose-pine
    { src = 'https://github.com/rose-pine/neovim', name = 'rose-pine' }
})

vim.cmd.colorscheme('tokyonight-moon')
