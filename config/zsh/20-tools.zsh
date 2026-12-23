# Interactive CLI tool integrations

command -v zoxide >/dev/null 2>&1 && eval "$(zoxide init zsh)"
command -v fzf >/dev/null 2>&1 && source <(fzf --zsh)

if command -v thefuck >/dev/null 2>&1; then
    fuck() {
        unfunction fuck
        eval "$(TF_SHELL=zsh thefuck --alias)"
        fuck "$@"
    }
fi
