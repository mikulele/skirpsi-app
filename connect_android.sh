#!/bin/bash

# Script untuk connect Android device via wireless debugging
# Usage: ./connect_android.sh <IP>:<PORT>

# Set ADB path
ADB_PATH="/Users/octamiraz/Library/Android/sdk/platform-tools/adb"

# Check if ADB exists
if [ ! -f "$ADB_PATH" ]; then
    echo "❌ ADB tidak ditemukan di: $ADB_PATH"
    echo "💡 Install Android SDK Platform Tools terlebih dahulu"
    exit 1
fi

# Check if IP:PORT provided
if [ -z "$1" ]; then
    echo "📱 Android Wireless Debugging Helper"
    echo ""
    echo "Usage:"
    echo "  ./connect_android.sh <IP>:<PORT>"
    echo ""
    echo "Contoh:"
    echo "  ./connect_android.sh 192.168.1.100:37095"
    echo ""
    echo "📋 Langkah-langkah:"
    echo "1. Aktifkan Wireless debugging di Android device"
    echo "2. Pair device: $ADB_PATH pair <IP>:<PORT>"
    echo "3. Connect: $ADB_PATH connect <IP>:<PORT>"
    echo ""
    echo "Device yang terhubung:"
    "$ADB_PATH" devices
    exit 0
fi

IP_PORT=$1

echo "🔌 Connecting to $IP_PORT..."

# Try to connect
"$ADB_PATH" connect "$IP_PORT"

# Check connection
sleep 2
echo ""
echo "📱 Device yang terhubung:"
"$ADB_PATH" devices

echo ""
echo "✅ Selesai! Cek dengan: flutter devices"
