" The vimrc for screenshot.zsh. Sets up the scene named in g:scene with only
" this theme, vim-airline and NERDTree.
let s:root = expand('<sfile>:p:h:h')
let s:bundle = empty($BUNDLE) ? expand('~/.vim/bundle') : $BUNDLE
let &runtimepath = join([s:root, s:bundle . '/vim-airline', s:bundle . '/nerdtree', $VIMRUNTIME], ',')

let g:airline_theme = 'darkplus'
let g:airline_powerline_fonts = 1
let g:airline#extensions#tabline#enabled = 1
let g:airline#extensions#whitespace#enabled = 0
let g:NERDTreeWinSize = 24

syntax on
filetype plugin on
colorscheme darkplus
set number cursorline laststatus=2 noshowmode nofoldenable hidden shortmess+=IF
set title titlestring=vim-darkplus
if has('gui_running')
	set guifont=SFMonoNF-Regular:h14,Menlo:h14 guioptions= columns=106 lines=30
endif

" Ruby with NERDTree
function! s:ruby() abort
	edit sample.rb
	NERDTree .
	wincmd p
	call cursor(12, 9)
endfunction

" CSS in two windows above HTML with the completion menu open
function! s:html() abort
	edit sample.css
	split sample.html
	wincmd x
	vsplit
	call cursor(20, 1)
	normal! zt
	wincmd b
	call search('<meta $', 'w')
	call feedkeys("Acon\<C-N>\<C-N>", 't')
endfunction

" This theme in a terminal with 256 colors
function! s:terminal() abort
	call s:plain()
	call term_start([exepath(v:progpath), '-v', '-u', 'NONE', '-N', '-i', 'NONE', '-n', '-R',
		\ '--cmd', 'set t_Co=256 notermguicolors rtp^=' . fnameescape(s:root),
		\ '-c', 'syntax on | colorscheme darkplus | set number ruler nofoldenable shortmess+=F',
		\ '-c', 'call search("General appearance") | normal! zt',
		\ s:root . '/colors/darkplus.vim'],
		\ {'curwin': 1, 'env': {'TERM': 'xterm-256color'}})
endfunction

" The 16 color version drawn with the base16 palette. MacVim's terminal shows
" these colors in black and white.
function! s:base16() abort
	let l:palette = []
	for l:line in readfile(s:root . '/base16/templates/shell/scripts/base16-darkplus.sh')
		let l:match = matchlist(l:line, '^color\d\d=\(\$color\(\d\d\)\|"\(..\)/\(..\)/\(..\)"\)')
		if !empty(l:match) && len(l:palette) < 16
			call add(l:palette, empty(l:match[2]) ? '#' . join(l:match[3:5], '') : l:palette[str2nr(l:match[2])])
		endif
	endfor
	call s:plain()
	execute 'edit' fnameescape(s:root . '/colors/darkplus.vim')
	set t_Co=16 number ruler nocursorline
	let g:darkplus_term256 = 0
	colorscheme darkplus
	for l:group in hlget()
		if has_key(l:group, 'linksto') || has_key(l:group, 'cleared')
			continue
		endif
		let l:new = {'name': l:group.name, 'gui': get(l:group, 'cterm', {})}
		for l:part in ['fg', 'bg']
			let l:color = get(l:group, 'cterm' . l:part, '')
			let l:new['gui' . l:part] = l:color =~# '^\d\+$' ? l:palette[l:color] : 'NONE'
		endfor
		call hlset([l:new])
	endfor
	call search('General appearance')
	normal! zt
endfunction

" Hides airline and everything else around the text
function! s:plain() abort
	AirlineToggle
	set nonumber laststatus=0 showtabline=0 noruler
endfunction

autocmd VimEnter * ++nested
	\ if g:scene ==# 'ruby' | call s:ruby()
	\ | elseif g:scene ==# 'html' | call s:html()
	\ | elseif g:scene ==# '256' | call s:terminal()
	\ | else | call s:base16()
	\ | endif
