" === 42 header ===
let g:user42 = 'yeah_its_me'
let g:mail42 = 'yeah_its_me@student.42.fr'


" === Clean CoC UI Settings ===
set shortmess+=c           " Don't pass messages to |ins-completion-menu|
set signcolumn=no          " Hide the left column (no red dots/icons)


" === Auto-hide line numbers while selecting (visual mode) ===
augroup HideNumbersOnVisual
  autocmd!
  " When entering Visual mode → hide numbers
  autocmd ModeChanged *:[vV\x16]* set nonumber norelativenumber nohlsearch
  " When leaving Visual mode → show them again
  autocmd ModeChanged [vV\x16]*:* set number norelativenumber nohlsearch
augroup END

" === Appearance settings ===
syntax on               " Enable syntax highlighting (color)
set number              " Show line numbers
set norelativenumber    " Show absolute line numbers
set cursorline          " Highlight the current line
set nocursorcolumn

highlight LineNr ctermfg=242
highlight CursorLineNr ctermfg=215 cterm=bold
hi CursorLine guibg=#1C323C ctermbg=236

" === Mouse support ===
set mouse=a                " Enable mouse in all modes
set mousemodel=popup_setpos

" === Enable automatic indentation
set autoindent
set smartindent
set noexpandtab          " Use actual tabs, not spaces
set tabstop=3            " Tab appears as 3 spaces
set shiftwidth=3         " Indent width = 1 tab (3 spaces)
set softtabstop=3        " Makes backspace treat tab as 3 spaces

" === Use system clipboard
set clipboard=unnamedplus

" === Searching & Navigation ===
set hlsearch incsearch ignorecase smartcase

" === Scroll Offset ===
set scrolloff=5          " Keep 5 lines above/below cursor

" === Folding setup ===
set foldcolumn=1

" Use syntax-based folding
set foldmethod=syntax
set foldlevelstart=99

" Customize fold symbols
set fillchars=foldopen:▼,foldsep:│


" === Auto-remove trailing spaces on save with notification ===
augroup TrimTrailingSpaces
    autocmd!
    autocmd BufWritePre * :%s/\s\+$//e
    autocmd BufWritePre * silent! %s/\($\n\s*\)\+\%$//
augroup END

" === Works in Normal, Insert, and Visual modes
nnoremap <C-a> ggVG
inoremap <C-a> <Esc>ggVG
vnoremap <C-a> <Esc>ggVG

" === Ctrl+B - Go to beginning of line (like 0)
nnoremap <C-b> 0
inoremap <C-b> <Esc>0i
vnoremap <C-b> 0

" === Ctrl+E - Go to end of line (like $)
nnoremap <C-e> $
inoremap <C-e> <Esc>$i
vnoremap <C-e> $

" === Clipboard mappings ===
vnoremap <C-c> "+y       " Ctrl+C copies selected text to system clipboard
nnoremap <C-c> "+yy      " Ctrl+C copies the current line in normal mode

" === Ctrl+X to save and quit (:wq)
nnoremap <C-x> :wq<CR>
inoremap <C-x> <Esc>:wq<CR>

" === Ctrl+S to save (:w)
nnoremap <C-s> :w<CR>
inoremap <C-s> <Esc>:w<CR>

" === Quick close with F3 ===
nnoremap <F3> :q!<CR>
inoremap <F3> <Esc>:q!<CR>

" === Ctrl+W to insert {} ===
nnoremap <C-w> i<CR>{<CR><CR>}<Esc>ki<BS><CR>
inoremap <C-w> <CR>{<CR><CR>}<Esc>ki<BS><CR>

" === Insert mode: Ctrl+F inserts ()
inoremap <C-f> <Space>()<Left>
nnoremap <C-f> i<Space>()<Left><Esc>

" === Ctrl+Z to undo ===
nnoremap <C-z> u
inoremap <C-z> <Esc>ui
vnoremap <C-z> <Esc>u

" === Ctrl+R to redo ===
nnoremap <C-r> <C-r>
inoremap <C-r> <Esc><C-r>i
vnoremap <C-r> <Esc><C-r>

" === Quick close with F4 ===
nnoremap <F4> :wq<CR> :q!<CR>
inoremap <F4> <Esc>:wq<CR> <Esc>:q!<CR>

