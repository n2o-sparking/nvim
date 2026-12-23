local opt = vim.opt

-- Appearance
opt.number = true
opt.relativenumber = true
opt.termguicolors = true
opt.cursorline = true
opt.signcolumn = "yes"
opt.showmode = false
opt.showcmd = true
opt.laststatus = 2
opt.statusline = "%f %m %r %y %=L%l:C%c %P"

-- Editing
opt.expandtab = true
opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = 4
opt.smartindent = true
opt.autoindent = true
opt.textwidth = 0

-- Wrapping
opt.wrap = false
opt.linebreak = true
opt.breakindent = true

-- Scrolling
opt.scrolloff = 10
opt.sidescrolloff = 8

-- Search
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true
opt.inccommand = "nosplit"

-- Input
opt.mouse = "a"
opt.clipboard = "unnamedplus"
opt.belloff = "all"

-- Performance
opt.updatetime = 250
opt.timeoutlen = 500
opt.synmaxcol = 200

-- Files
opt.undofile = true
opt.swapfile = true
opt.backup = false
opt.autoread = true
opt.fixendofline = true

-- Command-line completion
opt.wildmenu = true
opt.wildmode = { "longest:full", "full" }
opt.wildoptions = "pum"
opt.wildignore = {
    "*.o", "*.obj", "*.pyc", "*.swp",
    "*.class", "*.cache",
}

-- Splits
opt.splitbelow = true
opt.splitright = true

-- JCUKEN langmap
if vim.fn.has("langmap") == 1 then
    opt.langmap:append({
        "ЙЦУКЕНГШЩЗХЪФЫВАПРОЛДЖЭЯЧСМИТЬБЮЁ;QWERTYUIOP{}ASDFGHJKL\\:\\\"ZXCVBNM\\<\\>\\~",
        "йцукенгшщзхъфывапролджэячсмитьбюё;qwertyuiop[]asdfghjkl\\;\\'zxcvbnm\\,\\.\\`",
    })
end
