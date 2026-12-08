# dotfiles

Personal macOS configuration, managed with symlinks.

## Contents

| Path | Description | Linked to |
| --- | --- | --- |
| `.zshrc` | Zsh config | `~/.zshrc` |
| `.gitconfig` | Git config | `~/.gitconfig` |
| `.tmux.conf` | tmux config (plugins via Homebrew `tpm`) | `~/.tmux.conf` |
| `nvim/` | Neovim config (lazy.nvim, LSP, Telescope, Treesitter, Harpoon, Catppuccin) | `~/.config/nvim` |
| `ghostty/` | Ghostty terminal config and icon | `~/.config/ghostty` |
| `yazi/` | Yazi file manager keymap, theme and plugins | `~/.config/yazi` |
| `aerospace/` | AeroSpace tiling window manager | `~/.config/aerospace` |
| `rex/` | Rex terminal config (`init.lua` key bindings) | `~/.config/rex` |
| `bin/fgfs` | `fgfs` wrapper for the macOS FlightGear app (for ArduPilot SITL) | `~/.local/bin/fgfs` |
| `mavproxy/` | MAVProxy graph definitions | `~/.mavproxy/mavgraphs.xml` |
| `Brewfile` | Homebrew formulae and casks | — |

## Setup

```sh
git clone https://github.com/be-ska/dotfiles.git
cd dotfiles

# Install packages
brew bundle --file=Brewfile

# Create symlinks
./create_symlink.sh
```

`create_symlink.sh` is idempotent: links that already point to the repo are
skipped, and any existing file at a target is moved to `<target>.bak` (or a
timestamped backup if one already exists). It also creates convenience
shortcuts in `~` (`~/gdrive`, `~/icloud`, ...) pointing to cloud storage
folders, skipping any that already exist.

## Adding a new config

1. Move the file or directory into this repo.
2. Add a `"source:target"` entry to the `SYMLINKS` array in `create_symlink.sh`.
3. Run `./create_symlink.sh`.

To update the Brewfile after installing something new:

```sh
brew bundle dump --file=Brewfile --force
```
