dotfiles - Alpine Linux desktop
===============================
These are the dotfiles of my daily driver: Alpine Linux, busybox ash, dwm,
st, dmenu and tmux.

No systemd, no framework, no plugin manager. Plain files and one install
script.

![dwm with st windows: nvim, btop and a shell](assets/work.png)


Palette
-------
Near-black ground, warm greys, one red. Same colours as
<https://faustzero.one>.

![the 16 terminal colours](assets/palette.svg)

                                contrast on background
    background      #0a0a0a
    foreground      #e8e6e1     15.9 : 1
    red             #ff0011      5.0 : 1
    dim             #6b6761      3.5 : 1

Red marks focus: the cursor, the prompt $, the active dwm tag and window
border, the active tmux window and pane, the nvim mode block. btop uses it for
high load, fastfetch for its keys.

Where the colours live:
- st, dwm and dmenu: in the config.h of each repo
- tmux, the ash prompt and fastfetch: no palette of their own, they use the
  terminal colours of st
- btop and nvim: the background of st, their own neutral greys
- KDE apps: black ground, selected files in dark red (#660007)


Files
-----
Shell and X:

    .profile        login environment: PATH, XDG dirs, $ENV
    .ashrc          prompt, aliases, GPG_TTY
    .xinitrc        X session: PipeWire, slstatus, wallpaper, ssh-agent, dwm
    .Xmodmap        Right Shift becomes Up (X13 only, broken Up key)
    .Xresources     DPI and font rendering (X13 only, 13.3" 1080p)
    .tmux.conf      status bar, pane borders, copy to the X clipboard

Programs, in .config:

    btop/           config and the faustzero1 theme
    fastfetch/      config and the ridge logo in ASCII
    nvim/init.lua   colours and a statusline, no plugins
    kdeglobals      colours and icons for KDE apps
    qt6ct/          style, font and icons for Qt apps
    dolphinrc       Dolphin settings

The rest:

    .local/bin/ramclean             drop the page cache, then free -h
    .local/share/color-schemes/     the KDE colour scheme
    .local/share/wall/              the wallpaper
    scripts/breeze-fz1.sh           builds breeze-fz1: Breeze Dark icons with
                                    dark red folders
    etc/                            TrackPoint settings (X13 only)


Requirements
------------
- a POSIX sh, tested with busybox ash
- [dwm](https://github.com/faustzero1/dwm),
  [st](https://github.com/faustzero1/st),
  [dmenu](https://github.com/faustzero1/dmenu) and
  [slstatus](https://github.com/faustzero1/slstatus)
- tmux, neovim, btop, fastfetch, feh and xclip
- PipeWire and WirePlumber, for sound
- JetBrains Mono
- qt6ct and breeze-icons, for the Qt and KDE theme

.xinitrc also starts url-bridge, which is not in this repo. Remove that line
if you do not have it.


Installation
------------
    git clone https://github.com/faustzero1/dotfiles.git ~/dotfiles
    cd ~/dotfiles
    ./install.sh

This copies the files into your home directory. To link them instead, so that
edits land in the repo:

    ./install.sh -l

With -l, do not move or delete the repo and edit the files there: busybox cp
replaces a link in your home directory with a plain file.

A file that is already there and differs is moved to `<name>.bak` first. Once
you no longer need these backups, delete them with:

    ./install.sh -c

This removes the .bak files of the files listed in install.sh, nothing else.

.Xmodmap and .Xresources are made for my ThinkPad X13. On another machine,
remove them from the list in install.sh first.


TrackPoint
----------
install.sh never asks for root and does not touch etc/. These files only fit
the Elantech TrackPoint of the X13. To use them, copy them by hand and restart
X:

    doas mkdir -p /etc/X11/xorg.conf.d /etc/libinput
    doas cp etc/X11/xorg.conf.d/40-trackpoint.conf /etc/X11/xorg.conf.d/
    doas cp etc/libinput/local-overrides.quirks /etc/libinput/


License
-------
GNU AGPL version 3, see LICENSE.
