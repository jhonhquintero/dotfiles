" ALE remains the formatter/linter; native Neovim owns LSP.
let g:ale_disable_lsp = 1
let g:ale_virtualtext_cursor = 'disabled'
let g:ale_lint_on_text_changed = 'never'
let g:ale_lint_on_enter = 0
let g:ale_lint_on_save = 1
let g:ale_fix_on_save = 1
let g:ale_floating_preview = 1

let g:ale_fixers = {
      \ 'elixir': ['mix_format'],
      \ 'javascript': ['prettier'],
      \ 'typescript': ['prettier'],
      \ 'typescriptreact': ['prettier'],
      \ }

function! LoadNearestFormatter() abort
  let l:git_root = system('git rev-parse --show-toplevel')[:-2]

  if v:shell_error != 0 || empty(l:git_root)
    return
  endif

  let l:fmt = findfile('.formatter.exs', l:git_root . ';')

  if !empty(l:fmt)
    let g:ale_elixir_mix_format_options = '--dot-formatter ' . shellescape(l:fmt)
  endif
endfunction

call LoadNearestFormatter()
