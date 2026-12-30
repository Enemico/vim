set encoding=utf-8
set fileencoding=utf-8
syntax on
set nocompatible
autocmd FileType yaml setlocal ts=2 sts=2 sw=2 expandtab indentkeys-=0# indentkeys-=<:> foldmethod=syntax nofoldenable
filetype plugin indent on

call plug#begin()
Plug 'tpope/vim-sensible'
Plug 'vim-syntastic/syntastic'
Plug 'ntpeters/vim-better-whitespace'
Plug 'dense-analysis/ale'
Plug 'neoclide/coc.nvim', {'branch': 'release'}
Plug 'Glench/Vim-Jinja2-Syntax'
Plug 'nathanaelkane/vim-indent-guides'
Plug 'github/copilot.vim'
Plug 'rodjek/vim-puppet'
Plug 'hashivim/vim-terraform'
Plug 'pearofducks/ansible-vim'
Plug 'rishi-opensource/vim-claude-code'
Plug 'VimWei/vim-markdown-plus'
Plug 'tpope/vim-markdown'
Plug 'morhetz/gruvbox'
call plug#end()

let g:markdown_fenced_languages = ['python', 'go', 'sh', 'yaml', 'json', 'terraform', 'sql']

" copilot should use tab for accepting completions and navigating snippets
let g:copilot_no_tab_map = 1
imap <silent><script><expr> <C-J> copilot#Accept("\<Tab>")

" colorscheme peaksea

let g:better_whitespace_enabled = 1
let g:strip_whitespace_on_save = 1
let g:indentlLine_char = '|'

fun! Getchar()
        let c = getchar()
        if c != 0
        ⦙       let c = nr2char(c)
        endif
        return c
endfun

let g:sls_use_jinja_syntax = 1

let g:terraform_align=1
let g:syntastic_python_checkers = ['pyflakes']
" let g:syntastic_always_populate_loc_list = 1
" let g:syntastic_auto_loc_list = 1
" let g:syntastic_check_on_open = 1
" let g:syntastic_check_on_wq = 0


set termguicolors

let g:gruvbox_contrast_dark = 'medium'
let g:gruvbox_italic = '1'
let g:indent_guides_enable_on_vim_startup = 0


set undofile
set undodir=~/.vim/undodir
" Use Vim settings, rather then Vi settings (much better!).
" This must be first, because it changes other options as a side effect.

set modelines=0

" allow backspacing over everything in insert mode
set backspace=indent,eol,start
set autoindent		" always set autoindenting on
set nobackup		" do not keep a backup file, use versions instead
set history=50		" keep 50 lines of command line history
set ruler		" show the cursor position all the time
set showcmd		" display incomplete commands
set incsearch		" do incremental searching
set shiftwidth=2
set tabstop=2
set expandtab

" set foldmethod=syntax
" set foldlevelstart=2

set termwinscroll=70000
set termwinkey=<c-A>
tnoremap <A-[> <C-A>:tabp<Return>
tnoremap <A-]> <C-A>:tabn<Return>

au FileType go map ,1 :w<CR>:GoBuild<CR>
au FileType go map ,2 :w<CR>:GoVet<CR>
au FileType go map ,3 :w<CR>:GoTest<CR>
au FileType go map ,4 :w<CR>:GoDebugStart<CR>

set guitablabel=[%N]\ %f

" Switch syntax highlighting on, when the terminal has colors
" Also switch on highlighting the last used search pattern.
if &t_Co > 2 || has("gui_running")
  set hlsearch
endif

highlight ForbiddenWhitespace ctermbg=red guibg=red
match ForbiddenWhitespace /\s\+$\|\t/

