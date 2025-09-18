#!/usr/bin/env bash
set -euo pipefail

echo "🚀 Starting workstation bootstrap..."

### 1. Xcode CLI Tools ###
if ! xcode-select -p &>/dev/null; then
  echo "📦 Installing Xcode Command Line Tools..."
  xcode-select --install
else
  echo "✅ Xcode Command Line Tools already installed."
fi

### 2. Homebrew ###
if ! command -v brew &>/dev/null; then
  echo "📦 Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zshrc
  eval "$(/opt/homebrew/bin/brew shellenv)"
else
  echo "✅ Homebrew already installed."
fi

### 3. Essentials ###
echo "📦 Installing essential tools..."
brew install \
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
  zsh-autosuggestions

### 4. Shell Config ###
if ! grep -q 'starship init zsh' ~/.zshrc; then
  echo "📦 Configuring zshrc..."
  cat <<'EOF' >> ~/.zshrc

# --- asdf ---
. $(brew --prefix asdf)/libexec/asdf.sh

# --- direnv ---
eval "$(direnv hook zsh)"

# --- Starship prompt ---
eval "$(starship init zsh)"

# --- zsh plugins ---
source $(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh

# --- Aliases ---
alias ls="lsd -F --group-dirs=first"
alias ll="ls -lh"
alias la="ls -la"
alias ..="cd .."
alias ...="cd ../.."

EOF
fi

### 5. lsd Config (disable icons by default) ###
mkdir -p ~/.config/lsd
if [ ! -f ~/.config/lsd/config.yaml ]; then
  cat <<'EOF' > ~/.config/lsd/config.yaml
icons:
  when: never
EOF
fi

### 6. Starship Config ###
mkdir -p ~/.config
STARSHIP_CONFIG=~/.config/starship.toml
if [ ! -f "$STARSHIP_CONFIG" ]; then
  echo "📦 Installing Starship config..."
  cat <<'EOF' > "$STARSHIP_CONFIG"
# ~/.config/starship.toml

format = """
$directory\
$git_branch\
$git_status\
$python\
$nodejs\
$java\
$golang\
$line_break\
$character
"""

[directory]
style = "blue bold"
truncate_to_repo = false

[git_branch]
style = "green bold"
symbol = "🌱 "

[git_status]
style = "red bold"
conflicted = "⚔️ "
ahead = "🏎️ "
behind = "🐢 "
diverged = "🔀 "
untracked = "❓ "
stashed = "📦 "
modified = "✏️ "
staged = "➕ "
renamed = "📛 "
deleted = "🗑️ "

[character]
success_symbol = "[❯](bold green)"
error_symbol = "[❯](bold red)"
vicmd_symbol = "[❮](bold yellow)"

[nodejs]
symbol = "⬢ "
style = "yellow bold"

[python]
symbol = "🐍 "
style = "blue bold"

[java]
symbol = "☕ "
style = "red bold"

[golang]
symbol = "🐹 "
style = "cyan bold"
EOF
fi

### 7. Docker Runtime (Colima) ###
if ! colima status &>/dev/null; then
  echo "📦 Starting Colima..."
  colima start --cpu 4 --memory 8 --disk 60
else
  echo "✅ Colima already running."
fi

### 8. asdf Plugins ###
echo "📦 Adding common asdf plugins..."
asdf plugin add nodejs || true
asdf plugin add python || true
asdf plugin add java || true
asdf plugin add golang || true

### 9. Client Template Info ###
TEMPLATE_DIR="$HOME/dev/setup/workstation-bootstrap/client-template"
CLIENTS_DIR="$HOME/clients"

mkdir -p "$CLIENTS_DIR"

if [ -d "$TEMPLATE_DIR" ]; then
  echo "📦 Client template available at $TEMPLATE_DIR"
  echo "👉 To create a new client workspace:"
  echo "   mkdir -p ~/clients/acme-inc"
  echo "   cp -r $TEMPLATE_DIR/* ~/clients/acme-inc/"
  echo "   cd ~/clients/acme-inc && direnv allow && asdf install"
else
  echo "⚠️ No client template found in $TEMPLATE_DIR"
fi

echo "🎉 Bootstrap complete!"
