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
| `.profile` | Login environment; points `ash` to `.ashrc` via `$ENV` |
| `.ashrc` | Prompt (`host` dim · `path` bold · `$` red) and `ls` colours |
| `.tmux.conf` | Status bar, window list and pane borders in the palette |
| `.xinitrc` | X session startup |
| `install.sh` | Symlinks every file above into `$HOME` |

## Install

```sh
git clone https://github.com/faustzero1/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

> [!WARNING]
> `install.sh` uses `ln -sf` and **overwrites** existing files in `$HOME`.
> Back up your own `.profile`, `.ashrc`, `.tmux.conf` and `.xinitrc` first.

Edit files inside `~/dotfiles`. The symlinks make every change live immediately.

## Requirements

- POSIX `sh` (tested on busybox `ash`, Alpine Linux)
- `tmux`
- [`faustzero1/st`](https://github.com/faustzero1/st) for the palette. Any other terminal works, it will just use its own colours.

---

<sub>Keep Moving Forward.</sub>
