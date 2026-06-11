#!/bin/zsh
# All aliases from BondMint setup

# ─────────────────────────────────────────
#  NAVIGATION
# ─────────────────────────────────────────
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias ~='cd ~'
alias ll='ls -lahF --color=auto'
alias la='ls -A --color=auto'
alias lt='ls -lahFt --color=auto'

# ─────────────────────────────────────────
#  SYSTEM
# ─────────────────────────────────────────
alias update='sudo apt update && sudo apt upgrade -y'
alias install='sudo apt install'
alias remove='sudo apt remove'
alias ports='ss -tulpn'
alias myip='ip -br addr'
alias memuse='free -h'
alias diskuse='df -h --exclude-type=tmpfs'
alias cpuuse='top -bn1 | grep "Cpu(s)"'
alias reboot='sudo reboot'
alias poweroff='sudo poweroff'

# ─────────────────────────────────────────
#  FILES & SEARCHING
# ─────────────────────────────────────────
alias grep='grep --color=auto'
alias rg='rg --color=always'
alias ff='find . -type f -name'
alias fd='find . -type d -name'

# ─────────────────────────────────────────
#  AUDIO / PIPEWIRE / MPD
# ─────────────────────────────────────────
alias music='bash ~/music.sh'
alias eq='nano ~/.config/pipewire/filter-chain.conf'
alias pw-restart='systemctl --user restart pipewire wireplumber'
alias btlog='journalctl -f -u bluetooth'
alias pipelog='journalctl -f --user -u pipewire'
alias wplog='journalctl -f --user -u wireplumber'
alias mpdlog='journalctl -f --user -u mpd'
alias sinks='wpctl status | grep -A20 Sinks'
alias audiostat='wpctl status'
alias mpdstat='mpc status'
alias bton='bluetoothctl power on'
alias btoff='bluetoothctl power off'
alias bt-off='bluetoothctl disconnect'
alias btdevs='bluetoothctl devices'
alias btfix='bash ~/.config/pulse/bt-profile.sh'
alias btprofile='bash ~/.config/pulse/bt-profile.sh'
alias bt-sync='bluetoothctl connect 00:26:B4:97:5A:69'
alias bt-onn='bluetoothctl connect F4:4E:FD:45:49:F1'

# ─────────────────────────────────────────
#  ZSH UTILS
# ─────────────────────────────────────────
alias zshrc='nano ~/.zshrc'
alias p10k-edit='nano ~/.p10k.zsh'
alias reload='source ~/.zshrc'
alias path='echo $PATH | tr ":" "\n"'
alias cls='clear'

