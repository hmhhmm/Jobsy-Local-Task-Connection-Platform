#!/bin/bash

# Jobsy App Runner Script
echo "🚀 Jobsy - Community Task Marketplace"
echo "======================================"

# Check if Flutter is installed
if ! command -v flutter &> /dev/null; then
    echo "❌ Flutter is not installed. Please install Flutter first."
    exit 1
fi

# Get available devices
echo "📱 Available devices:"
flutter devices

echo ""
echo "🎯 Choose your platform:"
echo "1. iOS Device (iPhone)"
echo "2. macOS Desktop"
echo "3. Web Browser (Chrome)"
echo "4. List all devices"
echo "5. Exit"

read -p "Enter your choice (1-5): " choice

case $choice in
    1)
        echo "📱 Running on iOS device..."
        flutter run -d 00008120-001E09E636D2201E
        ;;
    2)
        echo "🖥️  Running on macOS..."
        flutter run -d macos
        ;;
    3)
        echo "🌐 Running on web browser..."
        flutter run -d chrome
        ;;
    4)
        echo "📋 Available devices:"
        flutter devices
        ;;
    5)
        echo "👋 Goodbye!"
        exit 0
        ;;
    *)
        echo "❌ Invalid choice. Please try again."
        exit 1
        ;;
esac
