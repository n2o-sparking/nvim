-- after/ftplugin/cs.lua
vim.opt_local.tabstop = 4
vim.opt_local.shiftwidth = 4
vim.opt_local.expandtab = true

-- Run dotnet build in current directory
vim.keymap.set("n", "<localleader>b", "<cmd>!dotnet build<cr>", {
    buffer = true, desc = "Build C# project"
})
