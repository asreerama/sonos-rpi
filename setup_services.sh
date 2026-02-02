#!/bin/bash

# setup_services.sh
# Creates and enables systemd services for auto-start (Analog/USB Version)

# If running as sudo, we want the real user's home, not /root
if [ "$SUDO_USER" ]; then
    USER_HOME=$(getent passwd "$SUDO_USER" | cut -d: -f6)
    REAL_USER="$SUDO_USER"
else
    USER_HOME=$(eval echo ~$USER)
    REAL_USER="$USER"
fi

REPO_DIR="$USER_HOME/pi-sonos-bridge"

echo "Creating systemd service files..."

# Service: DarkIce Streamer
# This runs the streaming software (DarkIce) which listens to the USB Audio
cat <<EOF | sudo tee /etc/systemd/system/darkice-stream.service
[Unit]
Description=DarkIce Audio Streamer
After=sound.target network.target

[Service]
Type=simple
User=$REAL_USER
ExecStart=/bin/bash $REPO_DIR/scripts/start_stream.sh
Restart=always
RestartSec=5

[Install]
WantedBy=multi-user.target
EOF

echo "Reloading systemd daemon..."
sudo systemctl daemon-reload

echo "Enabling services..."
sudo systemctl enable darkice-stream.service
sudo systemctl enable icecast2

echo "Starting services..."
sudo systemctl start icecast2
sudo systemctl start darkice-stream.service

echo "Setup complete! Streamer is running."
echo "Check status with: sudo systemctl status darkice-stream"
