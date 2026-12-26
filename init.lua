-- Load plugins
vim.pack.add( {'https://github.com/stevearc/oil.nvim.git'} )
vim.pack.add({'https://github.com/nvim-treesitter/nvim-treesitter.git'})
vim.pack.add({'https://github.com/neovim/nvim-lspconfig.git'})
vim.pack.add({'https://github.com/mason-org/mason.nvim.git'})
vim.pack.add({'https://github.com/nvim-lua/plenary.nvim.git'})
vim.pack.add({'https://github.com/ej-shafran/compile-mode.nvim.git'})
vim.pack.add({ 'https://github.com/nvim-mini/mini.completion' })
vim.pack.add({ 'https://github.com/nvim-mini/mini.icons.git' })
vim.pack.add({ 'https://github.com/nvim-mini/mini.snippets.git' })

-- Helpers
local map = vim.keymap.set
local set = vim.o

-- Basic global settings
set.number = true
set.relativenumber = true
set.swapfile = false
set.compatible = false
set.clipboard = 'unnamedplus'
set.termguicolors = true
set.wildmenu = true
set.hlsearch = true

set.wrap = false
set.cursorline = true
set.colorcolumn = '120'
set.signcolumn = 'yes'

set.list = true
set.listchars = 'space:\\xB7'

-- Tabs
set.expandtab = true
set.shiftwidth = 4
set.tabstop = 4

-- Folding
vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
vim.wo[0][0].foldmethod = 'expr'

-- Indentation
vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"

-- Mappings
local normalUnmapped = {'<Space>', '<Enter>', '<BS>', '-'}

for _, value in ipairs(normalUnmapped) do
    map('n', value, '<Nop>')
end

vim.g.mapleader = ' '

map('n', '<leader>w', ':w<CR>')
map('n', ';', ':')
map('n', '-', ':Oil<CR>')

-- Compmode mappings
map('n', '<leader>C', ':below Compile<CR>')
map('n', '<leader>cc', ':below Recompile<CR>')

-- mini libraries
require('mini.icons').setup({
    style = 'ascii'
})
MiniIcons.mock_nvim_web_devicons()

require('mini.snippets').setup()

-- Oil.nvim
require('oil').setup({
  default_file_explorer = true,
  watch_for_changes = true,
  columns = {
    "permissions",
    "size",
    "mtime",
    "icon",
  },
  keymaps = {
    ['<leader><Space>'] = 'actions.preview',
    ['.'] = {'actions.toggle_hidden', mode = 'n'},
  },
  view_option = {
    show_hidden = true,
  },
})

-- Compmode
vim.g.compile_mode = {
    default_command = "",
    recompile_no_fail = true,
    hidden_buffer = true,
    focus_compilation_buffer = true,
}

-- Treesitter
require('nvim-treesitter').setup({
    ensure_installed = {'c', 'cpp', 'swift', 'rust', 'cs', 'ada'}
})

-- Autocommand for running TS
vim.api.nvim_create_autocmd('FileType', {
  pattern = { '<filetype>' },
  callback = function() vim.treesitter.start() end,
})

-- LSP and Mason
require('mason').setup()

-- mini.completion
require('mini.completion').setup({
    delay = { completion = 100, info = 100, signature = 50 },
    lsp_completion = {
        source_func = 'completefunc'
    },
    
})

