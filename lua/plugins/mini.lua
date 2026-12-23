vim.pack.add({
    { src = 'https://github.com/nvim-mini/mini.nvim', branch = 'stable' }
})

-- A better statusline
require("mini.statusline").setup({})

-- File explorer
require("mini.files").setup({
    windows = {
        preview = true
    }
})

vim.keymap.set('n', '<leader>e', function()
  local buf_name = vim.api.nvim_buf_get_name(0)
  local path = vim.fn.filereadable(buf_name) == 1 and buf_name or vim.fn.getcwd()
  require('mini.files').open(path, true)
end, { desc = 'Open mini.files at current file' })

-- Bracket autocompletion
require('mini.pairs').setup()

-- Better text object manipulation (a/i)
require('mini.ai').setup()

-- Change delimiters fast
require('mini.surround').setup()

-- Icons (nvim-devicons replacement)
require('mini.icons').setup()
