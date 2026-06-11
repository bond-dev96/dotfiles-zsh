#!/bin/zsh
# All custom functions from BondMint setup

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
#  FZF + MPD FUNCTIONS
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

