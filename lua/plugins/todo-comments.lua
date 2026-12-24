vim.pack.add({
    { src = 'https://github.com/folke/todo-comments.nvim' }
})

require('todo-comments').setup({})

-- require('todo-comments').setup({
--     signs = true,
--     keywords = {
--         FIX = {
--             icon = ' ',
--             color = 'error',
--             alt = { 'FIXME', 'BUG', 'FIXIT', 'ISSUE' }
--         },
--         TODO = {
--             icon = ' ',
--             color = 'INFO'
--         },
--         HACK = {
--             icon = ' ',
--             color = 'warning'
--         },
--         WARN = {
--             icon = ' ',
--             color = 'warning',
--             alt = { 'WARNING', 'XXX' }
--         },
--         PERF = {
--             icon = ' ',
--             alt = { 'PERFORMANCE', 'OPTIMIZE' }
--         },
--         NOTE = {
--             icon = ' ',
--             color = 'hint',
--             alt = { 'info' }
--         },
--         TEST = {
--             icon = ' ',
--             color = 'test',
--             alt = { 'TESTING', 'PASSED', 'FAILED' }
--         }
--     }
-- })
