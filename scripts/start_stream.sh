#!/bin/bash

# Simple wrapper to start darkice with the config
# This is called by the systemd service

CONFIG_FILE="/home/$USER/pi-sonos-bridge/configs/darkice.cfg"

echo "Starting DarkIce streamer..."
/usr/bin/darkice -c $CONFIG_FILE
