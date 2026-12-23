

       _____        _    __ _ _           
      |  __ \      | |  / _(_) |          
      | |  | | ___ | |_| |_ _| | ___  ___ 
      | |  | |/ _ \| __|  _| | |/ _ \/ __|
      | |__| | (_) | |_| | | | |  __/\__ \
      |_____/ \___/ \__|_| |_|_|\___||___/ By Angel Buzany
                                     

# Dotfiles

This repository contains my dotfiles and scripts to set up a new development environment on macOS or Arch Linux.

## Overview

This project includes configuration files and setup scripts for:

- Zsh shell with Oh My Zsh
- Homebrew package manager
- Various command-line tools and applications
- Terminal customization with Powerlevel10k
- Vim configuration
- Python environment setup
- Hyprland and Noctalia shell configuration (Arch Linux)

## Prerequisites

- MacOS or Linux(only ArchLinux supported so far)
- Git
- Rust and Cargo (for running the main setup script)

### Installing Rust and Cargo

If you don't have Rust and Cargo installed, follow these steps:

1. Open Terminal.

2. Install Rust and Cargo using rustup by running the following command:
   ```
   curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
   ```

3. Follow the on-screen instructions. When prompted, choose the default installation (option 1).

4. After installation, add Rust to your system PATH by running:
   ```
   source $HOME/.cargo/env
   ```

5. Verify the installation by checking the Rust and Cargo versions:
   ```
   rustc --version
   cargo --version
   ```

   You should see version information for both commands.

## Installation

1. Clone this repository:
   ```
   git clone https://github.com/yourusername/dotfiles.git
   cd dotfiles
   ```

2. Run the setup script:
   ```
   cargo build --release
   ./target/release/dotfiles
   ```

   The script detects the operating system and runs the matching steps.

   On macOS:
   - Install Homebrew
   - Install packages listed in the Brewfile
   - Install Oh My Zsh
   - Copy configuration files (.zshrc and .vimrc) to your home directory
   - Set up terminal configurations

   On Arch Linux:
   - Install yay
   - Install packages with yay (zsh, bat, fzf, neovim, obsidian) and Oh My Zsh
   - Install packages with pacman (podman, podman-desktop)
   - Copy configuration files (.zshrc and .vimrc) to your home directory
   - Symlink the Hyprland and Noctalia configs into `~/.config`

3. On macOS, after the setup script finishes, run the following command to configure Powerlevel10k:
   ```
   zsh ~/configure_p10k.sh
   ```

## Arch Linux Setup

The Arch setup targets [Hyprland](https://hypr.land/) with the [Noctalia](https://noctalia.dev) shell. The setup script does not install either of them: install both first, then run the script to link their configs.

### Config files

`src/scripts/linux/arch/link_config_files.sh` symlinks these files into `~/.config` (or `$XDG_CONFIG_HOME`):

| Repo file | Linked to |
| --- | --- |
| `src/os/linux/arch/config/hypr/hyprland.lua` | `~/.config/hypr/hyprland.lua` |
| `src/os/linux/arch/config/noctalia/config.toml` | `~/.config/noctalia/config.toml` |

A file that is already linked is skipped. Any other file found at the target is moved to `<name>.bak` before linking. Because they are symlinks, edits in the repo apply after `hyprctl reload` (Hyprland) or `noctalia msg config-reload` (Noctalia).

Settings changed in the Noctalia GUI are written to `~/.local/state/noctalia/settings.toml` and override the linked file.

### Workspaces

Workspaces 1-26 are named A-Z, and the Noctalia bar shows the letter instead of the number.

| Keys | Action |
| --- | --- |
| `SUPER + ALT + [A-Z]` | Switch to the workspace |
| `SUPER + ALT + SHIFT + [A-Z]` | Move the active window to the workspace |
| `SUPER + [0-9]` | Switch to workspaces A-J |
| `SUPER + SHIFT + [0-9]` | Move the active window to workspaces A-J |
| `SUPER + ALT + left` | Move the current workspace to the monitor on the left |
| `SUPER + ALT + right` | Move the current workspace to the monitor on the right |

Both Alt keys work, including right Alt on the US international layout, where it acts as AltGr.

### Startup apps

Hyprland opens these apps at startup, each on its own workspace and without taking focus:

| App | Workspace |
| --- | --- |
| Thunderbird | M |
| Herdr | D |
| Zen Browser | C |
| Obsidian | O |

For the first 30 seconds after startup, any window these apps open is sent to its workspace. After that they open wherever they are launched.

The setup script installs Obsidian only. Thunderbird, Herdr (expected at `~/.local/bin/herdr-app`) and Zen Browser (expected as the Flatpak `app.zen_browser.zen`) must be installed separately.

To change the apps or their workspaces, edit the `startupApps` table in `hyprland.lua`.

### Dock

The Noctalia dock is enabled to show the open apps, like the macOS dock. It sits at the bottom of every monitor and stays hidden until the pointer reaches the bottom edge.

It is configured under `[dock]` in `noctalia/config.toml`.

## What's Included

- `.zshrc`: Zsh configuration file
- `.vimrc`: Vim configuration file
- `Brewfile`: List of packages to be installed via Homebrew
- `setup.sh`: Main setup script
- `install_oh_my_zsh.sh`: Script to install Oh My Zsh
- `install_homebrew.sh`: Script to install Homebrew
- `terminal_config.sh`: Script to set up terminal customizations
- `python_config.sh`: Script to set up Python environment
- `linux/arch/install_yay.sh`: Script to install yay
- `linux/arch/install_yay_packages.sh`: Script to install packages with yay
- `linux/arch/install_pacman_packages.sh`: Script to install packages with pacman
- `linux/arch/link_config_files.sh`: Script to symlink the Arch config files
- `hyprland.lua`: Hyprland configuration file
- `noctalia/config.toml`: Noctalia shell configuration file

## Customization

Feel free to modify the configuration files and scripts to suit your needs:

- Add or remove packages in the `Brewfile`
- Adjust shell aliases and configurations in `.zshrc`
- Modify vim settings in `.vimrc`
- Change Hyprland keybinds and workspaces in `hyprland.lua`
- Add files to link in `link_config_files.sh`
- Update the list of scripts to run in `src/main.rs`

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is open source and available under the [MIT License](LICENSE).

## Acknowledgements

- [Oh My Zsh](https://ohmyz.sh/)
- [Homebrew](https://brew.sh/)
- [Powerlevel10k](https://github.com/romkatv/powerlevel10k)
- [Python](https://www.python.org/)
- [Vim](https://www.vim.org/)
- [Zsh](https://www.zsh.org/)
- [Hyprland](https://hypr.land/)
- [Noctalia](https://noctalia.dev)