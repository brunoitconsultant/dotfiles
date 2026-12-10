" Enable clean color syntax highlighting
syntax on

" Add premium line numbers
" set number
" set relativenumber

" Clean up the screen space
set showcmd
" set cursorline

" Hide the ugly vertical tildes on empty lines
highlight EndOfBuffer ctermfg=black ctermbg=black

" Automatically start in Insert Mode when opening any file
autocmd BufReadPost,BufNewFile * startinsert

set shortmess+=I

"                    Standard 4-character indentation configurations
set tabstop=4      " Renders a hard tab (\t) character as 4 spaces wide
set shiftwidth=4   " Indents by 4 spaces when using the > or < commands
set softtabstop=4  " Makes the Backspace key remove 4 spaces at once like a tab
set expandtab      " Converts all hit tab keystrokes directly into actual spaces

" Automatically create backup and swap directories if they don't exist
if !isdirectory(expand('~/.vim/swap'))
    call mkdir(expand('~/.vim/swap'), 'p')
endif

if !isdirectory(expand('~/.vim/backup'))
    call mkdir(expand('~/.vim/backup'), 'p')
endif

set directory=$HOME/.vim/swap//
set backupdir=$HOME/.vim/backup//

" highlight the current cursor line
set cursorline | highlight CursorLine cterm=NONE ctermbg=237 guibg=#3a3a3a

set title
set titlestring=%t   " %t shows just the filename (use %f for relative path)

" usefull If I dont want linenumbers and want to see some padding in the start of the line
" set foldcolumn=2
" highlight FoldColumn ctermbg=NONE guibg=NONE



syntax on
set t_ut=

function! ClearBackgrounds()
  let groups = [
        \ 'Normal', 'NonText', 'LineNr', 'Folded', 'EndOfBuffer',
        \ 'StatusLine', 'StatusLineNC', 'VertSplit', 'SignColumn',
        \ 'Comment', 'Statement', 'Identifier', 'Constant', 'Special',
        \ 'PreProc', 'Type', 'Underlined', 'Title', 'Directory',
        \ 'netrwPlain', 'netrwDir', 'netrwClassify', 'netrwTreeBar'
        \ ]
  for group in groups
    if hlexists(group)
      execute 'hi ' . group . ' ctermbg=NONE guibg=NONE'
    endif
  endfor
endfunction

augroup TransparentBackground
  autocmd!
  autocmd VimEnter,ColorScheme,BufWinEnter,FileType * call ClearBackgrounds()
augroup END

autocmd FileType c syntax keyword cType b8 c8 u8 u16 u32 u64 i8 i16 i32 i64 f32 f64 s32
