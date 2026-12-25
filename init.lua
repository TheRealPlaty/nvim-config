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
vim.g.mapleader = ' '

map('n', '<leader>w', ':w<CR>')
map('n', ';', ':')
map('v', ';', ':')

local normalUnmapped = {'<Space>', '<Enter>', '<BS>'}

for index, value in ipairs(normalUnmapped) do
    map('n', value, '<Nop>')
end

-- Colorscheme
