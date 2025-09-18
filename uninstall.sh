#!/usr/bin/env bash
set -euo pipefail

echo "⚠️ WARNING: This will remove your dev workstation setup!"

read -p "Do you want to continue? (y/N) " confirm
if [[ "$confirm" != "y" && "$confirm" != "Y" ]]; then
  echo "❌ Aborted."
  exit 1
fi

### Stop Colima ###
if command -v colima &>/dev/null; then
  echo "🛑 Stopping Colima..."
  colima stop || true
fi

### Remove Homebrew packages ###
if command -v brew &>/dev/null; then
  echo "🧹 Uninstalling packages..."
  brew uninstall --force \
    git \
    wget \
    curl \
    fzf \
    htop \
    tree \
    tmux \
    zsh \
    direnv \
    asdf \
    colima \
    docker \
    docker-compose \
    lsd \
    starship \
    zsh-syntax-highlighting \
    zsh-autosuggestions || true
fi

### Remove configs ###
echo "🧹 Removing configs..."
rm -rf ~/.config/starship.toml
rm -rf ~/.config/lsd
sed -i.bak '/asdf/d' ~/.zshrc || true
sed -i.bak '/direnv/d' ~/.zshrc || true
sed -i.bak '/starship/d' ~/.zshrc || true
sed -i.bak '/zsh-syntax-highlighting/d' ~/.zshrc || true
sed -i.bak '/zsh-autosuggestions/d' ~/.zshrc || true
sed -i.bak '/alias ls=/d' ~/.zshrc || true
sed -i.bak '/alias ll=/d' ~/.zshrc || true
sed -i.bak '/alias la=/d' ~/.zshrc || true
sed -i.bak '/alias ..=/d' ~/.zshrc || true
sed -i.bak '/alias ...=/d' ~/.zshrc || true

### Remove docker config ###
rm -rf ~/.docker/config.json

### Remove client template ###
rm -rf ~/clients
rm -rf ~/dev/setup/workstation-bootstrap/client-template

echo "🎉 Workstation reset complete. Restart your terminal."
