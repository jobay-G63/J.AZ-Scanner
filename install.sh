#!/bin/bash
# J.AZ Scanner Installer

echo "================================"
echo "  J.AZ Scanner Installer"
echo "================================"

# Check root
if [ "$EUID" -ne 0 ]; then
    echo "[!] Please run as root: sudo ./install.sh"
    exit 1
fi

# Detect distro
if command -v pacman &> /dev/null; then
    echo "[*] Arch-based system detected"
    pacman -S --noconfirm nmap python
elif command -v apt &> /dev/null; then
    echo "[*] Debian-based system detected"
    apt update && apt install -y nmap python3
elif command -v dnf &> /dev/null; then
    echo "[*] Fedora-based system detected"
    dnf install -y nmap python3
else
    echo "[!] Unknown distro. Please install nmap and python3 manually."
    exit 1
fi

# Make J.AZ executable
chmod +x J.AZ

echo ""
echo "[+] Installation complete!"
echo "[*] Run with: sudo ./J.AZ"
