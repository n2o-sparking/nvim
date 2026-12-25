-- Cargo keymaps
vim.keymap.set('n', '<localleader>cb', '<cmd>!cargo build<CR>', { buffer = true, desc = 'cargo build' })
vim.keymap.set('n', '<localleader>cr', '<cmd>!cargo run<CR>', { buffer = true, desc = 'cargo run' })
vim.keymap.set('n', '<localleader>ct', '<cmd>!cargo test<CR>', { buffer = true, desc = 'cargo test' })
