# Installation Guide

## Requirements

- Linux Mint 22.3 (or Ubuntu-based distro)
- Internet connection
- Zsh not required (installer will install it)

## Automatic Installation

```bash
git clone https://github.com/yourusername/dotfiles-zsh.git
cd dotfiles-zsh
chmod +x INSTALL.sh
./INSTALL.sh
```

**What the script does:**
- Installs Zsh & Oh My Zsh
- Installs plugins (Powerlevel10k, autosuggestions, syntax-highlighting)
- Installs Fzf
- Installs JetBrainsMono Nerd Font
- Backs up existing configs
- Copies new configs to ~/.config/
- Sets Zsh as default shell

## After Installation

1. Close and reopen terminal (or logout/login)
2. Powerlevel10k will ask to configure
3. Update Bluetooth MACs in ~/.config/zsh/aliases.zsh
4. Test it: mq "test", bt-onn, memuse

## Modular Structure

- ~/.config/zsh/.zshrc — Main entry point
- ~/.config/zsh/aliases.zsh — All aliases
- ~/.config/zsh/functions.zsh — All functions
- ~/.config/powerlevel10k/p10k.zsh — Prompt theme
- ~/.config/pulse/bt-profile.sh — Bluetooth auto-config

## Troubleshooting

### Zsh not set as default
```bash
chsh -s $(which zsh)
```

### Plugins not loading
```bash
source ~/.zshrc
```

### Fonts not working
```bash
bash scripts/setup-fonts.sh
```

See [TROUBLESHOOTING.md](TROUBLESHOOTING.md) for more.
