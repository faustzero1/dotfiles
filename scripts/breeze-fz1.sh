#!/bin/sh
# breeze-fz1: Breeze Dark with folder icons baked in FaustZero1 dark red (#660007).
# The color is written into the SVG itself, so Dolphin's folder previews
# (drawn from the raw SVG) match the folders Dolphin recolors.
set -eu

src=${1:-/usr/share/icons/breeze-dark}
dst="$HOME/.local/share/icons/breeze-fz1"
red=660007

[ -d "$src/places" ] || { echo "breeze-dark places not found in $src" >&2; exit 1; }

rm -rf "$dst"
mkdir -p "$dst"
cp -RL "$src/places" "$dst/" 2>/dev/null || echo "note: skipped broken symlinks in $src/places" >&2
# Folder previews use the inode-directory mimetype icon, not places/folder.
for f in "$src"/mimetypes/*/inode-directory*.svg; do
	[ -e "$f" ] || continue
	d="$dst/mimetypes/$(basename "$(dirname "$f")")"
	mkdir -p "$d"
	cp -L "$f" "$d/"
done

find "$dst" -name '*.svg' -exec sed -i -e "s/#3daee9/#$red/g" -e "s/#3DAEE9/#$red/g" {} +

sed -e 's/^Name=.*/Name=Breeze FZ1/' \
    -e 's/^Inherits=.*/Inherits=breeze-dark,hicolor/' \
    "$src/index.theme" > "$dst/index.theme"

rm -f "$HOME/.cache/icon-cache.kcache"
echo "breeze-fz1 built in $dst"
