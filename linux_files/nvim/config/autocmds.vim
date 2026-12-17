" Ruby compatibility
augroup ruby_setup
  autocmd!
  autocmd FileType ruby,eruby setlocal omnifunc=rubycomplete#Complete
augroup END

" JavaScript syntax synchronization
augroup js_setup
  autocmd!
  autocmd BufEnter *.{js,jsx,ts,tsx} syntax sync fromstart
  autocmd BufLeave *.{js,jsx,ts,tsx} syntax sync clear
augroup END

augroup quickfix_mappings
  autocmd!
  autocmd FileType qf nnoremap <buffer> <silent> q :cclose<CR>
augroup END


" Twig
augroup twig_setup
  autocmd!
  autocmd BufRead,BufNewFile *.twig setlocal filetype=twig
augroup END
