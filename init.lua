-- Load plugins
vim.pack.add( {'https://github.com/stevearc/oil.nvim.git'} )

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

-- Mappings
local normalUnmapped = {'<Space>', '<Enter>', '<BS>', '-'}

for index, value in ipairs(normalUnmapped) do
    map('n', value, '<Nop>')
end

vim.g.mapleader = ' '

map('n', '<leader>w', ':w<CR>')
map('n', ';', ':')
map('n', '-', ':Oil<CR>')


-- Oil.nvim
require('oil').setup({
  default_file_explorer = true,
  watch_for_changes = true,
  columns = {
    "icon",
    "permissions",
    "size",
    "mtime",
  },
  keymaps = {
    ['<leader><Space>'] = 'actions.preview',
    ['.'] = {'actions.toggle_hidden', mode = 'n'},
  },
  view_option = {
    show_hidden = true,
  },
})
