#!/usr/bin/env bash
# install.sh — Set up the full terminal environment inside WSL Ubuntu
# Usage: bash install.sh
#
# Run this INSIDE your WSL Ubuntu shell after installing WSL.
# It installs: zsh, tmux, starship, fzf, ripgrep, fd, zoxide, eza, bat, btop,
# oh-my-zsh, tmux plugin manager, and Nerd Font support.

set -e

echo "==> Updating apt..."
sudo apt update && sudo apt upgrade -y

echo "==> Installing core tools..."
sudo apt install -y \
  zsh \
  tmux \
  git \
  curl \
  wget \
  unzip \
  build-essential \
  ripgrep \
  fd-find \
  bat \
  btop

# Ubuntu ships fd as fdfind and bat as batcat — symlink to conventional names
mkdir -p ~/.local/bin
ln -sf "$(which fdfind)" ~/.local/bin/fd
ln -sf "$(which batcat)" ~/.local/bin/bat

echo "==> Installing Starship prompt..."
curl -sS https://starship.rs/install.sh | sh -s -- --yes

echo "==> Installing zoxide..."
curl -sSfL https://raw.githubusercontent.com/ajeetdsouza/zoxide/main/install.sh | sh

echo "==> Installing eza..."
sudo mkdir -p /etc/apt/keyrings
wget -qO- https://raw.githubusercontent.com/eza-community/eza/main/deb.asc | sudo gpg --dearmor -o /etc/apt/keyrings/gierens.gpg
echo "deb [signed-by=/etc/apt/keyrings/gierens.gpg] http://deb.gierens.de stable main" | sudo tee /etc/apt/sources.list.d/gierens.list
sudo chmod 644 /etc/apt/keyrings/gierens.gpg /etc/apt/sources.list.d/gierens.list
sudo apt update
sudo apt install -y eza

echo "==> Installing fzf..."
git clone --depth 1 https://github.com/junegunn/fzf.git ~/.fzf
~/.fzf/install --all --no-bash --no-fish

echo "==> Installing oh-my-zsh..."
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

echo "==> Installing zsh plugins..."
ZSH_CUSTOM=${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}
[ ! -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ] && \
  git clone https://github.com/zsh-users/zsh-autosuggestions "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
[ ! -d "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" ] && \
  git clone https://github.com/zsh-users/zsh-syntax-highlighting.git "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"

echo "==> Installing tmux plugin manager..."
[ ! -d "$HOME/.tmux/plugins/tpm" ] && \
  git clone https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"

echo "==> Setting zsh as default shell..."
if [ "$SHELL" != "$(which zsh)" ]; then
  chsh -s "$(which zsh)"
fi

echo ""
echo "==> Installation complete!"
echo ""
echo "Next steps:"
echo "  1. Copy config files into place:"
echo "     cp zshrc ~/.zshrc"
echo "     cp tmux/tmux.conf ~/.tmux.conf"
echo "     mkdir -p ~/.config/btop/themes ~/.config"
echo "     cp starship/starship.toml ~/.config/starship.toml"
echo "     cp btop/btop.conf ~/.config/btop/btop.conf"
echo "     cp btop/tokyo-night-storm.theme ~/.config/btop/themes/"
echo "     mkdir -p ~/dotfiles/scripts && cp scripts/proj ~/dotfiles/scripts/"
echo "     chmod +x ~/dotfiles/scripts/proj"
echo ""
echo "  2. On Windows (not WSL), install:"
echo "     - WezTerm: https://wezterm.org/install/windows.html"
echo "     - GlazeWM: https://github.com/glzr-io/glazewm/releases"
echo "     - JetBrainsMono Nerd Font: https://www.nerdfonts.com/font-downloads"
echo ""
echo "  3. Copy wezterm.lua to %USERPROFILE%\\.config\\wezterm\\wezterm.lua"
echo "  4. Copy glazewm/config.yaml to %USERPROFILE%\\.glzr\\glazewm\\config.yaml"
echo ""
echo "  5. Close this terminal, open a new WezTerm window."
echo "  6. In tmux, press Ctrl+a then Shift+I to install tmux plugins."
echo ""
