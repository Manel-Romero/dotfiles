#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="${HOME}"
BACKUP_DIR="${HOME}/.dotfiles_backup/$(date +%Y%m%d_%H%M%S)"

MODE="install"
DRY_RUN=0
PACKAGES=()

usage() {
    cat <<EOF
Usage: $(basename "$0") [OPTIONS] [PACKAGE...]

Symlink dotfiles packages from ${DOTFILES_DIR} into ${TARGET_DIR}.
Compatible with GNU Stow package layout.

Options:
  -u, --unlink     Remove symlinks managed by this repository
  -n, --dry-run    Show what would be done without making changes
  -h, --help       Show this help message

Examples:
  $(basename "$0")                 # Install all packages
  $(basename "$0") zsh nvim niri   # Install specific packages
  $(basename "$0") -u waybar       # Unlink a specific package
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
        *) PACKAGES+=("$1"); shift ;;
    esac
done

# Discover all top-level package directories if none were specified.
if [[ ${#PACKAGES[@]} -eq 0 ]]; then
    while IFS= read -r -d '' dir; do
        name="$(basename "$dir")"
        [[ "$name" == .* ]] && continue
        PACKAGES+=("$name")
    done < <(find "$DOTFILES_DIR" -mindepth 1 -maxdepth 1 -type d -print0 | sort -z)
fi

backup_existing() {
    local target="$1"
    local rel="$2"
    local backup_path="${BACKUP_DIR}/${rel}"

    if [[ $DRY_RUN -eq 1 ]]; then
        warn "[dry-run] Would backup existing $target -> $backup_path"
        return
    fi

    mkdir -p "$(dirname "$backup_path")"
    mv "$target" "$backup_path"
    warn "Backed up $target -> $backup_path"
}

link_file() {
    local src="$1"
    local rel="$2"
    local dst="${TARGET_DIR}/${rel}"

    if [[ -L "$dst" ]] && [[ "$(readlink "$dst")" == "$src" ]]; then
        ok "$rel (already linked)"
        return
    fi

    if [[ -e "$dst" || -L "$dst" ]]; then
        backup_existing "$dst" "$rel"
    fi

    if [[ $DRY_RUN -eq 1 ]]; then
        ok "[dry-run] Would link $dst -> $src"
        return
    fi

    mkdir -p "$(dirname "$dst")"
    ln -sfn "$src" "$dst"
    ok "$rel -> $src"
}

unlink_file() {
    local src="$1"
    local rel="$2"
    local dst="${TARGET_DIR}/${rel}"

    if [[ -L "$dst" ]] && [[ "$(readlink "$dst")" == "$src" ]]; then
        if [[ $DRY_RUN -eq 1 ]]; then
            ok "[dry-run] Would unlink $dst"
        else
            rm "$dst"
            ok "Unlinked $rel"
        fi
    fi
}

for pkg in "${PACKAGES[@]}"; do
    pkg_dir="${DOTFILES_DIR}/${pkg}"
    if [[ ! -d "$pkg_dir" ]]; then
        warn "Package '$pkg' not found, skipping."
        continue
    fi

    log "${MODE^}: $pkg"
    while IFS= read -r -d '' src; do
        rel="${src#"${pkg_dir}/"}"
        if [[ "$MODE" == "install" ]]; then
            link_file "$src" "$rel"
        else
            unlink_file "$src" "$rel"
        fi
    done < <(find "$pkg_dir" \( -type f -o -type l \) -print0 | sort -z)
done
