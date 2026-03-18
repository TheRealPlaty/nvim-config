" Basic settings
set nocompatible
set noswapfile
set noswapfile
set number
set relativenumber
set hlsearch
set wildmenu
set termguicolors
set clipboard=unnamedplus

" Setting the cursor shape
" A random character map stolen from stack overflow
    " Ps = 0  -> blinking block.
    " Ps = 1  -> blinking block (default).
    " Ps = 2  -> steady block.
    " Ps = 3  -> blinking underline.
    " Ps = 4  -> steady underline.
    " Ps = 5  -> blinking bar (xterm).
    " Ps = 6  -> steady bar (xterm).

let &t_SI = "\e[6 q"
let &t_EI = "\e[2 q"
let &t_SR = "\e[4 q"
let &t_ER = "\e[2 q"

" This shit is needed by iTerm for some fucking reason or the cursor lags
set ttimeout
set ttimeoutlen=1
set ttyfast

"       Mappings
let mapleader = " "
" Stop the Space, Enter and Backspace keys from moving the cursor in NORMAL mode
nmap <Space> <Nop>
nmap <Enter> <Nop>
nmap <BS> <Nop>

" Map the semicolor to color to make entering command mode more comfortable
nmap ; :
vmap ; :

" Turn off highlights with ESC when in normal mode
nmap <silent> <ESC> :noh <CR>

" Save the file with <Leader>+w
map <Leader>w :w <CR>

" Modify the up and down motions to also center the screen
nnoremap <C-d> <C-d>zz
nnoremap <C-u> <C-u>zz

"" Remap the Enter key to insert new lines
nmap <Enter> o<ESC>
nmap <S-Enter> O<ESC>j
nmap <C-Enter> o<ESC>k

"" Using Ctrl-B to go to the end of the previous word
noremap <C-b> ge

" Toggle displaying a character with whitespace
nnoremap <silent> <Leader>l :set list!<CR>

" Adding/Removing tabs
nnoremap <Tab> >>
nnoremap <S-Tab> <<

vnoremap <Tab> >gv
vnoremap <S-Tab> <gv

" Folding
set foldmethod=expr
set foldlevel=99
set foldlevelstart=1
set foldnestmax=4

"       Code Style
syntax on
try 
    colorscheme platy-dark
catch
    colorscheme default
endtry

set nowrap
set cursorline
set colorcolumn=120
set signcolumn=yes

" Displaying a '·' character for spaces 
set list
set listchars=space:\\xB7

" Tabs
set expandtab
set shiftwidth=4
set tabstop=4

"" Custom commands 
command! -nargs=+  CppClass call MakeCppClass(<q-args>)

function! MakeCppClass(name)

    let parts = GetParents(a:name)
    let className = parts[0]
    let parents = ""
    if len(parts) > 1
        let parents = parts[1]
    endif

    let cwd = expand("%:h") . "/"

    let header = className . ".hpp"
    let source = className . ".cpp"

    let classStr = "class " . className
    if parents != ""
        let classStr = classStr . ":" . parents
    endif

    " Create header
    if !filereadable(header)
        execute "edit " . cwd . header
        call setline(1, [
                    \ "// " . header,
                    \ "#pragma once",
                    \ "",
                    \ classStr . " {",
                    \ "",
                    \ "};",
            \ ])
        write
    endif

    " Create source
    if !filereadable(source)
        execute "edit " . cwd . source
        call setline(1, [
                    \ "// " . source,
                    \ '#include "' . header . '"',
                    \ "",
                    \ ])
        write
    endif

    " Open header
    execute "edit " . cwd . header
endfunction

function! GetParents(str)
    let parts = split(a:str, ":")
    return parts
endfunction

" TreeSitter
packadd nvim-treesitter
lua << EOF
require("nvim-treesitter").setup{
    highlight = {
        enable = true,
    },
    ensure_installed = {
        "c", "cpp", "python",
        "lua", "vim"
    },
}
EOF

" LSP Configuration
" Navigation
nnoremap <silent>gd :lua vim.lsp.buf.definition()<CR>
nnoremap <silent>gD :lua vim.lsp.buf.declaration()<CR>
nnoremap <silent>gi :lua vim.lsp.buf.implementation()<CR>

" Code actions
nnoremap <silent><Leader>r :lua vim.lsp.buf.rename()<CR>
nnoremap <silent><Leader>a :lua vim.lsp.buf.code_action()<CR>

" Diagnostic
nnoremap <silent><Leader>e :lua vim.diagnostic.open_float()<CR>
nnoremap <silent>] :lua vim.diagnostic.goto_next()<CR>
nnoremap <silent>] :lua vim.diagnostic.goto_prev()<CR>

" Autocommand for treesitter
augroup StartTreesitter
    autocmd!
    autocmd FileType * lua pcall(vim.treesitter.start)
    autocmd FileType * lua vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
augroup END

" oil.nvim
lua << EOF
require("oil").setup({
    columns = {
       "icon",
       "permissions",
       "size",
       -- "mtime",
    },
})
EOF

nnoremap <silent>- :Oil<CR>
nnoremap <silent><Leader>- :Oil --float<CR>

" Completion
set completeopt=menu,menuone,popup,noselect

" blink.cmp
lua << EOF
require("blink.cmp").setup({
    keymap = {
        preset = "default",

        ['<C-n>'] = { 'show', 'select_next', 'fallback' },
        ['<C-p>'] = { 'select_prev', 'show_signature', 'hide_signature' },

        ['<C-k>'] = { 'scroll_signature_up',   'fallback' },
        ['<C-j>'] = { 'scroll_signature_down', 'fallback' },

        ['<C-y>'] = {'accept'},
        ['<C-x>'] = {'cancel'},
    },
    completion = {
        list = {
            selection = { preselect = false, auto_insert = false}
        },
        menu = {
            auto_show = false,
        },
        documentation = {
            auto_show = true,
            auto_show_delay_ms = 50,
        },
        ghost_text = { enabled = false },
    },
    signature = {
        enabled = true,
    }
})
EOF

"" Buffer navigation motions
nnoremap <silent> <C-n> :bn<CR>
nnoremap <silent> <C-p> :bp<CR>
nnoremap <silent> <C-c> :bd<CR>

"" vim-bufferline
let g:bufferline_show_bufnr = 0
let g:bufferline_echo = 0
autocmd VimEnter *
    \ let &statusline='%{bufferline#refresh_status()}'
      \ .bufferline#get_status_string()


"" compile-mode.nvim
lua << EOF
vim.g.compile_mode = {
    default_command = "",
    recompile_no_fail = true,
    hidden_buffer = true,
    focus_compilation_buffer = true,
}
EOF
nnoremap <Leader>B :below Compile<CR>
nnoremap <Leader>b :below Recompile<CR>
