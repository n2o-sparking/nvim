vim.pack.add({
    { src = 'https://github.com/neovim/nvim-lspconfig' }
})

-- Enable all your LSP servers here
vim.lsp.enable({
    'clangd',
    'lua_ls',
    'roslyn',
    'pyright',
    'ruff',
    'rust_analyzer'
})

-- Configure your LSP servers here
vim.lsp.config('clangd', {
    cmd = {
        'clangd',
        '-j=3',
        '--clang=tidy',
    },
})

-- Basic LSP keymaps
vim.api.nvim_create_autocmd('LspAttach', {
    callback = function(ev)
        local client = vim.lsp.get_client_by_id(ev.data.client_id)
        local opts = { buffer = ev.buf }

        -- Go to definition
        vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)

        -- Go to references
        vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)

        -- Rename
        vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, opts)

        -- Hover
        if client then
            if client.name == 'ruff' then
                client.server_capabilities.hoverProvider = false
            end

            if client:supports_method('textDocument/hover') then
                vim.keymap.set('n', 'K', vim.lsp.buf.hover, {
                    buffer = ev.buf,
                    desc = 'LSP hover'
                })
            end
        end
    end
})
