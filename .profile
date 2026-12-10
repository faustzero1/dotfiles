export GTK_USE_PORTAL=1
#export XDG_CURRENT_DESKTOP=KDE

export PATH="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:$HOME/.local/bin"
export PATH="$HOME/.local/bin:$PATH"
export GPG_TTY="$(tty)"
export ENV="$HOME/.ashrc"

export XDG_RUNTIME_DIR="/run/user/$(id -u)"

alias gotop='TERM=xterm-256color gotop'

alias distrobox-old='XDG_RUNTIME_DIR=/tmp/1000-runtime-dir distrobox'
alias ig-dlp='yt-dlp --cookies-from-browser firefox'
alias ytt='yt-dlp --cookies-from-browser firefox --write-auto-sub --skip-download --sub-lang en'


export XDG_DATA_DIRS="$HOME/.local/share/flatpak/exports/share:/var/lib/flatpak/exports/share:/usr/local/share:/usr/share"
export APPIMAGE_EXTRACT_AND_RUN=1


# Runtime directory for PipeWire and other per-user services.
#if [ -z "${XDG_RUNTIME_DIR:-}" ]; then
	#export XDG_RUNTIME_DIR="/tmp/runtime-$(id -u)"
#fi

if [ ! -d "$XDG_RUNTIME_DIR" ]; then
	mkdir -m 0700 "$XDG_RUNTIME_DIR" || {
		printf '%s\n' "Failed to create XDG_RUNTIME_DIR" >&2
		return 1 2>/dev/null || exit 1
	}
fi

if [ ! -d /tmp/1000-runtime-dir ]; then
    mkdir -m 700 /tmp/1000-runtime-dir
fi


# Added by Antigravity CLI installer
export PATH="/home/fz1/.local/bin:$PATH"

# Bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
