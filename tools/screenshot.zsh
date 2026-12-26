#!/bin/zsh -f
# Opens each scene in MacVim, then saves the window you click to screenshots/.
# Pass scene names to take only those. Set BUNDLE if vim-airline and NERDTree
# are not in ~/.vim/bundle.
root=${0:A:h:h}
(( $# )) || set -- ruby html 256 16
mkdir -p $root/screenshots
cd $root/tools/samples || exit
for scene; do
	mvim --cmd "let g:scene='$scene'" -u ../screenshot.vim -U NONE -N -i NONE -n || exit
	print "Click the MacVim window for $scene."
	screencapture -o -w $root/screenshots/$scene.png || exit
done
