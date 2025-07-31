# ActivityWatch Chrome Extension - Custom Server Configuration

This is a modified version of the ActivityWatch Chrome extension that allows you to connect to a custom ActivityWatch server instead of the default localhost:5600.

## Problem Solved

The original ActivityWatch Chrome extension only connects to `localhost:5600`, but in your setup:
- **Server**: Running on `10.10.1.49:5600`
- **Client**: Your device at `10.10.1.77`

This modified extension allows you to configure the server URL to connect to your remote ActivityWatch server.

## What Was Modified

1. **`aw-watcher-web/src/background/client.ts`**: Modified to accept custom server URL
2. **`aw-watcher-web/src/background/main.ts`**: Updated to handle async client initialization
3. **`aw-watcher-web/src/settings/index.html`**: Added server URL configuration field
4. **`aw-watcher-web/src/settings/main.ts`**: Added server URL save/restore functionality

## Installation Instructions

### Option 1: Using the Installation Script

1. Run the installation script:
   ```bash
   ./install-extension.sh
   ```

2. Follow the on-screen instructions to install the extension in Chrome.

### Option 2: Manual Installation

1. **Build the extension** (if not already done):
   ```bash
   cd aw-watcher-web
   make build-chrome
   ```

2. **Install in Chrome**:
   - Open Google Chrome
   - Go to `chrome://extensions/`
   - Enable "Developer mode" (toggle in top right)
   - Click "Load unpacked"
   - Select the directory: `aw-watcher-web/build`

## Configuration

After installing the extension:

1. **Click on the ActivityWatch extension icon** in your browser toolbar
2. **Click "Settings"**
3. **Configure the following**:
   - **Server URL**: `http://10.10.1.49:5600`
   - **IP Address**: Your client IP (e.g., `10.10.1.77`)
   - **Username**: Your username (e.g., `rcv`)
   - **Hostname**: Your device name (e.g., `rcv-H610M-K-DDR4`)
   - **Browser**: Select your browser (Chrome, Firefox, etc.)
4. **Click "Save"**

## Bucket Naming Convention

The browser extension will now use the following bucket name format (to match other watchers):

```
aw-watcher-web-chrome_<ip>_<username>_<hostname>
```

For example:
```
aw-watcher-web-chrome_10-10-1-77_rcv_rcv-H610M-K-DDR4
```

## Verification

To verify the extension is working correctly:

1. **Open the ActivityWatch web interface**: `http://10.10.1.49:5600`
2. **Look for a bucket** named `aw-watcher-web-chrome_your-hostname`
3. **Check the data**: You should see actual browser activity instead of "unknown"

## Troubleshooting

### Extension shows "unknown" data
- Check that the Server URL is correctly set to `http://10.10.1.49:5600`
- Verify your ActivityWatch server is running and accessible
- Check browser console for connection errors

### Extension doesn't connect
- Ensure your server at `10.10.1.49:5600` is running
- Check firewall settings - port 5600 should be open
- Verify network connectivity between your device and the server

### Extension not appearing in Chrome
- Make sure you enabled "Developer mode" in Chrome extensions
- Try reloading the extension from `chrome://extensions/`
- Check that all files are present in the `build` directory

## Files Modified

- `aw-watcher-web/src/background/client.ts` - Server URL configuration
- `aw-watcher-web/src/background/main.ts` - Async client handling
- `aw-watcher-web/src/settings/index.html` - Settings UI
- `aw-watcher-web/src/settings/main.ts` - Settings logic

## Building from Source

If you need to rebuild the extension:

```bash
cd aw-watcher-web
make build-chrome
```

The built extension will be in `aw-watcher-web/build/` directory.

## Support

If you encounter issues:
1. Check the browser console for error messages
2. Verify your ActivityWatch server is running and accessible
3. Ensure the server URL is correctly configured in the extension settings 