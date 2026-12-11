# ~/.profile: login environment.
# Read once at login and again by .xinitrc. Everything exported here
# is inherited by X, dwm, st and every shell started from them.

# --- PATH -------------------------------------------------------------
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$HOME/.local/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
[ -r "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

# --- Shell ------------------------------------------------------------
# Every interactive ash (st, tmux) reads this file for aliases + prompt.
export ENV="$HOME/.ashrc"

# --- Desktop / XDG ----------------------------------------------------
export GTK_USE_PORTAL=1
export APPIMAGE_EXTRACT_AND_RUN=1
export XDG_DATA_DIRS="$HOME/.local/share/flatpak/exports/share:/var/lib/flatpak/exports/share:/usr/local/share:/usr/share"

# Runtime dir for PipeWire and other per-user services.
XDG_RUNTIME_DIR="/run/user/$(id -u)"
export XDG_RUNTIME_DIR
if [ ! -d "$XDG_RUNTIME_DIR" ]; then
	mkdir -m 0700 "$XDG_RUNTIME_DIR" || {
		printf '%s\n' "Failed to create XDG_RUNTIME_DIR" >&2
		return 1 2>/dev/null || exit 1
	}
fi

# Separate runtime dir used by the distrobox-old alias.
[ -d "/tmp/$(id -u)-runtime-dir" ] || mkdir -m 0700 "/tmp/$(id -u)-runtime-dir"
