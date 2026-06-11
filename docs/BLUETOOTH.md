# Bluetooth Audio Setup

Advanced Bluetooth configuration for BondMint.

## Your Devices

### ONN Rugged Mini Speaker
- **MAC**: F4:4E:FD:45:49:F1
- **Alias**: `bt-onn`
- **Function**: `onn`
- **Latency**: 125ms

### Ford SYNC 2 (2014 Edge)
- **MAC**: 00:26:B4:97:5A:69
- **Alias**: `bt-sync`
- **Function**: `ford`
- **Latency**: 250ms

## Manual Connection

If auto-connection fails:

```bash
bluetoothctl
devices              # List devices
connect F4:4E:FD:45:49:F1   # Connect ONN
trust F4:4E:FD:45:49:F1     # Auto-reconnect
exit
```

## Audio Configuration

The script ~/.config/pulse/bt-profile.sh is triggered automatically when you connect a device:
- Detects which device connected
- Adjusts PipeWire fragment settings
- Configures EasyEffects audio chain
- Applies V-shaped EQ for optimal listening

## Troubleshooting

### Device won't connect
```bash
sudo systemctl restart bluetooth
```

### Audio cutting out
Reduce fragment size in ~/.config/pulse/bt-profile.sh:
```bash
nano ~/.config/pulse/bt-profile.sh
```

### No sound
```bash
systemctl --user restart pipewire
```

### Check status
```bash
wpctl status              # PipeWire status
mpc status               # MPD status
audiostat                # Full audio info
```
