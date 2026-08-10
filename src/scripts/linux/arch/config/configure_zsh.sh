#! /bin/zsh

# Configure zsh
echo "Configuring Zsh..."
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cp -f "$SCRIPT_DIR/.zshrc" ~/.zshrc
source ~/.zshrc
echo "Zsh configured successfully"