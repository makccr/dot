call plug#begin('~/.config/nvim/plugged')
Plug 'junegunn/goyo.vim' | Plug 'junegunn/limelight.vim'
Plug 'ctrlpvim/ctrlp.vim' | Plug 'neoclide/coc.nvim', {'branch': 'release'} 
Plug 'vim-scripts/fountain.vim' | Plug 'tpope/vim-markdown' | Plug 'ap/vim-css-color'
Plug 'morhetz/gruvbox'
Plug 'makccr/hepburn'
Plug 'mfussenegger/nvim-lint'
call plug#end()

"General Settings
set encoding=UTF-8 nobackup nowritebackup nocursorline splitbelow splitright wildmode=longest,list,full
set shiftwidth=4 autoindent smartindent tabstop=4 softtabstop=4 expandtab spell spelllang=en_us,la

set fillchars+=eob:\ 
au BufRead,BufNewFile *.fountain set filetype=fountain

"Per session word count
"let g:session_start_wordcount = 0
"
"function! StartWordCountSession()
"    let g:session_start_wordcount = wordcount().words
"endfunction
"
"function! GetSessionWordCount()
"    let l:delta = wordcount().words - g:session_start_wordcount
"    return '" . l:delta . "'
"endfunction

"Status Line
set statusline=
set statusline+=%#StatusLine#
set statusline+=%=
set statusline+=\ %f
set statusline+=\ 
set statusline+=%#CursorLineNr#
set statusline+=\ %y
set statusline+=\ %r
set statusline+=%#DiffAdd#
set statusline+=\ %l/%L
"set statusline+=\ [%c] 
set statusline+=\ [%{wordcount().words}] 
"set statusline+=\ ' ' 
"set statusline+=%#DiffChange#
"set statusline+=\ Sess:%{GetSessionWordCount()}
set statusline+=\ " "

"Key-bindings
let mapleader=" "
nnoremap <leader>s :source ~/.config/nvim/init.vim<CR>
nnoremap <leader><ENTER> :Goyo 50%x90%<CR>
nnoremap <leader><Space> :CtrlP<CR>
nnoremap <leader>n :Lex!<CR>
nnoremap <leader>z :set invrnu invnu<CR>
nnoremap <leader><C-l> :set nofoldenable<CR>
nnoremap <C-l> :set foldmethod=indent<CR>
nnoremap <C-k> :set foldmethod=syntax<CR>
nnoremap Q <nop>
xnoremap K :move '<-2<CR>gv-gv
xnoremap J :move '>+1<CR>gv-gv
nnoremap <Up>    :resize -2<CR>
nnoremap <Down>  :resize +2<CR>
nnoremap <Left>  :vertical resize +2<CR>
nnoremap <Right> :vertical resize -2<CR>

"Hemingway Mode
"inoremap <BS> <Nop>
"inoremap <Del> <Nop>

"Color Settings
set background=dark
colorscheme hepburn
let g:material_style='oceanic'

set t_Co=256
set termguicolors
let g:limelight_conceal_ctermfg = 240
let g:limelight_conceal_guifg = '#777777'
hi! Normal ctermbg=NONE guibg=NONE 
hi! NonText ctermbg=NONE guibg=NONE guifg=NONE ctermfg=NONE

let g:coc_disable_startup_warning = 1
inoremap <silent><expr> <CR> coc#pum#visible() ? coc#pum#confirm() : "\<CR>"

"Goyo Settings
function! s:goyo_enter()
  set noshowmode
  set noshowcmd
  set scrolloff=999
  Limelight
endfunction

function! s:goyo_leave()
  set showmode
  set showcmd
  set scrolloff=5
  Limelight!
  hi! Normal ctermbg=NONE guibg=NONE 
endfunction

autocmd! User GoyoEnter nested call <SID>goyo_enter()
autocmd! User GoyoLeave nested call <SID>goyo_leave()
"autocmd BufReadPost * call StartWordCountSession()

set mouse=c

"Vale Settings
lua << EOF
local lint = require("lint")

lint.linters_by_ft = {
    markdown = { "vale" },
    text = { "vale" },
}

vim.api.nvim_create_autocmd("BufWritePost", {
    callback = function()
        lint.try_lint()
    end,
})
EOF

" Diagnostic appearance
lua << EOF
vim.diagnostic.config({
    virtual_text = true,
    signs = true,
    underline = true,
    update_in_insert = false,
    severity_sort = true,
})
EOF
