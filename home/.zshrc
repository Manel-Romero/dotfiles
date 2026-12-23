export ZSH="$HOME/.oh-my-zsh"
: ${LANG:=C.UTF-8}
if [[ "$LANG" == "C.UTF-8" ]]; then
    export LANG=C.UTF-8
    export LC_ALL=C.UTF-8
fi

ZSH_THEME="agnoster"

plugins=(git)

zstyle ':omz:update' mode disabled
ZSH_DISABLE_COMPFIX="true"

source $ZSH/oh-my-zsh.sh

# UPV
prompt_distrobox() {
    if [ -n "$CONTAINER_ID" ]; then
        prompt_segment 202 white " "
    fi
}

build_prompt() {
    RETVAL=$?
    prompt_status
    prompt_distrobox
    prompt_virtualenv
    prompt_context
    prompt_dir
    prompt_git
    prompt_bzr
    prompt_hg
    prompt_end
}

# CUSTOM
[ -z "${XDG_CACHE_HOME:-}" ] && [ -r "$HOME/.profile" ] && . "$HOME/.profile"

export XCURSOR_THEME="simple-minimal-right-angle"
export XCURSOR_SIZE="72"

alias clear='printf "\e[H\e[2J\e[3J"'
alias ssh='TERM=xterm-256color ssh'

export GOPATH="${XDG_DATA_HOME:-$HOME/.local/share}/go"
export PATH="$HOME/.local/bin:$PATH:$GOPATH/bin"

export ANDROID_HOME=$HOME/.android/sdk
export PATH=$PATH:$ANDROID_HOME/cmdline-tools/latest/bin
export PATH=$PATH:$ANDROID_HOME/platform-tools

if command -v zoxide >/dev/null 2>&1; then
    eval "$(zoxide init zsh)"
fi

if [ -z "$CONTAINER_ID" ]; then
    if command -v fzf >/dev/null 2>&1; then
        source <(fzf --zsh)
    fi
    if command -v thefuck >/dev/null 2>&1; then
        fuck() {
            unfunction fuck
            eval "$(TF_SHELL=zsh thefuck --alias)"
            fuck "$@"
        }
    fi
fi
export GPG_TTY=$TTY
export PATH="$HOME/.cargo/bin:$PATH"
export EDITOR=nvim
export VISUAL=nvim
export PAGER=less

for f in "${XDG_CONFIG_HOME:-$HOME/.config}"/zsh/*.zsh(N); do
    source "$f"
done
