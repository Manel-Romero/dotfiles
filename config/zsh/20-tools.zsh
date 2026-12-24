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

if command -v ssh-agent >/dev/null 2>&1; then
    _ssh_sock="${XDG_RUNTIME_DIR:-/tmp/ssh-$UID}/ssh-agent.sock"
    if [[ -z "${SSH_AUTH_SOCK:-}" ]]; then
        export SSH_AUTH_SOCK="$_ssh_sock"
    fi
    if [[ "$SSH_AUTH_SOCK" == "$_ssh_sock" ]]; then
        ssh-add -l >/dev/null 2>&1
        if [[ $? -eq 2 ]]; then
            rm -f "$_ssh_sock"
            mkdir -p -m 700 "${_ssh_sock:h}"
            ssh-agent -a "$_ssh_sock" >/dev/null 2>&1
        fi
    fi
    unset _ssh_sock
fi
