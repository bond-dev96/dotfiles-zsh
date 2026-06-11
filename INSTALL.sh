#!/bin/bash
if [ ! -d "scripts" ]; then
    echo "❌ Run from dotfiles-zsh folder"
    exit 1
fi
bash scripts/install.sh
