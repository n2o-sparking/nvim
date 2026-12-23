vim.pack.add({
    { src = "https://github.com/saghen/blink.lib" },
    { src = "https://github.com/saghen/blink.cmp" }
})
require("blink.cmp").setup({
    keymap = {
        preset = "super-tab",
    },

    completion = {
        documentation = {
            auto_show = true,
            auto_show_delay_ms = 300,
        },
    },

    signature = {
        enabled = true,
    },

    sources = {
        default = {
            "lsp",
            "path",
            "snippets",
            "buffer",
        },
    },

    fuzzy = {
        implementation = "rust",
    },
})
