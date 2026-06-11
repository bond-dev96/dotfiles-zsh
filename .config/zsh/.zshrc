# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="powerlevel10k/powerlevel10k"

plugins=(git zsh-autosuggestions zsh-syntax-highlighting)

source $ZSH/oh-my-zsh.sh

# ─────────────────────────────────────────
#  NAVIGATION
# ─────────────────────────────────────────
alias ..='cd ..'                          # Go up one directory
alias ...='cd ../..'                      # Go up two directories
alias ....='cd ../../..'                  # Go up three directories
alias ~='cd ~'                            # Jump home from anywhere
alias ll='ls -lahF --color=auto'          # Long list: hidden files, human sizes, type indicators
alias la='ls -A --color=auto'             # Show hidden files only (no . or ..)
alias lt='ls -lahFt --color=auto'         # Sort by newest modified first

# ─────────────────────────────────────────
#  SYSTEM
# ─────────────────────────────────────────
alias update='sudo apt update && sudo apt upgrade -y'  # Refresh package list + upgrade all
alias install='sudo apt install'                        # Shorthand for apt install
alias remove='sudo apt remove'                          # Shorthand for apt remove
alias ports='ss -tulpn'                                 # Show all open ports + which process owns them
alias myip='ip -br addr'                                # Clean view of all interfaces + IPs
alias memuse='free -h'                                  # RAM usage in human-readable format
alias diskuse='df -h --exclude-type=tmpfs'              # Disk usage, no junk mounts
alias cpuuse='top -bn1 | grep "Cpu(s)"'                 # Quick CPU usage snapshot
alias reboot='sudo reboot'                              # Reboot the machine
alias poweroff='sudo poweroff'                          # Shut down the machine

# ─────────────────────────────────────────
#  FILES & SEARCHING
# ─────────────────────────────────────────
alias grep='grep --color=auto'            # Always colorize grep matches
alias rg='rg --color=always'              # ripgrep with color (if installed)
alias ff='find . -type f -name'           # Find file by name:      ff "*.conf"
alias fd='find . -type d -name'           # Find directory by name: fd "config"

# ─────────────────────────────────────────
#  AUDIO / PIPEWIRE / MPD
# ─────────────────────────────────────────
alias music='bash ~/music.sh'                                    # Smart MPD launcher
alias eq='nano ~/.config/pipewire/filter-chain.conf'             # Edit EQ filter chain
alias pw-restart='systemctl --user restart pipewire wireplumber' # Restart PipeWire + WirePlumber

alias btlog='journalctl -f -u bluetooth'                         # Live bluetooth service log
alias pipelog='journalctl -f --user -u pipewire'                 # Live PipeWire log
alias wplog='journalctl -f --user -u wireplumber'                # Live WirePlumber log
alias mpdlog='journalctl -f --user -u mpd'                       # Live MPD log

alias sinks='wpctl status | grep -A20 Sinks'                     # Show all audio sinks
alias audiostat='wpctl status'                                   # Full PipeWire/WP status dump
alias mpdstat='mpc status'                                       # Current MPD playback status

alias bton='bluetoothctl power on'                               # Power BT adapter on
alias btoff='bluetoothctl power off'                             # Power BT adapter off
alias bt-off='bluetoothctl disconnect'                           # Disconnect current BT device
alias btdevs='bluetoothctl devices'                              # List all paired BT devices
alias btfix='bash ~/.config/pulse/bt-profile.sh'                 # Run BT profile switch script
alias btprofile='bash ~/.config/pulse/bt-profile.sh'             # Same script, alternate name

# Convenience shortcuts (connect only, no music prompt)
alias bt-sync='bluetoothctl connect 00:26:B4:97:5A:69'           # Quick connect → Ford SYNC 2
alias bt-onn='bluetoothctl connect F4:4E:FD:45:49:F1'           # Quick connect → ONN Rugged Mini

# ─────────────────────────────────────────
#  SMART BT CONNECT FUNCTIONS
# ─────────────────────────────────────────
unalias ford 2>/dev/null
unalias onn 2>/dev/null

