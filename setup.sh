#!/usr/bin/env bash

set -e  # Stop on error

echo "🚀 Starting Zsh Dev Environment setup..."

# Check Zsh
if ! command -v zsh &> /dev/null; then
    echo "⚠️ Zsh not found. Installing..."
    if [[ "$OSTYPE" == "linux-gnu"* ]]; then
        sudo apt update && sudo apt install -y zsh
    elif [[ "$OSTYPE" == "darwin"* ]]; then
        brew install zsh
    fi
else
    echo "✅ Zsh already installed."
fi

# Install Oh My Zsh
if [ ! -d "$HOME/.oh-my-zsh" ]; then
    echo "📦 Installing Oh My Zsh..."
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
else
    echo "✅ Oh My Zsh already installed."
fi

# Install Powerlevel10k
P10K_DIR="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k"
if [ ! -d "$P10K_DIR" ]; then
    echo "🎨 Installing Powerlevel10k..."
    git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$P10K_DIR"
else
    echo "✅ Powerlevel10k already installed."
fi

# Install Plugins
PLUGINS_DIR="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins"
if [ ! -d "$PLUGINS_DIR/zsh-autosuggestions" ]; then
    echo "🔌 Installing zsh-autosuggestions..."
    git clone https://github.com/zsh-users/zsh-autosuggestions "$PLUGINS_DIR/zsh-autosuggestions"
fi
if [ ! -d "$PLUGINS_DIR/zsh-syntax-highlighting" ]; then
    echo "🔌 Installing zsh-syntax-highlighting..."
    git clone https://github.com/zsh-users/zsh-syntax-highlighting.git "$PLUGINS_DIR/zsh-syntax-highlighting"
fi

# Install FZF
if ! command -v fzf &> /dev/null; then
    echo "🔍 Installing FZF..."
    if [[ "$OSTYPE" == "linux-gnu"* ]]; then
        sudo apt install -y fzf
    elif [[ "$OSTYPE" == "darwin"* ]]; then
        brew install fzf
    fi
fi

# Install bat
if ! command -v bat &> /dev/null; then
    echo "📄 Installing bat..."
    if [[ "$OSTYPE" == "linux-gnu"* ]]; then
        sudo apt install -y bat
    elif [[ "$OSTYPE" == "darwin"* ]]; then
        brew install bat
    fi
fi

# Copy zshrc
echo "📝 Copying .zshrc..."
cp ./zshrc ~/.zshrc

echo "🔄 Reloading Zsh..."
exec zsh

echo "✅ Setup complete! Enjoy your new dev environment 🎉"