" === Terminal Tab Opener with F7 ===
nnoremap <F8> :tab terminal<CR>
inoremap <F8> <Esc>:tab terminal<CR>i
vnoremap <F8> <Esc>:tab terminal<CR>
tnoremap <F8> <C-\><C-n>:tab terminal<CR>

" ESC to close terminal tab and return to previous tab with cursor fix
tnoremap <F7> <C-\><C-n>:q!<CR>

" move to next tab in terminal
tnoremap <C-Right> <C-\><C-n>gt
tnoremap <C-Left> <C-\><C-n>gT

" Copy selection in Terminal and return to Insert mode
tnoremap <C-c> <C-\><C-n>"+y
tnoremap <C-v> <C-\><C-N>"+pi

" === Tab navigation shortcuts ===
" Go to next tab (cycles through tabs)
nnoremap <C-Right> gt
inoremap <C-Right> <Esc>gt
vnoremap <C-Right> <Esc>gt

" Go to previous tab
nnoremap <C-Left> gT
inoremap <C-Left> <Esc>gT
vnoremap <C-Left> <Esc>gT

" === Window navigation to  Move left to NERDTree or Move right to file ===
nnoremap <C-Up> <C-w>h
nnoremap <C-Down> <C-w>l

" Also work in insert mode
inoremap <C-Up> <Esc><C-w>h
inoremap <C-Down> <Esc><C-w>l

" === F5 inserts #include <unistd.h> ===
nnoremap <F5> i#include <unistd.h><CR><CR><Esc>
inoremap <F5> #include <unistd.h><CR><CR>

" === F6 inserts #include <unistd.h> ===
nnoremap <F6> i#include <stdio.h><CR><CR>int<Tab>main(int argc, char *argv[])<CR>{<CR><CR>return (0);<CR>}<Esc>kki<BS><CR>
inoremap <F6> #include <stdio.h><CR><CR>int<Tab>main(int argc, char *argv[])<CR>{<CR><CR>return (0);<CR>}<Esc>kki<BS><CR>

" === F6 inserts #include <unistd.h> ===
nnoremap <C-F6> i#include <stdio.h><CR><CR>int<Tab>main(void)<CR>{<CR><CR>return (0);<CR>}<Esc>kki<BS><CR>
inoremap <C-F6> #include <stdio.h><CR><CR>int<Tab>main(void)<CR>{<CR><CR>return (0);<CR>}<Esc>kki<BS><CR>

" === Real-time unmatched bracket highlighter (FULL FILE SCAN) ===
let g:unmatched_bracket_ids = []
let g:last_bracket_check_pos = [0, 0]
let g:bracket_check_timer = 0

function! HighlightUnmatchedBrackets()
    " Don't run if we're in the middle of something or in special buffers
    if mode() == 'c' || mode() == 'i' && getcmdtype() != '' || &buftype != ''
        return
    endif

    " Safely clear previous highlights
    if exists('g:unmatched_bracket_ids') && !empty(g:unmatched_bracket_ids)
        for id in g:unmatched_bracket_ids
            " Check if the ID is still valid before deleting
            try
                call matchdelete(id)
            catch /E803/
                " ID not found - ignore and continue
            endtry
        endfor
    endif
    let g:unmatched_bracket_ids = []

    " Define matching pairs
    let pairs = {'(': ')', '{': '}', '[': ']'}
    let open_brackets = keys(pairs)
    let close_brackets = values(pairs)

    " Stack to track open brackets: [char, line, column]
    let stack = []

    " Scan entire buffer line by line (FULL FILE)
    for lnum in range(1, line('$'))
        let line = getline(lnum)
        for col in range(len(line))
            let char = line[col]

            " If opening bracket, push to stack
            if index(open_brackets, char) >= 0
                call add(stack, [char, lnum, col + 1])
            " If closing bracket, check last on stack
            elseif index(close_brackets, char) >= 0
                if !empty(stack)
                    let last = stack[-1]
                    " If last open matches this close, pop it
                    if has_key(pairs, last[0]) && pairs[last[0]] == char
                        call remove(stack, -1)
                    else
                        " Mismatched close
                        try
                            let id = matchaddpos('Error', [[lnum, col + 1]])
                            call add(g:unmatched_bracket_ids, id)
                        catch /E798/
                            " Error group not found - ignore
                        endtry
                    endif
                else
                    " No open bracket for this close
                    try
                        let id = matchaddpos('Error', [[lnum, col + 1]])
                        call add(g:unmatched_bracket_ids, id)
                    catch /E798/
                        " Error group not found - ignore
                    endtry
                endif
            endif
        endfor
    endfor

    " Highlight any leftover unmatched opening brackets
    for item in stack
        try
            let id = matchaddpos('Error', [[item[1], item[2]]])
            call add(g:unmatched_bracket_ids, id)
        catch /E798/
            " Error group not found - ignore
        endtry
    endfor
