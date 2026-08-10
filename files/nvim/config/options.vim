let mapleader = ","

set encoding=utf-8
set autoindent
set showcmd
set wildmenu
set wildmode=list:longest
set title
set ruler
set hlsearch
set incsearch
set showmatch
set ignorecase
set smartcase
set hidden
set number
set history=1000
set autoread
set undolevels=1000
set termguicolors
set mouse=
set backupdir=/tmp
set directory=/tmp//
set backspace=indent,eol,start
set softtabstop=2
set shiftwidth=2
set expandtab
set background=dark
set foldmethod=indent
set foldlevel=9999
set nrformats=
set completeopt=menu,menuone,noselect
set updatetime=300

if exists('&colorcolumn')
  set colorcolumn=100
endif

highlight StatusLine ctermfg=yellow

let g:loaded_perl_provider = 0
let g:auto_type_info = 0
let g:indentLine_enabled = 0

" CtrlP
set wildignore+=*/tmp/*,*.so,*.swp,*.zip
let g:ctrlp_custom_ignore = '\v[\/]\.(git|hg|svn)$'
let g:ctrlp_use_caching = 0

if executable('ag')
  set grepprg=ag\ --nogroup\ --nocolor
  let g:ctrlp_user_command = 'ag %s -i --nocolor --nogroup --ignore ''.git'' --ignore ''.DS_Store'' --ignore ''node_modules'' --hidden -g ""'
endif
