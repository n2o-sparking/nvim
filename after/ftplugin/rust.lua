-- Rust-specific indentation settings
vim.opt_local.tabstop = 4
vim.opt_local.shiftwidth = 4
vim.opt_local.softtabstop = 4
vim.opt_local.expandtab = true

vim.opt_local.commentstring = '// %s'

local map = function (lhs, rhs, desc)
    vim.keymap.set('n', '<localleader>' .. lhs, rhs, {
        buffer = true,
        silent = true,
        desc = desc
    })
end

-- Run cargo asynchronously
local function cargo(args)
    vim.system(
        vim.list_extend({ 'cargo' }, args),
        { text = true },
        function (result)
            vim.schedule(function ()
                vim.notify(
                    result.stdout .. result.stderr,
                    result.code == 0
                        and vim.log.levels.INFO
                        or vim.log.levels.ERROR
                )
            end)
        end
    )
end

-- Build
map('cb', function ()
    cargo({ 'build' })
end, 'cargo build')
-- Build for release
map('cB', function ()
    cargo({ 'build', '--release' })
end, 'cargo build release')
-- Run
map('cr', function ()
    cargo({ 'run' })
end, 'cargo run')
-- Run for release
map('cR', function ()
    cargo({ 'run', '--release' })
end, 'cargo run release')

-- -- Cargo keymaps
-- map('cb', '<cmd>!cargo build<CR>', 'cargo build')
-- map('cB', '<cmd>!cargo build --release<CR>', 'cargo build release')
-- map('cr', '<cmd>!cargo run<CR>', 'cargo run')
-- map('cR', '<cmd>!cargo run --release<CR>', 'cargo run release')
-- map('ct', '<cmd>!cargo test<CR>', 'cargo test')
-- map('cc', '<cmd>!cargo check<CR>', 'cargo check')
-- map('cl', '<cmd>!cargo clippy<CR>', 'cargo clippy')
-- map('cf', '<cmd>!cargo fmt<CR>', 'cargo format')
-- map('cu', '<cmd>!cargo update<CR>', 'cargo update')
-- map('cd', '<cmd>!cargo doc --open<CR>', 'cargo documentation')
