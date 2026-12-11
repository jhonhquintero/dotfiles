call plug#begin('~/.config/nvim/plugged/')

" Git and project navigation
Plug 'tpope/vim-fugitive'
Plug 'tpope/vim-projectionist'
Plug 'junegunn/gv.vim'
Plug 'tpope/vim-surround'
Plug 'tpope/vim-repeat'
Plug 'tpope/vim-rhubarb'
Plug 'ctrlpvim/ctrlp.vim'
Plug 'machakann/vim-highlightedyank'
Plug 'scrooloose/nerdtree'
Plug 'Xuyuanp/nerdtree-git-plugin'
Plug 'rhysd/git-messenger.vim'
Plug 'kshenoy/vim-signature'
Plug 'AndrewRadev/switch.vim'
Plug 'airblade/vim-gitgutter'

" Syntax and language-specific helpers
Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate'}
Plug 'nvim-tree/nvim-web-devicons'

let g:polyglot_disabled = ['markdown']

Plug 'sheerun/vim-polyglot'
Plug 'tpope/vim-rails'
Plug 'pangloss/vim-javascript', { 'for': ['javascript', 'typescript'] }
Plug 'leafgarland/typescript-vim', { 'for': ['javascript', 'typescript'] }
Plug 'peitalin/vim-jsx-typescript', { 'for': ['javascript', 'typescript'] }
" Plug 'jparise/vim-graphql'
Plug 'maxmellon/vim-jsx-pretty', { 'for': ['javascript', 'typescript'] }
Plug 'prettier/vim-prettier', { 'do': 'yarn install --frozen-lockfile --production' }


" Plug to view diffs and commits
Plug 'sindrets/diffview.nvim'
Plug 'emrearmagan/atlas.nvim'

" Snippets, linting, formatting, and tests
Plug 'SirVer/ultisnips'
Plug 'honza/vim-snippets'
Plug 'dense-analysis/ale'
Plug 'vim-test/vim-test'
Plug 'tpope/vim-dispatch'

" Native Neovim LSP and Mason
Plug 'neovim/nvim-lspconfig'
Plug 'mason-org/mason.nvim'
Plug 'mason-org/mason-lspconfig.nvim'

" Completion
Plug 'hrsh7th/nvim-cmp'
Plug 'hrsh7th/cmp-nvim-lsp'
Plug 'hrsh7th/cmp-buffer'
Plug 'hrsh7th/cmp-path'
Plug 'quangnguyen30192/cmp-nvim-ultisnips'

" Java and debugging
Plug 'mfussenegger/nvim-jdtls'
Plug 'mfussenegger/nvim-dap'

" UI and miscellaneous
Plug 'github/copilot.vim'
Plug 'rafi/awesome-vim-colorschemes'
Plug 'ryanoasis/vim-devicons'
Plug 'catgoose/nvim-colorizer.lua'
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'
Plug 'tomtom/tcomment_vim'
Plug 'rking/ag.vim'

call plug#end()
