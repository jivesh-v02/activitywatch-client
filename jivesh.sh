#!/bin/bash

set -e

echo "🚀 Setting up ActivityWatch Chrome extension (custom multi-client build)"

# Build the extension
cd "$(dirname "$0")"
cd aw-watcher-web

echo "🔨 Building extension..."
make build-chrome
cd ..

BUILD_DIR="$(pwd)/aw-watcher-web/build"

# Check for Chrome
if ! command -v google-chrome &> /dev/null; then
    echo "❌ Google Chrome is not installed. Please install Chrome first."
    exit 1
fi

echo ""
echo "📦 Extension built at: $BUILD_DIR"
echo ""
echo "📋 To install the extension:"
echo "1. Open Google Chrome"
echo "2. Go to chrome://extensions/"
echo "3. Enable 'Developer mode' (toggle in top right)"
echo "4. Click 'Load unpacked'"
echo "5. Select the directory: $BUILD_DIR"
echo ""
echo "🔧 After installation, click the ActivityWatch extension icon, then 'Settings', and fill in the following fields (all are required):"
echo "  - IP Address: LAN IP with dashes, e.g. 10-10-1-77"
echo "  - Username: Your system username, e.g. rcv"
echo "  - Hostname: Your system hostname, e.g. rcv-H610M-K-DDR4"
echo "  - (Other fields as needed)"
echo "  - Click 'Save'"
echo ""
echo "✅ The extension will now group browser, window, and afk data under the same Host in ActivityWatch web UI."
echo ""
echo "🔍 To verify:"
echo "1. Open the ActivityWatch web interface at your server URL."
echo "2. Look for a Host named: 10-10-1-77_rcv_rcv-H610M-K-DDR4 (or your values)"
echo "3. All watcher data (window, afk, web) should be grouped together."
echo ""
echo "If you have any issues, double-check the required fields and their format in the extension settings!"
echo ""
echo "Would you like to open Chrome extensions page now? (y/n): "
read -n 1 -r
if [[ $REPLY =~ ^[Yy]$ ]]; then
    google-chrome chrome://extensions/
fi 