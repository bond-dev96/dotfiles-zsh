# 🎵 BondMint Zsh Dotfiles

Professional Zsh setup with Oh My Zsh, Powerlevel10k, custom music functions, smart Bluetooth audio routing, and PipeWire optimization for Linux Mint.

## ✨ Features

- **Oh My Zsh** — Organized plugin management
- **Powerlevel10k** — Neon dark theme with custom styling
- **Music Functions** — `mq`, `mplay`, `malbum`, `martist`, `mrm` with Fzf
- **Smart Bluetooth** — `ford`, `onn` auto-connect functions
- **Audio Aliases** — `music`, `eq`, `mpdlog`, `pw-restart`, `audiostat`
- **System Utils** — `memuse`, `myip`, `diskuse`, `cpuuse`
- **PipeWire Stack** — EasyEffects chains, fragment optimization, Bluetooth profiles

## 📋 Requirements

- Linux Mint 22.3 (or Ubuntu-based)
- Zsh 5.8+
- Git
- JetBrainsMono Nerd Font

## 🚀 Quick Start

```bash
git clone https://github.com/yourusername/dotfiles-zsh.git
cd dotfiles-zsh
./INSTALL.sh
```

## 📚 Documentation

- **[SETUP.md](docs/SETUP.md)** — Detailed installation
- **[FUNCTIONS.md](docs/FUNCTIONS.md)** — All functions explained
- **[ALIASES.md](docs/ALIASES.md)** — All aliases reference
- **[BLUETOOTH.md](docs/BLUETOOTH.md)** — BT audio setup
- **[TROUBLESHOOTING.md](docs/TROUBLESHOOTING.md)** — Fix problems

## 🎮 Quick Commands

### Music
```bash
mq query           # Search & queue
mplay query        # Play now
malbum name        # Queue album
martist name       # Queue artist
mrm position       # Remove from queue
```

### Bluetooth
```bash
ford               # Connect Ford SYNC 2 + music
onn                # Connect ONN speaker + music
bt-onn             # Quick ONN connect
bt-sync            # Quick Ford connect
bt-off             # Disconnect
```

### System
```bash
music              # Start music environment
memuse             # Memory usage
myip               # IP addresses
diskuse            # Disk usage
cpuuse             # CPU snapshot
```

## 📊 System Info

- **OS**: Linux Mint 22.3 Zena
- **Shell**: Zsh 5.9+
- **Framework**: Oh My Zsh
- **Prompt**: Powerlevel10k
- **Audio**: PipeWire + EasyEffects
- **Music**: MPD + ncmpcpp
- **Fuzzy Finder**: Fzf

## 📜 License

MIT License - See [LICENSE](LICENSE)

Made with ❤️ on BondMint 🎵
