#!/bin/bash

echo "🔧 Installing modified ActivityWatch Chrome extension..."

# Check if Chrome is installed
if ! command -v google-chrome &> /dev/null; then
    echo "❌ Google Chrome is not installed. Please install Chrome first."
    exit 1
fi

# Get the current directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BUILD_DIR="$SCRIPT_DIR/aw-watcher-web/build"

# Check if build directory exists
if [ ! -d "$BUILD_DIR" ]; then
    echo "❌ Build directory not found. Please run 'make build-chrome' in aw-watcher-web directory first."
    exit 1
fi

echo "📦 Extension files found in: $BUILD_DIR"

# Instructions for manual installation
echo ""
echo "📋 To install the modified ActivityWatch extension:"
echo ""
echo "1. Open Google Chrome"
echo "2. Go to chrome://extensions/"
echo "3. Enable 'Developer mode' (toggle in top right)"
echo "4. Click 'Load unpacked'"
echo "5. Select the directory: $BUILD_DIR"
echo ""
echo "🔧 After installation, configure the extension:"
echo "1. Click on the ActivityWatch extension icon"
echo "2. Click 'Settings'"
echo "3. Set Server URL to: http://10.10.1.49:5600"
echo "4. Set Hostname to your device name (e.g., your-computer-name)"
echo "5. Click 'Save'"
echo ""
echo "✅ The extension will now connect to your ActivityWatch server at 10.10.1.49:5600"
echo ""
echo "🔍 To verify it's working:"
echo "1. Open the ActivityWatch web interface at http://10.10.1.49:5600"
echo "2. Look for a bucket named 'aw-watcher-web-chrome_your-hostname'"
echo "3. You should see browser activity data instead of 'unknown'"
echo ""

# Optional: Open Chrome extensions page
read -p "Would you like to open Chrome extensions page now? (y/n): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    google-chrome chrome://extensions/
fi 