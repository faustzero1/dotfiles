#!/bin/sh
# Install the dotfiles into $HOME.
#   ./install.sh      copy   (default: your own files, edit freely)
#   ./install.sh -l   link   (maintainer: edits land in this repo)
# A real file already in $HOME is moved to <name>.bak first,
# unless it is identical to the one in this repo.
set -eu
cd "$(dirname "$0")"

mode="copy"
[ "${1:-}" = "-l" ] && mode="link"

for f in .profile .ashrc .tmux.conf .xinitrc .Xmodmap .Xresources .local/bin/ramclean \
	.config/btop/btop.conf .config/btop/themes/faustzero1.theme \
	.config/kdeglobals .config/dolphinrc .config/qt6ct/qt6ct.conf \
	.local/share/color-schemes/FaustZero1.colors \
	.config/fastfetch/config.jsonc .config/fastfetch/ridge.txt \
	.config/nvim/init.lua \
	.local/share/wall/fz1-lockup-1920x1080.png; do
	dst="$HOME/$f"
	mkdir -p "$(dirname "$dst")"
	if [ -e "$dst" ] && [ ! -L "$dst" ] && ! cmp -s "$f" "$dst"; then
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

# Icons: breeze-fz1 is generated from the system Breeze Dark, not stored here.
if [ -d /usr/share/icons/breeze-dark/places ]; then
	sh scripts/breeze-fz1.sh
else
	printf 'skip    breeze-fz1 (needs: apk add breeze-icons)\n'
fi
