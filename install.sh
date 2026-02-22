#!/bin/bash
# Symlinks ghostty config files to ~/.config/ghostty

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
GHOSTTY_DIR="$HOME/.config/ghostty"

mkdir -p "$GHOSTTY_DIR"

# Back up existing config if it's not already a symlink
for file in config icon.png; do
    if [ -e "$GHOSTTY_DIR/$file" ] && [ ! -L "$GHOSTTY_DIR/$file" ]; then
        echo "Backing up existing $file to $file.bak"
        mv "$GHOSTTY_DIR/$file" "$GHOSTTY_DIR/$file.bak"
    fi
    ln -sf "$SCRIPT_DIR/$file" "$GHOSTTY_DIR/$file"
    echo "Linked $file"
done

echo "Done! Restart Ghostty to apply changes."
