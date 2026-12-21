![CI](https://github.com/hewigovens/StagedLauncher/actions/workflows/ci.yml/badge.svg)
![Release](https://img.shields.io/github/v/release/hewigovens/stagedlauncher)

```bash

   _____ _                       _   _                            _
  / ____| |                     | | | |                          | |
 | (___ | |_ __ _  __ _  ___  __| | | |     __ _ _   _ _ __   ___| |__   ___ _ __
  \___ \| __/ _` |/ _` |/ _ \/ _` | | |    / _` | | | | '_ \ / __| '_ \ / _ \ '__|
  ____) | || (_| | (_| |  __/ (_| | | |___| (_| | |_| | | | | (__| | | |  __/ |
 |_____/ \__\__,_|\__, |\___|\__,_| |______\__,_|\__,_|_| |_|\___|_| |_|\___|_|
                   __/ |
                  |___/
```

A macOS utility with staged startup support. Manage startup applications and improve system performance by delaying app launches.

## Features

- Native SwiftUI interface
- Per-app launch delay: none, 30 seconds, or 1, 2, 3, 5 or 10 minutes (new apps default to 3 minutes)
- See which apps are running by looking for a green dot
- Right-click a stopped app and choose **Launch Now** to open it without changing its login delay
- Enable/disable individual apps
- Add apps from running apps or manually select

Requires macOS 14.6 or later.

Website: https://hewigovens.github.io/StagedLauncher/

## Install

### Homebrew

```bash
brew tap hewigovens/tap
brew install --cask staged-launcher
```

### Download

Download the zipped app from the [latest release](https://github.com/hewigovens/StagedLauncher/releases/latest).

## Usage

1. Launch Staged Launcher
2. Click "+" to add an app
3. Set a startup delay
4. Enable/disable items with the toggle

<img src="./docs/assets/main_window.png" alt="Staged Launcher showing six apps with individual delays and green dots next to running apps" width="100%">

## Privacy

Staged Launcher keeps your app list, launch delays, and preferences on your Mac.
It reads the names and icons of running apps so you can choose which ones to add.
The app does not collect or transmit personal data, use analytics, or track you.
You can remove an app from your list at any time.

For privacy questions, email [hi@hewig.dev](mailto:hi@hewig.dev).

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

Source available under BSL 1.1 — free to use, modify, and redistribute; paid app store distribution requires permission. Converts to Apache-2.0 on 2030-03-23. See [LICENSE](License).
