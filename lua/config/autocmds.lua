vim.api.nvim_create_autocmd("FileType", {
    pattern = { "markdown", "text" },
    callback = function()
        vim.opt_local.wrap = true
        vim.opt_local.linebreak = true
        vim.opt_local.textwidth = 80
    end,
})

vim.api.nvim_create_autocmd("FileType", {
    pattern = "cs",
    callback = function(event)
        vim.keymap.set("i", "///", function()
            local line = vim.api.nvim_get_current_line()
            if line:match("^%s*///%s*$") then
                require("neogen").generate()
                return ""
            end
            return "///"
        end, { buffer = event.buf, expr = true, desc = 'Expand C# XML doc'})
    end,
})

-- Enable spell checking when editing English/Russian text files
vim.api.nvim_create_autocmd('FileType', {
    pattern = { 'markdown', 'text' },
    callback = function ()
        vim.opt_local.spell = true
        vim.opt_local.spelllang = { 'en_us', 'ru' }
    end
})