endfunction

" Debounced trigger function for better performance
function! DebouncedBracketCheck()
    " Cancel existing timer
    if exists('g:bracket_check_timer') && g:bracket_check_timer > 0
        try
            call timer_stop(g:bracket_check_timer)
        catch
            " Timer already stopped or invalid - ignore
        endtry
    endif

    " Set new timer (300ms delay to prevent lag but still update)
    let g:bracket_check_timer = timer_start(300, {-> HighlightUnmatchedBrackets()})
endfunction

" Trigger on cursor move and text changes - but only in normal buffers
augroup BracketHighlighter
    autocmd!
    autocmd CursorMoved,CursorMovedI * call DebouncedBracketCheck()
    autocmd TextChanged,TextChangedI * call HighlightUnmatchedBrackets()
    autocmd BufRead,BufWritePost * call HighlightUnmatchedBrackets()
augroup END

highlight Error ctermfg=NONE ctermbg=Red guifg=NONE guibg=Red


" === Double-click on parenthesis to jump to match ===
function! JumpToMatchingParen()
    " Get the character under the cursor (Vim uses 1-based columns)
    let col_num = col('.')
    if col_num == 0
        return
    endif

    let line_content = getline('.')
    if col_num > len(line_content)
        return
    endif

    let char = line_content[col_num - 1]

    " Define matching pairs
    let pairs = {'(': ')', '{': '}', '[': ']', ')': '(', '}': '{', ']': '['}

    " Check if the character is a bracket
    if has_key(pairs, char)
        " Save cursor position
        let save_pos = getpos('.')

        " Try to jump to matching bracket
        normal! %

        " Get new cursor position
        let new_pos = getpos('.')

        " If position didn't change (no match found), restore original position
        if save_pos == new_pos
            call setpos('.', save_pos)
        endif
    endif
endfunction

" Map double-click in normal mode to jump to matching bracket
nnoremap <silent> <2-LeftMouse> :call JumpToMatchingParen()<CR>
inoremap <silent> <2-LeftMouse> <Esc>:call JumpToMatchingParen()<CR>i

" === VS Code-like Indentation Guides ===
set list listchars=tab:\│\ ,trail:·,nbsp:· " Show indentation guides
highlight SpecialKey ctermfg=7 guifg=#404040


" === Plugins ===
call plug#begin('~/.vim/plugged')

" Color schemes (keeping only the ones not in your removal list)
Plug 'bluz71/vim-nightfly-colors'           " Nightfly
Plug 'catppuccin/vim', { 'as': 'catppuccin' } " Catppuccin (mocha only)
Plug 'EdenEast/nightfox.nvim'                " Keeping duskfox only
Plug 'srcery-colors/srcery-vim'                      " Srcery

" Additional Vim-compatible themes (keeping only the ones not in your removal list)
Plug 'dracula/vim', { 'as': 'dracula' }
Plug 'fcpg/vim-farout'

" File explorer
Plug 'preservim/nerdtree'

" NERDTree icons (for Vim)
Plug 'ryanoasis/vim-devicons'          " Adds file type icons
Plug 'tiagofumo/vim-nerdtree-syntax-highlight' " Better syntax highlighting for NERDTree

" Autocomplete engine
Plug 'neoclide/coc.nvim', {'branch': 'release'}

call plug#end()

" NERDTree shortcut
nnoremap <F2> :NERDTree<CR>
set encoding=UTF-8
scriptencoding utf-8

