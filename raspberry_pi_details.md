# Raspberry Pi Access Details

## 🚀 Quick Access
You can now connect instantly from your Mac terminal using the configured alias:
```bash
ssh marpi
```

## 🔑 Credentials
| Item | Value |
| :--- | :--- |
| **Hostname** | `marpi.local` |
| **Static IP** | `10.0.0.141` |
| **Username** | `asreerama` |
| **Password** | `raspberry` |
| **Gateway** | `10.0.0.1` |

## ⚙️ Configuration Summary
- **Static IP**: Configured on the Pi at `/etc/dhcpcd.conf`. It will always claim `10.0.0.141`.
- **SSH Alias**: Configured on your Mac at `~/.ssh/config`. Usage: `ssh marpi`.
- **SSH Key**: You have established an SSH key pair. You can deploy it to remove the password prompt anytime by running:
  ```bash
  ssh-copy-id marpi
  ```

## 🆘 Troubleshooting
If the `ssh marpi` alias ever stops working, you can always fall back to the direct IP connection:
```bash
ssh asreerama@10.0.0.141
```
