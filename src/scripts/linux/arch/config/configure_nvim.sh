#! /bin/zsh

echo "Configuring Neovim..."
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
NVIM_SRC="$(cd "$SCRIPT_DIR/../../../../config/nvim" && pwd)"

mkdir -p ~/.config
rm -rf ~/.config/nvim
cp -rf "$NVIM_SRC" ~/.config/nvim

nvim --headless "+Lazy! sync" +qa
echo "Neovim configured successfully"
