# OpenClaw Watchdog

A lightweight, self-healing monitor script for OpenClaw Gateway.

## Features
- Checks OpenClaw process status every 5 minutes
- Automatically restores configuration from backup if process fails
- Restart safeguards (skips restore if backup is stale/manual restart in progress)
- detailed logging

## Installation

### macOS (LaunchAgent)

1. Clone this repository
2. Run the install script:
   ```bash
   ./install.sh
   ```

## Usage

Ensure you have a backup of your working configuration:
```bash
cp ~/.openclaw/openclaw.json ~/.openclaw/openclaw.json.bak
```

The monitor will check `~/.openclaw/openclaw.json.bak` before restoring.
