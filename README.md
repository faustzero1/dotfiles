# dotfiles

Personal dotfiles for my daily driver: **Alpine Linux** · busybox `ash` · [`st`](https://github.com/faustzero1/st) · `tmux`.

![st + tmux in daily use: vi, htop, git status and ls with the FaustZero.One palette](assets/work.png)

No systemd. No framework. No plugin manager. Just plain files and one symlink script.

![FaustZero.One palette](assets/palette.svg)

## Palette

Grey ridge, one red flank. **`#FF0011` is the only accent**, and it marks focus only:
cursor, prompt `$`, active tmux window, active pane. Everything else stays muted so it
is readable at 2 a.m. and in daylight.

| Role | Hex | Contrast vs bg |
|---|---|---|
| Background | `#0b0b0c` | — |
| Foreground | `#d0d0d0` | 12.8 : 1 |
| Accent | `#ff0011` | 4.9 : 1 |
| Dim / comments | `#66666c` | 3.3 : 1 |

The palette lives in `st`'s `config.h` as colours 0–15. `tmux` only references
`colour0`–`colour15`, so changing the terminal palette re-themes everything.

## What's inside

| File | Does |
|---|---|
| `.profile` | Login environment: PATH, XDG dirs; points `ash` to `.ashrc` via `$ENV` |
| `.ashrc` | Prompt (`host` dim · `path` bold · `$` red), aliases, `GPG_TTY` |
| `.tmux.conf` | Status bar, window list and pane borders in the palette |
| `.xinitrc` | X session: PipeWire, slstatus and dwm inside one D-Bus session |
| `.Xmodmap` | ThinkPad X13 only: Right Shift → Up (the physical Up key is broken) |
| `.config/btop/` | btop config + `faustzero1` theme: greyscale, red only when hot |
| `.local/bin/ramclean` | Drop page cache + `free -h`; from dmenu it opens itself in `st` |
| `install.sh` | Symlinks every file above into `$HOME`, backs up existing files to `.bak` |

## Install

```sh
    git clone https://github.com/faustzero1/dotfiles.git ~/dotfiles
    cd ~/dotfiles
    ./install.sh        # copy: your own files, safe to edit
    ./install.sh -l     # link: for hacking on the repo itself
```

Existing files are moved to `<name>.bak` first.
With `-l`, do not move or delete the repo: the links point into it.

### Wallpaper

move the wallpaper image file in assets directory folder to ```~/.local/share/wall/fz1-lockup-1920x1080.png``` 

> [!NOTE]
> `install.sh` moves any existing file to `<name>.bak` before linking.
> `.Xmodmap` is specific to my ThinkPad X13. On other machines, remove it
> from the list in `install.sh`.

Edit files inside `~/dotfiles`. The symlinks make every change live immediately.

## Requirements

- POSIX `sh` (tested on busybox `ash`, Alpine Linux)
- `tmux`
- [`faustzero1/st`](https://github.com/faustzero1/st) for the palette. Any other terminal works, it will just use its own colours.

---

<sub>Keep Moving Forward.</sub>
