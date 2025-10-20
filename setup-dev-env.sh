#!/bin/bash
set -e

echo "🚀 Setting up dev environment..."

# Detect OS
OS=$(uname -s)

# Install Homebrew (macOS)
if [[ "$OS" == "Darwin" ]]; then
  if ! command -v brew &> /dev/null; then
    echo "📦 Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  fi
fi

# Install Claude Code
echo "📦 Installing Claude Code..."
if ! command -v claude-code &> /dev/null; then
  if [[ "$OS" == "Darwin" ]]; then
    brew install anthropics/claude-code/claude-code
  elif [[ "$OS" == "Linux" ]]; then
    curl -fsSL https://mirror.ghproxy.com/https://raw.githubusercontent.com/anthropics/claude-code/main/install.sh | bash
  fi
else
  echo "✅ Claude Code already installed"
fi

# Install Ghostty
echo "📦 Installing Ghostty..."
if ! command -v ghostty &> /dev/null; then
  if [[ "$OS" == "Darwin" ]]; then
    brew install ghostty
  fi
else
  echo "✅ Ghostty already installed"
fi

# Install tmux
echo "📦 Installing tmux..."
if ! command -v tmux &> /dev/null; then
  if [[ "$OS" == "Darwin" ]]; then
    brew install tmux
  elif [[ "$OS" == "Linux" ]]; then
    sudo apt-get update && sudo apt-get install -y tmux
  fi
else
  echo "✅ tmux already installed"
fi

# Install Neovim
echo "📦 Installing Neovim..."
if ! command -v nvim &> /dev/null; then
  if [[ "$OS" == "Darwin" ]]; then
    brew install neovim
  elif [[ "$OS" == "Linux" ]]; then
    sudo apt-get install -y neovim
  fi
else
  echo "✅ Neovim already installed"
fi

# Clone/setup Neovim config
echo "📝 Setting up Neovim config..."
NVIM_CONFIG_REPO="https://github.com/JonClarke84/neovim-config.git"
NVIM_CONFIG_DIR="${HOME}/.config/nvim"

if [ -d "$NVIM_CONFIG_DIR" ]; then
  echo "Updating existing Neovim config..."
  cd "$NVIM_CONFIG_DIR"
  git pull origin main
else
  echo "Cloning Neovim config..."
  mkdir -p "${HOME}/.config"
  git clone "$NVIM_CONFIG_REPO" "$NVIM_CONFIG_DIR"
fi

# Install Neovim plugins
echo "⚙️  Installing Neovim plugins..."
nvim --headless "+Lazy! sync" +qa

# Install Mason packages
echo "⚙️  Installing Mason language servers..."
nvim --headless "+MasonInstallAll" "+sleep 5" +qa

# Clone/setup tmux config
echo "📝 Setting up tmux config..."
TMUX_CONFIG_REPO="https://github.com/JonClarke84/tmux-config.git"
TMUX_CONFIG_DIR="${HOME}/.config/tmux"

if [ -d "$TMUX_CONFIG_DIR" ]; then
  echo "Updating existing tmux config..."
  cd "$TMUX_CONFIG_DIR"
  git pull origin main
else
  echo "Cloning tmux config..."
  mkdir -p "${HOME}/.config"
  git clone "$TMUX_CONFIG_REPO" "$TMUX_CONFIG_DIR"
fi

# Install TPM (Tmux Plugin Manager) if not already installed
if [ ! -d "${HOME}/.tmux/plugins/tpm" ]; then
  echo "📦 Installing Tmux Plugin Manager..."
  git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
fi

echo ""
echo "✅ Dev environment setup complete!"
echo ""
echo "Installed:"
echo "  • Claude Code"
echo "  • Ghostty terminal"
echo "  • tmux + config + plugins"
echo "  • Neovim + plugins + language servers"
echo ""
echo "To start coding:"
echo "  claude-code"
echo ""
echo "Happy coding! 🎉"
