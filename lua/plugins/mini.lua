vim.pack.add({
    { src = 'https://github.com/nvim-mini/mini.nvim', branch = 'stable' }
})

-- A better statusline
local statusline = require('mini.statusline')
statusline.setup({
    use_icons = true,
    set_vim_settings = true,
    content = {
        active = function ()
            local mode, mode_hl = statusline.section_mode({ trunc_width = 120 })
            local git = statusline.section_git({ trunc_width = 40 })
            local diagnostics = statusline.section_diagnostics({ trunc_width = 75 })
            local filename = statusline.section_filename({ trunc_width = 140 })
            local fileinfo = statusline.section_fileinfo({ trunc_width = 120 })
            local location = statusline.section_location({ trunc_width = 120 })

            return statusline.combine_groups({
                { hl = mode_hl, strings = { mode } },
                { hl = "MiniStatuslineDevInfo", strings = { git, diagnostics } },
                -- Truncate point
                '%<',
                { hl = "MiniStatuslineFilename", strings = { filename } },
                '%=',
                -- Right align everything below
                { hl = "MiniStatuslineFileinfo", strings = { fileinfo } },
                { hl = mode_hl, strings = { location } }
            })
        end
    }
})

-- Better text object manipulation (a/i)
local ai = require('mini.ai')
ai.setup()

-- Change delimiters fast
local surround = require('mini.surround')
surround.setup()

-- Icons (nvim-devicons replacement)
local icons = require('mini.icons')
icons.setup()