" vim-devicons configuration for WSL/Windows
let g:WebDevIconsUnicodeDecorateFolderNodes = 1
let g:DevIconsEnableFoldersOpenClose = 1
let g:WebDevIconsUnicodeDecorateFileNodes = 1
let g:WebDevIconsOS = 'Windows'  " Changed from 'Unix' to 'Windows'
let g:WebDevIconsUnicodeGlyphDoubleWidth = 1
let g:WebDevIconsNerdFontBeforeActivating = 1

" Force vim-devicons to use the correct glyphs
let g:WebDevIconsGetFileTypeSymbol = 'WebDevIconsGetFileTypeSymbol'
let g:WebDevIconsGetFileFormatSymbol = 'WebDevIconsGetFileFormatSymbol'
let g:WebDevIconsNerdFontAfterActivating = 1
let g:WebDevIconsUnicodeDecorateFileNodesExtensionSymbols = {}
let g:WebDevIconsUnicodeDecorateFileNodesDefaultSymbol = ''
let g:WebDevIconsUnicodeDecorateFolderNodesDefaultSymbol = ''
let g:WebDevIconsUnicodeDecorateFolderNodesOpenSymbol = ''

" Specific file type icons
let g:WebDevIconsUnicodeDecorateFileNodesExtensionSymbols['js'] = ''
let g:WebDevIconsUnicodeDecorateFileNodesExtensionSymbols['jsx'] = ''
let g:WebDevIconsUnicodeDecorateFileNodesExtensionSymbols['ts'] = ''
let g:WebDevIconsUnicodeDecorateFileNodesExtensionSymbols['tsx'] = ''
let g:WebDevIconsUnicodeDecorateFileNodesExtensionSymbols['html'] = ''
let g:WebDevIconsUnicodeDecorateFileNodesExtensionSymbols['css'] = ''
let g:WebDevIconsUnicodeDecorateFileNodesExtensionSymbols['json'] = ''
let g:WebDevIconsUnicodeDecorateFileNodesExtensionSymbols['md'] = ''
let g:WebDevIconsUnicodeDecorateFileNodesExtensionSymbols['c'] = ''
let g:WebDevIconsUnicodeDecorateFileNodesExtensionSymbols['cpp'] = ''
let g:WebDevIconsUnicodeDecorateFileNodesExtensionSymbols['py'] = ''
let g:WebDevIconsUnicodeDecorateFileNodesExtensionSymbols['rb'] = ''
let g:WebDevIconsUnicodeDecorateFileNodesExtensionSymbols['go'] = ''
let g:WebDevIconsUnicodeDecorateFileNodesExtensionSymbols['rs'] = ''
let g:WebDevIconsUnicodeDecorateFileNodesExtensionSymbols['java'] = ''
let g:WebDevIconsUnicodeDecorateFileNodesExtensionSymbols['sh'] = ''
let g:WebDevIconsUnicodeDecorateFileNodesExtensionSymbols['vim'] = ''

" NERDTree syntax highlighting
let g:NERDTreeFileExtensionHighlightFullName = 1
let g:NERDTreeExactMatchHighlightFullName = 1
let g:NERDTreePatternMatchHighlightFullName = 1

" === Quick theme switcher ===
let g:themes = [
    \ 'nightfly',
    \ 'srcery',
    \ 'farout',
    \ 'catppuccin_mocha',
    \ 'duskfox',
    \ 'dracula'
\ ]

let g:current_theme = 0

" === Quick theme switcher (updated to remove specified themes) ===
set termguicolors
colorscheme catppuccin_mocha

" Use Enter to confirm autocomplete popup
inoremap <silent><expr> <CR> pumvisible() ? coc#_select_confirm() : "\<CR>"

" Apply the initial theme
execute 'colorscheme ' . g:themes[g:current_theme]

" Strong yellow match for both parentheses - MUST come AFTER colorscheme
highlight MatchParen guifg=#000000 guibg=#FFD700 gui=bold

function! CycleTheme()
    let g:current_theme = (g:current_theme + 1) % len(g:themes)
    execute 'colorscheme ' . g:themes[g:current_theme]

    " Reapply the custom MatchParen highlight after theme change
    highlight MatchParen guifg=#000000 guibg=#FFD700 gui=bold

    echo 'Theme: ' . g:themes[g:current_theme]
endfunction

nnoremap <F9> :call CycleTheme()<CR>
