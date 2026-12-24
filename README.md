# dotfiles

Personal dotfiles for my daily driver: **Alpine Linux** · busybox `ash` · `dwm` · [`st`](https://github.com/faustzero1/st) · `tmux`.

![dwm with st windows in daily use: nvim, btop and a shell in the FaustZero.One palette](assets/work.png)

No systemd. No framework. No plugin manager. Just plain files and one install script.

![fastfetch with the FaustZero.One ridge logo: Alpine Linux, dwm, OpenRC, st](assets/fetch.png)

![FaustZero.One palette](assets/palette.svg)

## Palette

Grey ridge, one red flank. **`#FF0011` is the only accent.** On the desktop it marks
focus: cursor, prompt `$`, active pane. The thing you are on is a solid red block with
black text: active tmux window, nvim mode, current search match, selected btop row.
In code it also marks keywords. Everything else is warm grey or tan, so it is readable
at 2 a.m. and in daylight.

| Role | Hex | Contrast vs bg |
|---|---|---|
| Background | `#000000` | — |
| Foreground | `#d0d0d0` | 13.6 : 1 |
| Accent | `#ff0011` | 5.3 : 1 |
| Strings, numbers | `#ccb490` | 10.5 : 1 |
| Types | `#9c9c90` | 7.6 : 1 |
| Comments | `#706c64` | 4.0 : 1 |
| Punctuation, line numbers | `#606060` | 3.3 : 1 |
| Terminal dim | `#66666c` | 3.7 : 1 |

The palette lives in `st`'s `config.h` as colours 0–15. `tmux` references
`colour0`–`colour15` plus black text on the active window, so changing the terminal
palette re-themes it. nvim, btop and fastfetch set their own hex colours.

KDE/Qt apps (Dolphin) use the same ground and text. Selection is a dark red tint,
`#660007` (11.5 : 1 under `#eeeeee` text), so a block of selected files does not
flood the screen with the accent.

## What's inside

| File | Does |
|---|---|
| `.profile` | Login environment: PATH, XDG dirs; points `ash` to `.ashrc` via `$ENV` |
| `.ashrc` | Prompt (`host` dim · `path` bold · `$` red), aliases, `GPG_TTY` |
| `.tmux.conf` | Status bar, window list and pane borders in the palette; mouse copy goes to the X clipboard |
| `.xinitrc` | X session: PipeWire, slstatus, wallpaper, ssh-agent and dwm inside one D-Bus session |
| `.Xmodmap` | ThinkPad X13 only: Right Shift → Up (the physical Up key is broken) |
| `.Xresources` | ThinkPad X13 only: `Xft.dpi` for the 13.3" 1080p panel |
| `.config/btop/` | btop config + `faustzero1` theme: warm greys, red when hot, red block on the selected row |
| `.config/fastfetch/` | fastfetch config + `ridge.txt`: the FaustZero.One ridge as an ASCII logo, red keys |
| `.config/nvim/init.lua` | Neovim: void background, red mode block, red keywords, tan literals, no plugins |
| `.config/kdeglobals` | KDE apps: FaustZero1 colours + `breeze-fz1` icons |
| `.config/qt6ct/qt6ct.conf` | Qt apps: Fusion style, JetBrains Mono, `breeze-fz1` icons |
| `.config/dolphinrc` | Dolphin settings |
| `.local/share/color-schemes/FaustZero1.colors` | The KDE colour scheme `kdeglobals` is built from |
| `scripts/breeze-fz1.sh` | Builds `breeze-fz1`: Breeze Dark with folders baked in `#660007`, so folder previews match |
| `.local/bin/ramclean` | Drop page cache + `free -h`; from dmenu it opens itself in `st` |
| `.local/share/wall/` | The FaustZero.One lockup wallpaper: the ridge in halftone dots, set by `feh` in `.xinitrc` |
| `etc/X11/xorg.conf.d/40-trackpoint.conf` | ThinkPad X13 only: TrackPoint accel (adaptive, `0.1`) + middle-button scroll |
| `etc/libinput/local-overrides.quirks` | ThinkPad X13 only: Elantech TrackPoint range ×1.75 (this stick has no sysfs knobs) |
| `install.sh` | Copies or links every file above into `$HOME`, then builds `breeze-fz1` |

## Install

```sh
git clone https://github.com/faustzero1/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh        # copy: your own files, safe to edit
./install.sh -l     # link: for hacking on the repo itself
```

Existing files are moved to `<name>.bak` first.
With `-l`, do not move or delete the repo: the links point into it.

> [!NOTE]
> `.Xmodmap` and `.Xresources` are specific to my ThinkPad X13. On other
> machines, remove them from the list in `install.sh`.

### System files (ThinkPad X13 only)

`install.sh` never asks for root and never touches `etc/`. These files go to
`/etc` and only fit the X13's Elantech TrackPoint, so copy them by hand if you
want them:

```sh
doas cp etc/X11/xorg.conf.d/40-trackpoint.conf /etc/X11/xorg.conf.d/
doas mkdir -p /etc/libinput
doas cp etc/libinput/local-overrides.quirks /etc/libinput/
```

Restart X afterwards.

## Requirements

- POSIX `sh` (tested on busybox `ash`, Alpine Linux)
- `tmux`, `xclip`, `feh`, `fastfetch`, `neovim`
- [`faustzero1/st`](https://github.com/faustzero1/st) for the palette. Any other terminal works, it will just use its own colours.
- For the Qt/KDE theme: `qt6ct`, `breeze-icons`, JetBrains Mono

---

<sub>Keep Moving Forward.</sub>
