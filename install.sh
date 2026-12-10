#!/bin/sh
for f in .profile .ashrc .tmux.conf .xinitrc; do
	ln -sf "$PWD/$f" "$HOME/$f"
done
