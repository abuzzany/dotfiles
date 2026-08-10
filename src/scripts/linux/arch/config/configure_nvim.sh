#! /bin/zsh

echo "Configuring Neovim..."
mkdir -p ~/.config/nvim
cp -f ../../.config/nvim ~/.config/nvim
nvim +PlugInstall +qall
echo "Neovim configured successfully"