#!/bin/bash

# Install OpenClaw Watchdog on macOS
# Sets up a LaunchAgent to keep the monitor running

SERVICE_NAME="com.openclaw.watchdog"
PLIST_PATH="$HOME/Library/LaunchAgents/$SERVICE_NAME.plist"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SCRIPT_PATH="$SCRIPT_DIR/openclaw_monitor.sh"

echo "Installing OpenClaw Watchdog..."
echo "Script path: $SCRIPT_PATH"

# Make sure monitor script is executable
chmod +x "$SCRIPT_PATH"

# Create plist file
cat > "$PLIST_PATH" << EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>$SERVICE_NAME</string>
    <key>ProgramArguments</key>
    <array>
        <string>$SCRIPT_PATH</string>
    </array>
    <key>RunAtLoad</key>
    <true/>
    <key>KeepAlive</key>
    <true/>
    <key>StandardOutPath</key>
    <string>$HOME/.openclaw/watchdog.stdout.log</string>
    <key>StandardErrorPath</key>
    <string>$HOME/.openclaw/watchdog.stderr.log</string>
</dict>
</plist>
EOF

echo "Created plist at $PLIST_PATH"

# Unload if exists
launchctl unload "$PLIST_PATH" 2>/dev/null

# Load new plist
launchctl load "$PLIST_PATH"

echo "✅ Service installed and started."
echo "Check status with: launchctl list | grep $SERVICE_NAME"
