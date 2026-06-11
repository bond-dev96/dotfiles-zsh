#!/bin/bash

BACKUP_DIR="$HOME/.config.backup-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$BACKUP_DIR"

echo "💾 Backing up existing configs..."
cp ~/.zshrc "$BACKUP_DIR/" 2>/dev/null || true
cp -r ~/.config/zsh "$BACKUP_DIR/" 2>/dev/null || true
cp -r ~/.config/powerlevel10k "$BACKUP_DIR/" 2>/dev/null || true

echo "✅ Backed up to: $BACKUP_DIR"
echo "To restore: cp -r $BACKUP_DIR/* ~/.config/"
