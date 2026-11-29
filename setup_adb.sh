#!/bin/bash

# Script untuk setup ADB path dan connect Android device via wireless

echo "🔍 Mencari ADB..."

# Cek Flutter SDK
FLUTTER_PATH=$(which flutter)
if [ ! -z "$FLUTTER_PATH" ]; then
    FLUTTER_DIR=$(dirname $(dirname "$FLUTTER_PATH"))
    ADB_PATH="$FLUTTER_DIR/bin/cache/dart-sdk/bin/adb"
    
    if [ -f "$ADB_PATH" ]; then
        echo "✅ ADB ditemukan di Flutter SDK"
        export PATH="$FLUTTER_DIR/bin/cache/dart-sdk/bin:$PATH"
    fi
fi

# Cek Android SDK (jika ada)
if [ -d "$HOME/Library/Android/sdk" ]; then
    ANDROID_SDK="$HOME/Library/Android/sdk"
    ADB_PATH="$ANDROID_SDK/platform-tools/adb"
    
    if [ -f "$ADB_PATH" ]; then
        echo "✅ ADB ditemukan di Android SDK"
        export PATH="$ANDROID_SDK/platform-tools:$PATH"
    fi
fi

# Cek apakah ADB sekarang tersedia
if command -v adb &> /dev/null; then
    echo "✅ ADB siap digunakan!"
    echo ""
    echo "📱 Device yang terhubung:"
    adb devices
    echo ""
    echo "💡 Untuk connect device via wireless:"
    echo "   1. Aktifkan Wireless debugging di Android device"
    echo "   2. Pair device: adb pair <IP>:<PORT>"
    echo "   3. Connect: adb connect <IP>:<PORT>"
    echo ""
    echo "   Contoh:"
    echo "   adb pair 192.168.1.100:12345"
    echo "   adb connect 192.168.1.100:37095"
else
    echo "❌ ADB tidak ditemukan"
    echo ""
    echo "💡 Install Android SDK Platform Tools:"
    echo "   https://developer.android.com/studio/releases/platform-tools"
    echo ""
    echo "   Atau install via Homebrew:"
    echo "   brew install --cask android-platform-tools"
fi
