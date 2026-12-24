vim.pack.add({
    { src = 'https://github.com/nvim-mini/mini.nvim', branch = 'stable' }
})

-- A better statusline
require("mini.statusline").setup({})

-- Bracket autocompletion
-- require('mini.pairs').setup()

-- Better text object manipulation (a/i)
require('mini.ai').setup()

-- Change delimiters fast
require('mini.surround').setup()

-- Icons (nvim-devicons replacement)
require('mini.icons').setup()
