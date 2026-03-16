#!/bin/bash

export PATH="$HOME/Projects/flutter/bin:$PATH"

echo "Starting School Management Flutter App..."
cd school_management_flutter

if [ ! -d ".dart_tool" ]; then
    echo "Getting dependencies..."
    flutter pub get
fi

echo "Choose platform:"
echo "1) Web (Chrome)"
echo "2) Linux Desktop"
echo "3) Android"
echo "4) iOS"
read -p "Enter choice [1-4]: " choice

case $choice in
    1)
        echo "Starting on Web..."
        flutter run -d chrome
        ;;
    2)
        echo "Starting on Linux..."
        flutter run -d linux
        ;;
    3)
        echo "Starting on Android..."
        flutter run -d android
        ;;
    4)
        echo "Starting on iOS..."
        flutter run -d ios
        ;;
    *)
        echo "Invalid choice. Starting on Web by default..."
        flutter run -d chrome
        ;;
esac
