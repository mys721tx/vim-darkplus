# vim-darkplus

A dark color scheme for [Vim](https://www.vim.org/) and Neovim, based on the
Dark+ theme of [Visual Studio Code](https://code.visualstudio.com/). It includes
themes for [vim-airline](https://github.com/vim-airline/vim-airline) and
[lightline](https://github.com/itchyny/lightline.vim).

This is a fork of [vim-code-dark](https://github.com/tomasiser/vim-code-dark) by
Tomáš Iser.

See also [vim-darkmodern](https://github.com/mys721tx/vim-darkmodern)
and [vim-dark2026](https://github.com/mys721tx/vim-dark2026).

![Ruby and NERDTree in MacVim](screenshots/ruby.png)
![CSS and HTML in MacVim](screenshots/html.png)

## Installation

With [vim-plug](https://github.com/junegunn/vim-plug):

```vim
Plug 'mys721tx/vim-darkplus'
```

Or as a Vim package:

```zsh
git clone https://github.com/mys721tx/vim-darkplus ~/.vim/pack/themes/start/vim-darkplus
```

For Neovim, clone into `~/.local/share/nvim/site/pack/themes/start` instead.

Then enable it in your `.vimrc`:

```vim
colorscheme darkplus
```

### From vim-code-dark

Replace `codedark` with `darkplus` in your `.vimrc`, including the options:
`g:codedark_italics` is now `g:darkplus_italics`.

Instead of `g:codedark_modern`, use
[vim-darkmodern](https://github.com/mys721tx/vim-darkmodern).

## Options

Set these before `colorscheme darkplus`:

```vim
" Use fewer colors, like the older Visual Studio style
let g:darkplus_conservative=1
" Use italics for comments
let g:darkplus_italics=1
" Make the background transparent
let g:darkplus_transparent=1
" Use 256 colors whatever t_Co says
let g:darkplus_term256=1
```

For the status line themes:

```vim
let g:airline_theme='darkplus'
let g:lightline={'colorscheme': 'darkplus'}
```

## Terminals

GUIs and terminals with `termguicolors` set show the exact colors. Other
terminals get the nearest of 256 colors.

![Vim script in 256 colors](screenshots/256.png)

If the colors or the background look wrong, add this before the color scheme:

```vim
set t_Co=256
set t_ut=
```

For a terminal with only 8 or 16 colors, change its palette:

- With [base16-shell](https://github.com/chriskempson/base16-shell), copy
  `base16/templates/shell/scripts/base16-darkplus.sh` into its `scripts` folder
  and run `base16_darkplus` in a new shell.
- With PuTTY, import `base16/templates/putty/putty/base16-darkplus.reg` and load
  the `darkplus` session.

![Vim script in 16 colors](screenshots/16.png)

## Color palette

![Color palette](palette.svg)

After changing a color, regenerate the palette:

```zsh
python3 tools/palette.py
```

To retake the screenshots with MacVim, run this and click each window it opens:

```zsh
tools/screenshot.zsh
```

## License

[MIT](LICENSE)
