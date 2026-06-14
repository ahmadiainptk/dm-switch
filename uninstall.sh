#!/bin/bash
# uninstall.sh - Hapus dm-switch
# Usage: sudo ./uninstall.sh

set -e

if [ "$EUID" -ne 0 ]; then
    echo "❌ Jalankan dengan sudo: sudo ./uninstall.sh"
    exit 1
fi

echo "🗑️  Removing dm-switch components..."

rm -f /usr/local/bin/switch-greetd
echo "  ✓ /usr/local/bin/switch-greetd"

rm -f /usr/local/bin/switch-sddm
echo "  ✓ /usr/local/bin/switch-sddm"

echo ""
echo "✅ Uninstall selesai."
echo "ℹ️  Display manager tidak diubah — masih pakai setting sebelum uninstall."
