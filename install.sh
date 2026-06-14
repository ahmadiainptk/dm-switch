#!/bin/bash
# install.sh - Installer untuk dm-switch
# Usage: sudo ./install.sh

set -e

if [ "$EUID" -ne 0 ]; then
    echo "❌ Jalankan dengan sudo: sudo ./install.sh"
    exit 1
fi

echo "📦 Installing DM switch scripts to /usr/local/bin/..."
install -d -m 755 /usr/local/bin
install -m 755 -o root -g root scripts/switch-greetd /usr/local/bin/switch-greetd
install -m 755 -o root -g root scripts/switch-sddm /usr/local/bin/switch-sddm

echo ""
echo "✅ Install selesai."
echo ""
echo "🧪 Usage:"
echo "  sudo switch-greetd   # Switch to greetd (dms-greeter)"
echo "  sudo switch-sddm     # Switch to SDDM"
echo ""
echo "⚠️  Reboot untuk efek."
echo "🗑️  Uninstall: sudo ./uninstall.sh"
