#!/usr/bin/env bash

# Install yay
if ! command -v yay &> /dev/null; then
    echo "yay not found. Installing yay..."
    git clone https://aur.archlinux.org/yay.git
    cd yay
    makepkg -si --noconfirm
    cd ..
    rm -rf yay
    echo "yay installed"
else
    echo "yay is already installed."
fi

echo "yay version: $(yay -Vy)"