" Only do this part when compiled with support for autocommands.
if has("autocmd")

  " Enable file type detection.
  " Use the default filetype settings, so that mail gets 'tw' set to 72,
  " 'cindent' is on in C files, etc.
  " Also load indent files, to automatically do language-dependent indenting.

  " For all text files set 'textwidth' to 78 characters.
  autocmd FileType text setlocal textwidth=78

  " When editing a file, always jump to the last known cursor position.
  " Don't do it when the position is invalid or when inside an event handler
  " (happens when dropping a file on gvim).
  autocmd BufReadPost *
    \ if line("'\"") > 0 && line("'\"") <= line("$") |
    \   exe "normal g`\"" |
    \ endif
	autocmd Filetype *
		    \	if &omnifunc == "" |
		    \		setlocal omnifunc=syntaxcomplete#Complete |
		    \	endif

  set spelllang=nb,en

  " autocmd FileType markdown setlocal spell spellcapcheck=
  autocmd FileType markdown setlocal conceallevel=2 nofoldenable
  autocmd FileType gitcommit setlocal spell

  autocmd FileType go     setlocal shiftwidth=0 softtabstop=0 tabstop=4 noexpandtab
  autocmd FileType go     :match ForbiddenWhitespace /\s\+$/ " allow tabs

  autocmd FileType python     setlocal nofoldenable

  autocmd FileType terraform     setlocal foldlevelstart=0

  autocmd BufNewFile,BufRead *.pp set tabstop=2 | set softtabstop=2 | set shiftwidth=2 | set expandtab

endif " has("autocmd")

if &term == "screen"
  set t_ts=k
  set t_fs=\
endif

if executable('ag')
  let g:ackprg = 'ag --vimgrep'
endif

"let g:terraform_fold_sections=1

autocmd BufRead,BufNewFile *.yaml,*.yml,*.sls IndentGuidesEnable
autocmd BufLeave * IndentGuidesDisable
hi IndentGuidesEven ctermbg=238
hi IndentGuidesOdd ctermbg=236

nmap ; :Buffers<CR>
command! -range -nargs=0 Saltenc <line1>,<line2>!tr -d '\n' | gpg --armor --batch --trust-model always --encrypt -r salt

set visualbell

"ale
let g:ale_python_auto_pipenv = 1
let g:ale_fix_on_save = 1
let g:ale_fixers = {
\   '*': ['remove_trailing_lines', 'trim_whitespace'],
\   'python': ['remove_trailing_lines', 'trim_whitespace', 'reorder-python-imports', 'black'],
\   'terraform': ['remove_trailing_lines', 'trim_whitespace', 'terraform']
\}
let g:ale_linters = {
\   'terraform': ['tflint']
\}
let g:ale_linter_aliases = {
\   'sls': 'salt'
\}

"coc
let g:coc_node_path = '/home/linuxbrew/.linuxbrew/opt/node@22/bin/node'
let g:coc_global_extensions = [
\  'coc-css',
\  'coc-explorer',
\  'coc-json',
\  'coc-go',
\  'coc-lists',
\  'coc-pyright',
\  'coc-sh',
\  'coc-snippets',
\  'coc-sql',
\  'coc-yaml'
\]
nnoremap <space>e :CocCommand explorer<CR>

" TextEdit might fail if hidden is not set.
"set hidden

" Give more space for displaying messages.
"set cmdheight=2

" Having longer updatetime (default is 4000 ms = 4 s) leads to noticeable
" delays and poor user experience.
set updatetime=300

" Don't pass messages to |ins-completion-menu|.
set shortmess+=c

" Always show the signcolumn, otherwise it would shift the text each time
" diagnostics appear/become resolved.
set signcolumn=number

" Use tab for trigger completion with characters ahead and navigate.
" NOTE: Use command ':verbose imap <tab>' to make sure tab is not mapped by
" other plugin before putting this into your config.
"inoremap <silent><expr> <TAB>
"      \ pumvisible() ? "\<C-n>" :
"      \ <SID>check_back_space() ? "\<TAB>" :
"      \ coc#refresh()
inoremap <silent><expr> <TAB>
      \ pumvisible() ? "\<C-n>" :
      \ coc#expandableOrJumpable() ? "\<C-r>=coc#rpc#request('doKeymap', ['snippets-expand-jump',''])\<CR>" :
      \ <SID>check_back_space() ? "\<TAB>" :
      \ coc#refresh()
inoremap <expr><S-TAB> pumvisible() ? "\<C-p>" : "\<C-h>"


function! s:check_back_space() abort
  let col = col('.') - 1
  return !col || getline('.')[col - 1]  =~# '\s'
endfunction

