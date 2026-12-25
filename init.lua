-- Load leader keys before plugins
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Load the files in ~/.config/nvim/config/
for _, name in ipairs({
    'options',
    'keymaps',
    'autocmds'
}) do
    require("config." .. name)
end

-- Load the plugins in ~/.config/nvim/plugins/
for _, name in ipairs({
    'colorscheme',
    'oil',
    'mini',
    'plenary',
    'todo-comments',
    'friendly-snippets',
    'which-key',
    'blink',
    'fzf',
    'gitsigns',
    'nvim-autopairs',
    'treesitter',
    'roslyn',
    'neogen',
    'snacks',
    'lualine',
    'lsp'
}) do
    require("plugins." .. name)
end
