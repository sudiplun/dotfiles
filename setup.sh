#!/usr/bin/env bash
#
# setup.sh — Interactive dotfiles installer.
#
# Symlinks:
#   1) bash/.bashrc -> ~/.bashrc
#   2) hypr         -> ${XDG_CONFIG_HOME:-$HOME/.config}/hypr
#   3) nvim         -> ${XDG_CONFIG_HOME:-$HOME/.config}/nvim
#   4) tmux         -> ${XDG_CONFIG_HOME:-$HOME/.config}/tmux
# Usage: ./setup.sh [selection ...]
#   selection = "all" or one or more numbers (comma/space separated, e.g. 1,2,3).
#   If omitted, the script prompts interactively.

set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"

# option number -> (label, setup function)
declare -A LABELS=(
    [1]="bash      : bash/.bashrc -> ~/.bashrc"
    [2]="hypr      : hypr -> $CONFIG_DIR/hypr"
    [3]="nvim      : nvim -> $CONFIG_DIR/nvim"
    [4]="tmux      : tmux -> $CONFIG_DIR/tmux"
)
declare -A SETUPS=(
    [1]=setup_bash
    [2]=setup_hypr
    [3]=setup_nvim
    [4]=setup_tmux
)

# Back up an existing destination if it is not already the symlink we want.
# Unique backup names use nanoseconds plus a counter to avoid collisions.
backup_if_needed() {
    local dst="$1" src="$2"

    if [[ -e "$dst" || -L "$dst" ]]; then
        # Compare resolved real paths so a correct existing symlink is skipped.
        if [[ -L "$dst" ]] && [[ -n "$(realpath -- "$dst" 2>/dev/null)" ]] \
                && [[ "$(realpath -- "$dst")" == "$(realpath -- "$src")" ]]; then
            echo "  skip: $dst already points to $src"
            return 0
        fi

        local ts counter
        ts="$(date +%Y%m%d%H%M%S.%N)"
        counter=1
        while [[ -e "${dst}.bak.${ts}" || -L "${dst}.bak.${ts}" ]]; do
            ts="${ts}.${counter}"
            counter=$((counter + 1))
        done
        mv -- "$dst" "${dst}.bak.${ts}"
        echo "  backed up existing $dst -> ${dst}.bak.${ts}"
    fi
}

link_target() {
    local src="$1" dst="$2"

    if [[ ! -e "$src" && ! -L "$src" ]]; then
        echo "error: source does not exist: $src" >&2
        return 1
    fi

    mkdir -p "$(dirname -- "$dst")"
    backup_if_needed "$dst" "$src"
    ln -sfn -- "$src" "$dst"
    echo "  linked $dst -> $src"
}

setup_bash()   { link_target "$DOTFILES_DIR/bash/.bashrc"   "$HOME/.bashrc"; }
setup_hypr()   { link_target "$DOTFILES_DIR/hypr"           "$CONFIG_DIR/hypr"; }
setup_nvim()   { link_target "$DOTFILES_DIR/nvim"           "$CONFIG_DIR/nvim"; }
setup_tmux()   { link_target "$DOTFILES_DIR/tmux"           "$CONFIG_DIR/tmux"; }
print_menu() {
    echo
    echo "Dotfiles setup — choose what to install:"
    echo "  all  : everything"
    echo "  1..4 : individual packages (comma or space separated, e.g. 1,2,3)"
    echo
    for i in 1 2 3 4; do
        echo "  $i) ${LABELS[$i]}"
    done
    echo
}

parse_selection() {
    local raw="$1"
    raw="$(echo "$raw" | tr ',' ' ' | tr '[:upper:]' '[:lower:]' | xargs)"

    if [[ "$raw" == "all" ]]; then
        echo "1 2 3 4"
        return
    fi

    local out="" token
    for token in $raw; do
        if ! [[ "$token" =~ ^[1-4]$ ]]; then
            echo "error: invalid option '$token' (use 1-4 or 'all')" >&2
            return 1
        fi
        if [[ " $out " != *" $token "* ]]; then
            out="$out $token"
        fi
    done
    out="$(echo "$out" | xargs)"
    echo "$out"
}

main() {
    local selection=""

    # Accept selection as an optional argument; otherwise prompt.
    if [[ $# -ge 1 ]]; then
        selection="$*"
    else
        print_menu
        read -rp "Selection [all]: " selection
        selection="${selection:-all}"
    fi

    local choices
    choices="$(parse_selection "$selection")" || exit 1

    if [[ -z "$choices" ]]; then
        echo "error: nothing selected" >&2
        exit 1
    fi

    mkdir -p -- "$CONFIG_DIR"

    echo
    local c
    for c in $choices; do
        echo "==> ${LABELS[$c]}"
        "${SETUPS[$c]}"
    done
    echo
    echo "Done. Restart your shell / reload Hyprland / Nvim / Tmux to pick up changes."
}

main "$@"
