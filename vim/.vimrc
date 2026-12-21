source $VIMRUNTIME/defaults.vim

" tmux 里 TERM=tmux-256color，Vim 探测不到终端背景色，固定用深色配色
set background=dark
set number relativenumber
set clipboard=unnamedplus
set clipboard=unnamedplus
let g:clipboard = {
\   'name': 'win32yank',
\   'copy': {
\      '+': 'win32yank.exe -i --crlf',
\      '*': 'win32yank.exe -i --crlf',
\    },
\   'paste': {
\      '+': 'win32yank.exe -o --lf',
\      '*': 'win32yank.exe -o --lf',
\   },
\   'cache_enabled': 0,
\ }

" 让行号列背景透明，文字用淡灰色
highlight LineNr ctermbg=NONE guibg=NONE ctermfg=Grey guifg=Grey

" 顺便把当前行的高亮行号也改一下，防止它还是刺眼的颜色
highlight CursorLineNr ctermbg=NONE guibg=NONE ctermfg=White guifg=White

call plug#begin('~/.vim/plugged')

Plug 'tpope/vim-surround'
Plug 'tpope/vim-commentary'
Plug 'rust-lang/rust.vim'
call plug#end()

" let g:rustfmt_autosave=1
