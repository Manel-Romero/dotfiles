# dotfiles

Personal configuration files managed as modular symlink packages (GNU Stow-compatible layout, with a zero-dependency installer).

## Structure

Each top-level directory is an independent package mirroring `$HOME`:

| Package | Contents |
|---|---|
| `bash` | `.bashrc`, `.bash_profile`, `.bash_logout`, `.inputrc` |
| `desktop` | `.config/mimeapps.list`, `.config/user-dirs.dirs` |
| `fontconfig` | `.config/fontconfig/conf.d/01-color-emoji.conf` |
| `foot` | `.config/foot/foot.ini` |
| `fuzzel` | `.config/fuzzel/fuzzel.ini` |
| `git` | `.gitconfig` |
| `gtk` | `.config/gtk-3.0/settings.ini`, `.config/gtk-4.0/settings.ini` |
| `mako` | `.config/mako/config` |
| `niri` | `.config/niri/` (`config.kdl` & helper scripts) |
| `nvim` | `.config/nvim/` (`init.lua`, `lazy-lock.json`, `lua/`) |
| `thefuck` | `.config/thefuck/` |
| `waybar` | `.config/waybar/` (`config.jsonc`, `style.css`) |
| `x11` | `.Xresources` |
| `zsh` | `.zshrc` |

## Installation

```bash
git clone git@github.com:Manel-Romero/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

Existing files in `$HOME` are automatically backed up to `~/.dotfiles_backup/<timestamp>/` before creating symlinks.

### Selective install / unlink

```bash
./install.sh zsh nvim niri   # Install only specific packages
./install.sh -n              # Dry-run
./install.sh -u waybar       # Unlink a package
```

Because each package mirrors `$HOME`, you can also use GNU Stow directly (`stow -t ~ zsh nvim`).
