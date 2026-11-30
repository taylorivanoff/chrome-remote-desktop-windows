# Chrome Remote Desktop for Windows

[![Release](https://img.shields.io/github/v/release/taylorivanoff/chrome-remote-desktop-windows)](https://github.com/taylorivanoff/chrome-remote-desktop-windows/releases)
[![Downloads](https://img.shields.io/github/downloads/taylorivanoff/chrome-remote-desktop-windows/total)](https://github.com/taylorivanoff/chrome-remote-desktop-windows/releases)
[![License](https://img.shields.io/github/license/taylorivanoff/chrome-remote-desktop-windows)](LICENSE)

Chrome Remote Desktop desktop app for Windows. Loads remotedesktop.google.com in a native Tauri / WebView2 shell.

## Features

- **System tray** - close hides to tray; left-click toggles the window
- **Chrome user-agent** - desktop web session compatibility
- **Cookie persistence** - stay signed in across restarts
- **Start with Windows** - installer registers a login item

## Installation

1. Download the latest installer from [Releases](https://github.com/taylorivanoff/chrome-remote-desktop-windows/releases)
2. Run the installer (WebView2 Runtime is used if already installed; otherwise the bootstrapper downloads it)
3. Sign in with your Google account

## Security & authentication

This app is **not affiliated with Google**. It is an unofficial desktop wrapper around Google's web UI.

- You sign in on Google's own pages inside the WebView2 window
- Your password is never collected by this app
- Session cookies for Google domains are stored under this app's `%APPDATA%` folder only

## Development

Requires Rust (MSVC), WebView2, and Bun. Sibling crate [`tauri-tray-base`](https://github.com/taylorivanoff/tauri-tray-base) must sit at `../../tauri-tray-base` relative to this repo.

```bash
bun install
bun run icon          # regenerate icons from icon.png
bun run dev
```

### Release build

```bash
bun run release
```

Installer output: `src-tauri/target/release/bundle/nsis/`

## License

[MIT](LICENSE)
