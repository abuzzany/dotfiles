#!/usr/bin/env bash

yay -S --noconfirm zsh \
                   bat \
                   fzf \
                   eza \
                   neovim \
                   obsidian \
                   starship ttf-nerd-fonts-symbols-common \
                   docker docker-compose docker-buildx


# Validate if oh-my-zsh is installed, if not, install it
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  echo "oh-my-zsh not found. Installing oh-my-zsh..."
  sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
else
  echo "oh-my-zsh is already installed."
fi

