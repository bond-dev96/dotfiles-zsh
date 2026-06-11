#!/bin/bash
set -e

echo "🚀 Installing BondMint Zsh..."

# Update
sudo apt update
sudo apt install -y git curl wget zsh

# Oh My Zsh
if [ ! -d "$HOME/.oh-my-zsh" ]; then
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

# Plugins
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k 2>/dev/null || true
git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions 2>/dev/null || true
git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting 2>/dev/null || true

# Fzf
sudo apt install -y fzf

# Font
mkdir -p ~/.local/share/fonts
cd ~/.local/share/fonts
wget -q https://github.com/JetBrains/JetBrainsMono/releases/download/v2.304/JetBrainsMono-2.304.zip -O jbm.zip 2>/dev/null || true
unzip -q jbm.zip 2>/dev/null || true
rm jbm.zip 2>/dev/null || true
fc-cache -fv 2>/dev/null || true
cd - > /dev/null

# Backup
mkdir -p ~/.config.backup-$(date +%Y%m%d-%H%M%S)

# Copy configs
mkdir -p ~/.config/zsh ~/.config/powerlevel10k ~/.config/pulse
cp .config/zsh/* ~/.config/zsh/ 2>/dev/null || true
cp .config/powerlevel10k/* ~/.config/powerlevel10k/ 2>/dev/null || true
cp .config/pulse/* ~/.config/pulse/ 2>/dev/null || true

# Default shell
chsh -s $(which zsh)

echo "✅ Done! Restart terminal."
