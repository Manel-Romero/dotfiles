typeset -U path

[ -z "${XDG_CACHE_HOME:-}" ] && [ -r "$HOME/.profile" ] && . "$HOME/.profile"

export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="agnoster"
plugins=(git)
zstyle ':omz:update' mode disabled
ZSH_DISABLE_COMPFIX="true"

source "$ZSH/oh-my-zsh.sh"

export GPG_TTY="${TTY:-}"

for f in "${XDG_CONFIG_HOME:-$HOME/.config}"/zsh/*.zsh(N); do
    source "$f"
done
