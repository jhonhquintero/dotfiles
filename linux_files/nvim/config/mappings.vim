" Windows and config
nnoremap <leader>w <C-w><C-w>
nnoremap <silent> <leader>ev :edit $MYVIMRC<CR>
nnoremap <silent> <leader>sv :source $MYVIMRC<CR>

" NERDTree
nnoremap <C-n> :NERDTreeToggle<CR>
nnoremap <leader>f :NERDTreeFind<CR>

" Search and saving
nnoremap <C-h> :nohlsearch<CR>
nnoremap <C-s> :write<CR>
inoremap <C-s> <Esc>:write<CR>

" Preserve visual selection while indenting
vnoremap < <gv
vnoremap > >gv

" Split resizing
nnoremap <S-Up> <C-W>-<C-W>-
nnoremap <S-Down> <C-W>+<C-W>+
nnoremap <S-Left> <C-W>><C-W>>
nnoremap <S-Right> <C-W><<C-W><

if &term =~ '^screen'
  execute "set <xUp>=\e[1;*A"
  execute "set <xDown>=\e[1;*B"
  execute "set <xRight>=\e[1;*C"
  execute "set <xLeft>=\e[1;*D"
endif

" Editing helpers
nnoremap <leader>' cs"'
nnoremap <leader>" cs'"
nnoremap <leader>g :Git blame<CR>
nnoremap ; :
inoremap ;; <Esc>
vnoremap ;; <Esc>

" System clipboard
nnoremap <leader>y "+y
vnoremap <leader>y "+y
nnoremap <leader>yy "+yy
nnoremap <leader>p "+p
nnoremap <leader>P "+P
vnoremap <leader>p "+p
vnoremap <leader>P "+P

" Reformat while preserving cursor position
nnoremap g= mmgg=G`m
nnoremap gQ mmgggqG`m

" Native LSP helpers that do not need to be buffer-local
nnoremap <silent> <leader>co <Cmd>lua vim.lsp.buf.document_symbol()<CR>
nnoremap <silent> <leader>d <Cmd>lua vim.diagnostic.open_float()<CR>
nnoremap <silent> [d <Cmd>lua vim.diagnostic.jump({ count = -1 })<CR>
nnoremap <silent> ]d <Cmd>lua vim.diagnostic.jump({ count = 1 })<CR>

" JSON pretty print
nnoremap <leader>j :%!python3 -m json.tool<CR>

" Git Messenger
nnoremap <silent> M :GitMessenger<CR>

" SQL formatting
vnoremap <C-g> <Esc>:'<,'>!pg_format --spaces 2 --function-case 2<CR>
