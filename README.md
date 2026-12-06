# J.AZ Domain Scanner 🔍

A beautiful and simple domain scanner powered by Nmap.
Built with Python 3 and Nmap, featuring a modern Rich UI and Live Traffic Monitor.

## ✨ Features

- 🎨 Beautiful colored output (Powered by Rich)
- 📊 Clean table for scan results
- ⚡ Fast scanning with `-T4`
- 💾 Save report to file
- 🔍 Service version detection
- 🖥️ OS detection
- 🎭 Custom ASCII banner
- 📈 **Live Network Traffic Monitor (Upload/Download Graph)**

## 📦 Requirements

- Python 3.8+
- Nmap
- Python packages: `rich`, `psutil`
- Linux (tested on Arch/BlackArch)

## 🚀 Installation

### Arch / BlackArch
```bash
# Install system dependencies
sudo pacman -S nmap python-rich python-psutil

# Clone the repository
git clone https://github.com/jobay-G63/J.AZ-Scanner.git
cd J.AZ-Scanner

# Make executable and run
chmod +x J.AZ
sudo ./J.AZ
