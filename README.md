# Raspberry Pi Turntable to Sonos Bridge (Wired Aux Edition)

This guide explains how to stream a physical Aux device (Turntable) to Sonos using a Raspberry Pi.

## Hardware Setup
1.  **Raspberry Pi**: Any model (Zero, 3, 4, 5).
2.  **USB Sound Card**: A simple USB-to-Aux adapter.
    *   *Why?* The Pi's built-in jack is for output only. You need an input.
3.  **Cabling**: Plug your Turntable into the **Microphone/Line-In jack** of the USB Sound Card. Plug the USB card into the Pi.

## 1. Transfer Files
Copy the `pi-sonos-bridge` folder to your Pi:
```bash
scp -r pi-sonos-bridge pi@raspberrypi.local:~/
```

## 2. Install Software
SSH into the Pi and run:
```bash
cd ~/pi-sonos-bridge
chmod +x install.sh
./install.sh
```

## 3. Verify Audio Input
Run this command to check if the Pi sees your USB card:
```bash
arecord -l
```
You should see something like `card 1: Device [USB Audio Device]`. The configuration is set to use `hw:1,0` (Card 1). If your card is on a different number, you might need to edit `configs/darkice.cfg`.

## 4. Start Streaming
Enable the background service:
```bash
cd ~/pi-sonos-bridge
chmod +x setup_services.sh
./setup_services.sh
```

## 5. Remote Access (VNC)

To view the Raspberry Pi desktop from your Mac:

1.  **Download and use [RealVNC Viewer](https://www.realvnc.com/en/connect/download/viewer/macos/)** (Highly Recommended).
    *   *Note: The built-in Mac "Screen Sharing" app is often incompatible with the Pi's security settings.*
2.  Connect to address: `marpi.local`
3.  When prompted for a password, use: `raspberry`

---

## 6. Add to Sonos
1.  Open **Sonos App** > **TuneIn Radio** > **My Radio Stations**.
2.  Add Station URL: `http://<PI_IP>:8000/turntable.mp3`
3.  Name it "Turntable".

## Troubleshooting
*   **Silence?** Check the volume levels on the inputs!
    *   Run `alsamixer` -> Select your USB card (F6) -> Turn up the "Mic" or "Capture" volume (Space to toggle mute, Arrow Up to increase).
*   **Distortion?** If the sound is crackly, the volume might be *too high*. Lower it in `alsamixer`.
