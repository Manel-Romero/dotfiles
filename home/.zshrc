typeset -U path

[ -z "${XDG_CACHE_HOME:-}" ] && [ -r "$HOME/.profile" ] && . "$HOME/.profile"

mkdir -p "${XDG_STATE_HOME:-$HOME/.local/state}/zsh"
HISTFILE="${XDG_STATE_HOME:-$HOME/.local/state}/zsh/history"
HISTSIZE=10000
SAVEHIST=10000

export ZSH="${XDG_DATA_HOME:-$HOME/.local/share}/oh-my-zsh"
ZSH_THEME="agnoster"
plugins=(git)
zstyle ':omz:update' mode disabled
ZSH_DISABLE_COMPFIX="true"

source "$ZSH/oh-my-zsh.sh"

export GPG_TTY="${TTY:-}"

for f in "${XDG_CONFIG_HOME:-$HOME/.config}"/zsh/*.zsh(N); do
    source "$f"
done
