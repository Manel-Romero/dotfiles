#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
HOME_SRC="${DOTFILES_DIR}/home"
CONFIG_SRC="${DOTFILES_DIR}/config"
CONFIG_DST="${XDG_CONFIG_HOME:-${HOME}/.config}"
BACKUP_DIR="${HOME}/.dotfiles_backup/$(date +%Y%m%d_%H%M%S)"

MODE="install"
DRY_RUN=0
TARGETS=()

usage() {
    cat <<EOF
Usage: $(basename "$0") [OPTIONS] [TARGET...]

Symlink dotfiles from home/ -> \$HOME and config/ -> \$XDG_CONFIG_HOME.

Options:
  -u, --unlink     Remove symlinks managed by this repository
  -n, --dry-run    Show what would be done without making changes
  -h, --help       Show this help message

Examples:
  $(basename "$0")                    # Install everything
  $(basename "$0") niri nvim .zshrc   # Install specific targets
  $(basename "$0") -u waybar          # Unlink a specific target
EOF
}

log()  { printf '\033[1;34m==>\033[0m %s\n' "$*"; }
ok()   { printf '  \033[0;32m✓\033[0m %s\n' "$*"; }
warn() { printf '  \033[0;33m!\033[0m %s\n' "$*"; }

while [[ $# -gt 0 ]]; do
    case "$1" in
        -u|--unlink) MODE="unlink"; shift ;;
        -n|--dry-run) DRY_RUN=1; shift ;;
        -h|--help) usage; exit 0 ;;
        -*) echo "Unknown option: $1" >&2; usage; exit 1 ;;
        *) TARGETS+=("$1"); shift ;;
    esac
done

backup_existing() {
    local dst="$1"
    local rel="$2"
    local backup_path="${BACKUP_DIR}/${rel}"

    if [[ $DRY_RUN -eq 1 ]]; then
        warn "[dry-run] Would backup $dst -> $backup_path"
        return
    fi

    mkdir -p "$(dirname "$backup_path")"
    mv "$dst" "$backup_path"
    warn "Backed up $dst -> $backup_path"
}

process_file() {
    local src="$1"
    local dst="$2"
    local label="$3"

    if [[ "$MODE" == "install" ]]; then
        if [[ -L "$dst" ]] && [[ "$(readlink "$dst")" == "$src" ]]; then
            ok "$label (already linked)"
            return
        fi
        if [[ -e "$dst" || -L "$dst" ]]; then
            backup_existing "$dst" "$label"
        fi
        if [[ $DRY_RUN -eq 1 ]]; then
            ok "[dry-run] Would link $dst -> $src"
            return
        fi
        mkdir -p "$(dirname "$dst")"
        ln -sfn "$src" "$dst"
        ok "$label"
    else
        if [[ -L "$dst" ]] && [[ "$(readlink "$dst")" == "$src" ]]; then
            if [[ $DRY_RUN -eq 1 ]]; then
                ok "[dry-run] Would unlink $dst"
            else
                rm "$dst"
                ok "Unlinked $label"
            fi
        fi
    fi
}

process_tree() {
    local src_root="$1"
    local dst_root="$2"
    local path="$3"

    if [[ -d "$path" ]]; then
        while IFS= read -r -d '' file; do
            local rel="${file#"${src_root}/"}"
            process_file "$file" "${dst_root}/${rel}" "$rel"
        done < <(find "$path" \( -type f -o -type l \) -print0 | sort -z)
    elif [[ -e "$path" ]]; then
        local rel="${path#"${src_root}/"}"
        process_file "$path" "${dst_root}/${rel}" "$rel"
    fi
}

if [[ ${#TARGETS[@]} -eq 0 ]]; then
    log "${MODE^}: home -> ${HOME}"
    process_tree "$HOME_SRC" "$HOME" "$HOME_SRC"
    log "${MODE^}: config -> ${CONFIG_DST}"
    process_tree "$CONFIG_SRC" "$CONFIG_DST" "$CONFIG_SRC"
else
    for target in "${TARGETS[@]}"; do
        matched=0
        if [[ -e "${HOME_SRC}/${target}" ]]; then
            log "${MODE^}: home/${target}"
            process_tree "$HOME_SRC" "$HOME" "${HOME_SRC}/${target}"
            matched=1
        fi
        if [[ -e "${CONFIG_SRC}/${target}" ]]; then
            log "${MODE^}: config/${target}"
            process_tree "$CONFIG_SRC" "$CONFIG_DST" "${CONFIG_SRC}/${target}"
            matched=1
        fi
        if [[ $matched -eq 0 ]]; then
            warn "Target '$target' not found in home/ or config/, skipping."
        fi
    done
fi
