# Troubleshooting

## Installation Issues

### "zsh: command not found"
Zsh not installed:
```bash
sudo apt install zsh
chsh -s $(which zsh)
```

### Installation script fails
Run manually:
```bash
sudo apt update
sudo apt install -y zsh git curl fzf
bash scripts/setup-fonts.sh
```

## After Installation

### Prompt shows weird characters
Missing JetBrainsMono font:
```bash
bash scripts/setup-fonts.sh
```

### Functions don't work
Reload:
```bash
source ~/.zshrc
```

### Music functions fail
MPD not running:
```bash
systemctl --user start mpd
systemctl --user enable mpd
mpc update
```

### Bluetooth won't connect
```bash
sudo systemctl restart bluetooth
bluetoothctl power on
```

### Audio issues
Restart PipeWire:
```bash
systemctl --user restart pipewire wireplumber
```

### Can't find files
Verify paths:
```bash
ls -la ~/.config/zsh/
ls -la ~/.config/powerlevel10k/
ls -la ~/.config/pulse/
```

## Getting Help

1. Check relevant documentation:
   - [SETUP.md](SETUP.md) for installation
   - [BLUETOOTH.md](BLUETOOTH.md) for audio
   - [FUNCTIONS.md](FUNCTIONS.md) for commands

2. Check logs:
```bash
journalctl --user -u mpd          # MPD log
journalctl -f -u bluetooth        # Bluetooth log
```

3. Test components:
```bash
zsh --version
echo $ZSH
mpc status
bluetoothctl devices
```
