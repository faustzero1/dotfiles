#!/bin/sh
# Install the dotfiles into $HOME.
#   ./install.sh      copy   (default: your own files, edit freely)
#   ./install.sh -l   link   (maintainer: edits land in this repo)
# A real file already in $HOME is moved to <name>.bak first.
set -eu
cd "$(dirname "$0")"

mode="copy"
[ "${1:-}" = "-l" ] && mode="link"

for f in .profile .ashrc .tmux.conf .xinitrc .Xmodmap .local/bin/ramclean \
	.config/btop/btop.conf .config/btop/themes/faustzero1.theme; do
	dst="$HOME/$f"
	mkdir -p "$(dirname "$dst")"
	if [ -e "$dst" ] && [ ! -L "$dst" ]; then
		mv "$dst" "$dst.bak"
		printf 'backup  %s.bak\n' "$f"
	fi
	rm -f "$dst"
	if [ "$mode" = link ]; then
		ln -s "$PWD/$f" "$dst"
	else
		cp -p "$f" "$dst"
	fi
	printf '%-6s  %s\n' "$mode" "$f"
done
