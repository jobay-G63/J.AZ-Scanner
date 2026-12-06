#!/bin/bash
# J.AZ Scanner Installer v2.0

echo "================================"
echo "  J.AZ Scanner Installer v2.0"
echo "================================"

# Check root
if [ "$EUID" -ne 0 ]; then
    echo "[!] Please run as root: sudo ./install.sh"
    exit 1
fi

# Detect distro
if command -v pacman &> /dev/null; then
    echo "[*] Arch-based system detected"
    pacman -S --noconfirm nmap python python-rich python-psutil
elif command -v apt &> /dev/null; then
    echo "[*] Debian-based system detected"
    apt update && apt install -y nmap python3 python3-pip
    pip3 install rich psutil --break-system-packages
elif command -v dnf &> /dev/null; then
    echo "[*] Fedora-based system detected"
    dnf install -y nmap python3 python3-pip
    pip3 install rich psutil
else
    echo "[!] Unknown distro. Please install nmap, python3, rich, and psutil manually."
    exit 1
fi

# Make J.AZ executable
chmod +x J.AZ

echo ""
echo "[+] Installation complete!"
echo "[*] Run with: sudo ./J.AZ"

