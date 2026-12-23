#!/usr/bin/env bash
set -euo pipefail

# Symlink the Arch config files from this repo into ~/.config

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_DIR="$(cd "$SCRIPT_DIR/../../../os/linux/arch/config" && pwd)"
TARGET_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"

# Paths relative to both SOURCE_DIR and TARGET_DIR
FILES=(
    "hypr/hyprland.lua"
    "noctalia/config.toml"
)

for file in "${FILES[@]}"; do
    source="$SOURCE_DIR/$file"
    target="$TARGET_DIR/$file"

    if [ ! -e "$source" ]; then
        printf "${RED}%s not found in the repo${NC}\n" "$file" >&2
        continue
    fi

    if [ "$(readlink "$target" 2>/dev/null)" = "$source" ]; then
        printf "${YELLOW}%s already linked${NC}\n" "$file"
        continue
    fi

    mkdir -p "$(dirname "$target")"

    # Keep whatever is already there
    if [ -e "$target" ] || [ -L "$target" ]; then
        mv "$target" "$target.bak"
        printf "${YELLOW}Existing %s moved to %s.bak${NC}\n" "$file" "$file"
    fi

    ln -s "$source" "$target"
    printf "${GREEN}%s linked${NC}\n" "$file"
done
