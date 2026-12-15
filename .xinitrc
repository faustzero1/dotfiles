#!/bin/sh
# ~/.xinitrc: X session startup (run with: startx).

# Login environment (PATH, XDG dirs, ...).
[ -r "$HOME/.profile" ] && . "$HOME/.profile"

export QT_QPA_PLATFORMTHEME=qt6ct

# DPI and other X resources.
[ -r "$HOME/.Xresources" ] && xrdb -merge "$HOME/.Xresources"

# Whole desktop inside one D-Bus session.
exec dbus-run-session sh -c '
	/usr/bin/pipewire &
	/usr/bin/pipewire-pulse &
	/usr/bin/wireplumber &
	slstatus &
	url-bridge &

	# Key remap (see .Xmodmap). Delayed on purpose: run too early,
	# it gets overwritten when X loads the default keymap.
	[ -r "$HOME/.Xmodmap" ] && (sleep 2; xmodmap "$HOME/.Xmodmap") &

	# Wallpaper
	feh --no-fehbg --bg-center ~/.local/share/wall/fz1-lockup-1920x1080.png &
	
	# X access for my own user. distrobox boxes keep the hostname they
	# were created with, so they read a stale cookie from ~/.Xauthority.
	xhost +si:localuser:$USER >/dev/null
	
	# Start ssh agent + dwm at the same time (ssh-agent would die with dwm after log out of X)
	exec ssh-agent dwm
'