" Make <CR> auto-select the first completion item and notify coc.nvim to
" format on enter, <cr> could be remapped by other vim plugin
inoremap <silent><expr> <cr> pumvisible() ? coc#_select_confirm()
                              \: "\<C-g>u\<CR>\<c-r>=coc#on_enter()\<CR>"

" Use `[g` and `]g` to navigate diagnostics
" Use `:CocDiagnostics` to get all diagnostics of current buffer in location list.
nmap <silent> [g <Plug>(coc-diagnostic-prev)
nmap <silent> ]g <Plug>(coc-diagnostic-next)

" GoTo code navigation.
nmap <silent> gd <Plug>(coc-definition)
nmap <silent> gy <Plug>(coc-type-definition)
nmap <silent> gi <Plug>(coc-implementation)
nmap <silent> gr <Plug>(coc-references)

" Use K to show documentation in preview window.
nnoremap <silent> K :call <SID>show_documentation()<CR>

function! s:show_documentation()
  if (index(['vim','help'], &filetype) >= 0)
    execute 'h '.expand('<cword>')
  elseif (coc#rpc#ready())
    call CocActionAsync('doHover')
  else
    execute '!' . &keywordprg . " " . expand('<cword>')
  endif
endfunction

" Highlight the symbol and its references when holding the cursor.
autocmd CursorHold * silent call CocActionAsync('highlight')

" Symbol renaming.
nmap <leader>rn <Plug>(coc-rename)

" Formatting selected code.
xmap <leader>f  <Plug>(coc-format-selected)
nmap <leader>f  <Plug>(coc-format-selected)

augroup mygroup
  autocmd!
  " Setup formatexpr specified filetype(s).
  autocmd FileType typescript,json setl formatexpr=CocAction('formatSelected')
  " Update signature help on jump placeholder.
  autocmd User CocJumpPlaceholder call CocActionAsync('showSignatureHelp')
augroup end

" Applying codeAction to the selected region.
" Example: `<leader>aap` for current paragraph
xmap <leader>a  <Plug>(coc-codeaction-selected)
nmap <leader>a  <Plug>(coc-codeaction-selected)

" Remap keys for applying codeAction to the current buffer.
nmap <leader>ac  <Plug>(coc-codeaction)
" Apply AutoFix to problem on the current line.
nmap <leader>qf  <Plug>(coc-fix-current)

" Map function and class text objects
" NOTE: Requires 'textDocument.documentSymbol' support from the language server.
xmap if <Plug>(coc-funcobj-i)
omap if <Plug>(coc-funcobj-i)
xmap af <Plug>(coc-funcobj-a)
omap af <Plug>(coc-funcobj-a)
xmap ic <Plug>(coc-classobj-i)
omap ic <Plug>(coc-classobj-i)
xmap ac <Plug>(coc-classobj-a)
omap ac <Plug>(coc-classobj-a)

" Remap <C-f> and <C-b> for scroll float windows/popups.
if has('nvim-0.4.0') || has('patch-8.2.0750')
  nnoremap <silent><nowait><expr> <C-f> coc#float#has_scroll() ? coc#float#scroll(1) : "\<C-f>"
  nnoremap <silent><nowait><expr> <C-b> coc#float#has_scroll() ? coc#float#scroll(0) : "\<C-b>"
  inoremap <silent><nowait><expr> <C-f> coc#float#has_scroll() ? "\<c-r>=coc#float#scroll(1)\<cr>" : "\<Right>"
  inoremap <silent><nowait><expr> <C-b> coc#float#has_scroll() ? "\<c-r>=coc#float#scroll(0)\<cr>" : "\<Left>"
  vnoremap <silent><nowait><expr> <C-f> coc#float#has_scroll() ? coc#float#scroll(1) : "\<C-f>"
  vnoremap <silent><nowait><expr> <C-b> coc#float#has_scroll() ? coc#float#scroll(0) : "\<C-b>"
endif

"pipenv
let g:pipenv_lsp_server_name = ''
let g:lsp_loaded = 0

" colorscheme gruvbox
" colorscheme retrobox
" colorscheme ron
colorscheme zaibatsu
hi Normal guifg=#ffffff guibg=#000000
