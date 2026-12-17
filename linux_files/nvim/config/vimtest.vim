" vim-test: same workflow across Elixir, Ruby, and Java
nnoremap <silent> t<C-n> :TestNearest<CR>
nnoremap <silent> t<C-f> :TestFile<CR>
nnoremap <silent> t<C-s> :TestSuite<CR>
nnoremap <silent> t<C-l> :TestLast<CR>
nnoremap <silent> t<C-g> :TestVisit<CR>

let test#strategy = 'neovim'
tnoremap <C-o> <C-\><C-n>

let test#elixir#exunit#options = {
      \ 'all': '--trace'
      \ }
