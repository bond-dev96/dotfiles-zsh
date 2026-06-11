# Functions Reference

All custom Zsh functions with examples.

## Bluetooth Functions

### ford — Connect Ford SYNC 2
```bash
ford
```
Connects to Ford SYNC 2 (MAC: 00:26:B4:97:5A:69), configures audio, and optionally picks a song to play.

### onn — Connect ONN Speaker
```bash
onn
```
Connects to ONN Rugged Mini (MAC: F4:4E:FD:45:49:F1), configures audio, and optionally picks a song to play.

## Music Functions (MPD + Fzf)

### mq — Queue Search
```bash
mq
```
Search and add tracks to queue interactively.

### mplay — Play Now
```bash
mplay
```
Search, clear queue, and play track immediately.

### malbum — Queue Album
```bash
malbum
```
Search and queue entire album.

### martist — Queue Artist
```bash
martist
```
Queue all tracks by artist.

### mrm — Remove from Queue
```bash
mrm
```
Remove track from queue interactively.

## Examples

```bash
mq                    # Opens fzf to pick a song
mplay                 # Play immediately
malbum                # Pick album to queue
martist               # Pick artist to queue
mrm                   # Remove from current queue
ford                  # Connect car + pick song
onn                   # Connect speaker + pick song
```
