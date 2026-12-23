vim.pack.add({
    { src = "https://github.com/danymat/neogen" },
})

require("neogen").setup({
    languages = {
        cs = {
            template = {
                annotation_convention = "xmldoc",
            },
        },
    },
})

vim.keymap.set("n", "<leader>nf", function() require("neogen").generate() end, { desc = "generate doc comment" })
