# Session environment

export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"

# User paths
export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$PATH"

# Caches under XDG_CACHE_HOME
export npm_config_cache="$XDG_CACHE_HOME/npm"
export UV_CACHE_DIR="$XDG_CACHE_HOME/uv"
export PIP_CACHE_DIR="$XDG_CACHE_HOME/pip"
export PUPPETEER_CACHE_DIR="$XDG_CACHE_HOME/puppeteer"
export GOMODCACHE="$XDG_CACHE_HOME/go/mod"

export CARGO_TARGET_DIR="$HOME/Scratch/cargo-target"
export QT_QPA_PLATFORMTHEME="qt6ct"
export TERMINAL="foot"
export EDITOR="nvim"
export VISUAL="nvim"
export PAGER="less"
