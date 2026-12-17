" Main Neovim entry point.
" Keep this file small: plugins first, then configuration modules.

source ~/.config/nvim/config/plugins.vim
source ~/.config/nvim/config/options.vim
source ~/.config/nvim/config/autocmds.vim
source ~/.config/nvim/config/mappings.vim
source ~/.config/nvim/config/vimtest.vim
source ~/.config/nvim/config/airline.vim
source ~/.config/nvim/config/ale.vim
source ~/.config/nvim/config/snippets.vim
source ~/.config/nvim/config/copilot.vim

lua require('treesitter')
lua require('ui')
lua require('lsp')
lua require('completion')
lua require('webdevicons')

colorscheme sonokai

