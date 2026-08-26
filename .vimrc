" ============================================================
" 基本設定
" ============================================================
set nocompatible
set encoding=utf-8
syntax enable 
set termguicolors
set number
set cursorline
set wrap
set mouse=a
set laststatus=2
set backspace=indent,eol,start

" ============================================================
" 縮排 / Tab (預設值，個別語言於下方 filetype 區塊覆寫)
" ============================================================
set tabstop=4
set shiftwidth=4
set expandtab
set autoindent
filetype indent on

" ============================================================
" 搜尋
" ============================================================
set hlsearch
set incsearch
set ignorecase
set smartcase

" ============================================================
" 介面 / 操作輔助
" ============================================================
set wildmenu
set showcmd
set showmatch
set undofile
if !isdirectory($HOME . "/.vim/undodir")
    call mkdir($HOME . "/.vim/undodir", "p")
endif
set undodir=~/.vim/undodir
set list
set listchars=tab:▸\ ,trail:·,extends:>,precedes:<

" ============================================================
" 全域行寬標線 (視覺提醒，不影響換行行為) 
" ============================================================
set colorcolumn=80

" ============================================================
" 語系別覆寫設定
" ============================================================
" --- Go ---
" Go：官方慣例使用 tab，不轉空白
autocmd FileType go setlocal noexpandtab tabstop=4 shiftwidth=4
" go.mod / go.sum (舊版 vim 若無內建 filetype 判斷則手動補上)
autocmd BufNewFile,BufRead go.mod setlocal filetype=gomod noexpandtab
autocmd BufNewFile,BufRead go.sum setlocal filetype=gosum noexpandtab

" templ 尚無官方 filetype，暫以 htmldjango 頂著用 ({{ }} 語法較接近)
autocmd BufNewFile,BufRead *.templ set filetype=htmldjango

" --- Python (uv 專案) ---
autocmd FileType python setlocal tabstop=4 shiftwidth=4 expandtab

" --- C / C++ ---
let g:c_syntax_for_h = 1  " .h 一律視為 C；若混寫 C++ 可搭配下方副檔名規則覆寫
autocmd FileType c,cpp setlocal tabstop=4 shiftwidth=4 noexpandtab cindent
autocmd BufNewFile,BufRead *.hpp,*.cpp,*.cc setlocal filetype=cpp

" --- Makefile ---
" 規則區塊須為實際 tab 字元，務必關閉 expandtab，否則 make 會報 missing seperator
autocmd FileType make setlocal noexpandtab tabstop=4 shiftwidth=4
autocmd BufNewFile,BufRead Makefile,makefile,*.mk setlocal filetype=make noexpandtab

" --- Podman / Docker ---
autocmd BufNewFile,BufRead Dockerfile,Dockerfile.*,Containerfile,Containerfile.* setlocal filetype=dockerfile
autocmd BufNewFile,BufRead docker-compose*.yml,docker-compose*.yaml,compose.yml,compose.yaml setlocal filetype=yaml
autocmd BufNewFile,BufRead .containerignore,.dockerignore setlocal filetype=gitignore

" --- Git ---
" gitcommit / gitconfig / gitignore 為 vim 內建 filetype，通常自動判斷正確
" commit message 編輯：依社群慣例限制標題 50 字、內文 72 字並開拼字檢查
autocmd FileType gitcommit setlocal textwidth=72 colorcolumn=51,73 spell

" --- 純文件類型：行寬與自動換行 ---
autocmd FileType markdown,text setlocal textwidth=80 colorcolumn=81 wrap linebreak spell

" --- SQL (PostgreSQL) ---
let g:sql_type_default = 'pgsql'
autocmd FileType sql setlocal tabstop=2 shiftwidth=2 expandtab commentstring=--\ %s

" ============================================================
" 配色：CursorLine / CursorLineNr / LineNr
" 明確清空 cterm/gui 樣式屬性，避免殘留底線導致 "_" 難辨識
" ============================================================
highlight link DefaultCursorLineNr CursorLineNr
highlight CursorLineNr cterm=NONE ctermfg=226 ctermbg=238 gui=NONE guifg=#ffff00 guibg=#444444
highlight CursorLine   cterm=NONE             ctermbg=236 gui=NONE               guibg=#303030
highlight LineNr                  ctermfg=240                      guifg=#585858

" 離開視窗時淡化游標行提示，聚焦視窗時恢復
autocmd WinLeave * setlocal nocursorline | highlight! link CursorLineNr Comment 
autocmd WinEnter,BufWinEnter * setlocal cursorline | highlight! link CursorLineNr DefaultCursorLineNr

" ============================================================
" 按鍵對應 
" ============================================================
nnoremap <silent> <Esc><Esc> :nohlsearch<CR>

" 視窗間移動
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" 分割視窗
nnoremap ss :split<CR>
nnoremap vv :vsplit<CR>

" 視窗大小調整
nnoremap <C-Up>    :resize +3<CR>
nnoremap <C-Down>  :resize -3<CR>
nnoremap <C-Left>  :vertical resize -3<CR>
nnoremap <C-Right> :vertical resize +3<CR>

" 視窗等寬 / 最大化切換
nnoremap se <C-w>=:let t:zoomed=0<CR>
nnoremap sm :call ToggleWindowZoom()<CR>

" 跳轉後自動將游標所在行置中，方便閱讀上下文
nnoremap n nzz
nnoremap N Nzz
nnoremap <C-d> <C-d>zz
nnoremap <C-u> <C-u>zz
nnoremap G Gzz

function! ToggleWindowZoom()
    if exists('t:zoomed') && t:zoomed == 1
        execute "normal! \<C-w>="
        let t:zoomed = 0
    else
        execute "normal! \<C-w>_\<C-w>|"
        let t:zoomed = 1
    endif
endfunction

" ============================================================
" 剪貼簿整合 (WSL2 / macOS / Linux) 
" ============================================================
if executable('clip.exe')
    " Windows / WSL2
    augroup WSLClipboard
        autocmd!
        autocmd TextYankPost * if v:event.regname == '' | call system('iconv -t UTF-16LE | clip.exe', @") | endif
    augroup END
elseif executable('pbcopy')
    " macOS
    augroup MacClipboard
        autocmd!
        autocmd TextYankPost * if v:event.regname == '' | call system('pbcopy', @") | endif
    augroup END
else
    " Linux xclip
    set clipboard=unnamedplus
endif

" ============================================================
" netrw (內建檔案總管) 
" ============================================================
let g:netrw_banner       = 0  " 不顯示上方說明橫幅 
let g:netrw_liststyle    = 3  " 樹狀顯示 (tree style) 
let g:netrw_browse_split = 4  " 選檔後於前次使用的視窗開啟 
let g:netrw_winsize      = 25 " 視窗寬度佔比 25%

" 常用操作提示：
"   <C-n>    開啟 / 關閉檔案總管
"   Enter    展開或收合資料夾，或是打開檔案
"   o        在新水平分割視窗打開選中的檔案
"   v        在新垂直分割視窗打開選中的檔案
"   R        對目前的檔案或資料夾進行重新命名
"   D        刪除目前的檔案

nnoremap <silent> <C-n> :Lexplore<CR>