ford() {
  echo "🔵 Connecting to Ford SYNC 2..."
  bluetoothctl connect 00:26:B4:97:5A:69

  echo "⏳ Waiting for connection to stabilize..."
  sleep 3

  echo "🔊 Setting A2DP profile..."
  bash ~/.config/pulse/bt-profile.sh ford

  echo ""
  echo "✅ Ford SYNC 2 ready."
  echo ""

  # If already playing, show status and leave it alone
  if mpc status 2>/dev/null | grep -q "\[playing\]"; then
    echo "▶  Already playing:"
    mpc status
  else
    echo "🎵 Nothing playing. Pick a song?"
    echo "(Ctrl+C to skip)"
    sleep 1
    local song
    song=$(mpc listall | fzf --prompt="Ford ▶  " --height=50% --reverse --border)
    if [[ -n "$song" ]]; then
      mpc clear
      mpc add "$song"
      mpc play
      echo "▶  Now playing: $song"
    fi
  fi
}

onn() {
  echo "🔵 Connecting to ONN Rugged Mini..."
  bluetoothctl connect F4:4E:FD:45:49:F1

  echo "⏳ Waiting for connection to stabilize..."
  sleep 2

  echo "🔊 Setting A2DP profile..."
  bash ~/.config/pulse/bt-profile.sh onn

  echo ""
  echo "✅ ONN Rugged Mini ready."
  echo ""

  # If already playing, show status and leave it alone
  if mpc status 2>/dev/null | grep -q "\[playing\]"; then
    echo "▶  Already playing:"
    mpc status
  else
    echo "🎵 Nothing playing. Pick a song?"
    echo "(Ctrl+C to skip)"
    sleep 1
    local song
    song=$(mpc listall | fzf --prompt="ONN ▶  " --height=50% --reverse --border)
    if [[ -n "$song" ]]; then
      mpc clear
      mpc add "$song"
      mpc play
      echo "▶  Now playing: $song"
    fi
  fi
}

# ─────────────────────────────────────────
#  FZF + MPD
# ─────────────────────────────────────────

# Queue a song interactively
mq() {
  local song
  song=$(mpc listall | fzf --prompt="Queue song > " --height=40% --reverse)
  [[ -n "$song" ]] && mpc add "$song" && echo "Queued: $song"
}

# Play a song immediately (clears queue first)
mplay() {
  local song
  song=$(mpc listall | fzf --prompt="Play now > " --height=40% --reverse)
  [[ -n "$song" ]] && mpc clear && mpc add "$song" && mpc play && echo "Playing: $song"
}

# Queue a whole album interactively
malbum() {
  local album
  album=$(mpc list album | fzf --prompt="Queue album > " --height=40% --reverse)
  [[ -n "$album" ]] && mpc findadd album "$album" && echo "Queued album: $album"
}

# Queue everything by an artist interactively
martist() {
  local artist
  artist=$(mpc list artist | fzf --prompt="Queue artist > " --height=40% --reverse)
  [[ -n "$artist" ]] && mpc findadd artist "$artist" && echo "Queued artist: $artist"
}

# Remove a song from the current queue interactively
mrm() {
  local entry
  entry=$(mpc playlist -f "%position% %title% - %artist%" | fzf --prompt="Remove from queue > " --height=40% --reverse)
  [[ -n "$entry" ]] && mpc del "$(echo "$entry" | awk '{print $1}')" && echo "Removed from queue"
}

# ─────────────────────────────────────────
#  ZSH UTILS
# ─────────────────────────────────────────
alias zshrc='nano ~/.zshrc'               # Quick edit zshrc
alias p10k-edit='nano ~/.p10k.zsh'        # Quick edit Powerlevel10k config
alias reload='source ~/.zshrc'            # Reload zshrc without restarting terminal
alias path='echo $PATH | tr ":" "\n"'    # Print PATH one entry per line
alias cls='clear'                         # Clear terminal

# fzf key bindings (Ctrl+R, Ctrl+T, Alt+C)
source /usr/share/doc/fzf/examples/key-bindings.zsh

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
