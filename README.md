# dotfiles

Personal configuration files with a minimal `home/` + `config/` layout and zero-dependency symlink installer.

## Structure

```text
dotfiles/
├── config/          # Linked to $XDG_CONFIG_HOME (~/.config)
│   ├── fontconfig/
│   ├── foot/
│   ├── fuzzel/
│   ├── gtk-3.0/
│   ├── gtk-4.0/
│   ├── mako/
│   ├── niri/
│   ├── nvim/
│   ├── waybar/
│   └── mimeapps.list
├── home/            # Linked to $HOME (~)
│   ├── Wallpapers/
│   ├── .Xresources
│   ├── .gitconfig
│   └── .zshrc
└── install.sh
```

## Installation

```bash
git clone git@github.com:Manel-Romero/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

Existing files are automatically backed up to `~/.dotfiles_backup/<timestamp>/` before creating symlinks.

### Selective install / unlink

```bash
./install.sh niri nvim .zshrc   # Install specific targets
./install.sh -n                 # Dry-run
./install.sh -u waybar          # Unlink a target
```
