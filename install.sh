#!/bin/bash

# install.sh
# Installs necessary dependencies for the Raspberry Pi Bluetooth Bridge

echo "Updating system..."
sudo apt-get update && sudo apt-get upgrade -y

echo "Installing Alsa and Streaming packages..."
# We only need alsa-utils (for arecord) and the streaming server
sudo apt-get install -y alsa-utils icecast2 darkice

# Add user to audio group if not already
sudo usermod -a -G audio $USER

echo "Dependencies installed."

echo "Dependencies installed."
echo "Please edit 'configs/icecast.xml' and 'configs/darkice.cfg' before running setup_services.sh"
