#!/bin/sh

# Load user environment.
[ -r "$HOME/.profile" ] && . "$HOME/.profile"


export QT_QPA_PLATFORMTHEME=qt6ct
export XDG_DATA_DIRS="${XDG_DATA_DIRS:-/usr/local/share:/usr/share}"


# Fix dpi
xrdb -merge ~/.Xresources

# Start the complete desktop inside one D-Bus session.
exec dbus-run-session sh -c '
	/usr/bin/pipewire &
	/usr/bin/pipewire-pulse &
	/usr/bin/wireplumber &
	slstatus &
	url-bridge &
	(sleep 2; xmodmap "$HOME/.Xmodmap") &

	exec dwm
'
