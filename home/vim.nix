{ ... }:

{
  home.file.".vimrc".text = ''
    syntax on
    filetype plugin indent on

    set number
    set relativenumber
    set hidden
    set splitright
    set splitbelow

    colorscheme quiet

    let mapleader = " "

    set clipboard=unnamedplus

    set ttimeout
    set ttimeoutlen=50

    nnoremap <leader>s :w<CR>
    nnoremap <leader>e :bd!<CR>
    nnoremap <leader>h :bprevious<CR>
    nnoremap <leader>x :qa<CR>
    nnoremap <leader>f :Explore<CR>
    nnoremap <leader>vh :vsplit <bar> bprevious<CR>
    nnoremap <C-a> ggVG
    nnoremap <C-j> <C-d>zz
    nnoremap <C-k> <C-u>zz

    vnoremap <C-c> :w !wl-copy<CR><CR>
    vnoremap <leader>y :w !wl-copy<CR><CR>
    nnoremap <leader>p :r !wl-paste -n<CR>

    command! -nargs=0 R vsplit ~/.rough.md

    let s:term_bufnr = -1

    function! s:ToggleTerminal() abort
      if s:term_bufnr != -1 && bufexists(s:term_bufnr) && term_getstatus(s:term_bufnr) =~# 'running'
        let l:winid = bufwinid(s:term_bufnr)
        if l:winid != -1
          execute l:winid . 'wincmd c'
        else
          botright 10split
          execute 'buffer ' . s:term_bufnr
        endif
      else
        botright terminal ++rows=10
        let s:term_bufnr = bufnr('%')
      endif
    endfunction

    nnoremap <silent> <C-t> :call <SID>ToggleTerminal()<CR>
    tnoremap <silent> <C-t> <C-W>:call <SID>ToggleTerminal()<CR>
    tnoremap <Esc> <C-W>N

    let &t_SI = "\e[6 q"  " Steady vertical bar in Insert mode
    let &t_SR = "\e[4 q"  " Steady underline in Replace mode
    let &t_EI = "\e[2 q"  " Steady block in Normal mode
  '';
}
