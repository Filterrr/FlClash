<div align="center">
  <img src="assets/images/icon.png" alt="FlClash app icon" width="104" />
  <h1>FlClash</h1>
  <p><strong>A clean, cross-platform Clash.Meta client.</strong><br />Manage your proxy profiles with a clear, adaptive interface.</p>
  <p>
    <a href="https://github.com/Filterrr/FlClash/releases"><img alt="GitHub release" src="https://img.shields.io/github/v/release/Filterrr/FlClash?style=for-the-badge&logo=github&label=Release"></a>
    <a href="https://github.com/Filterrr/FlClash/releases"><img alt="Downloads" src="https://img.shields.io/github/downloads/Filterrr/FlClash/total?style=for-the-badge&logo=github"></a>
    <a href="LICENSE"><img alt="License" src="https://img.shields.io/github/license/Filterrr/FlClash?style=for-the-badge"></a>
  </p>
  <p><a href="README_zh_CN.md">简体中文</a> · <a href="https://t.me/FlClash">Telegram</a></p>
</div>

## A quick look

<div align="center">
  <img src="snapshots/desktop.gif" alt="FlClash desktop interface" width="62%" />
  &nbsp;&nbsp;
  <img src="snapshots/mobile.gif" alt="FlClash mobile interface" width="27%" />
</div>

<p align="center"><sub>Desktop and mobile interfaces · The screenshots are animated previews.</sub></p>

## What is FlClash?

FlClash is an open-source proxy client based on **Clash.Meta**. It brings desktop and mobile together in one app, with an adaptive interface inspired by Material You—without ads.

### Highlights

- **One app, multiple platforms** — Android, Windows, macOS, and Linux.
- **Adaptive, familiar UI** — Material You-inspired design, multiple themes, and dark mode.
- **Manage profiles with ease** — Import subscription links and organize your proxy configuration.
- **Sync your data** — WebDAV support helps keep app data in sync.

## Download

Get the latest build from **[GitHub Releases](https://github.com/Filterrr/FlClash/releases)**. Check the release notes for platform-specific packages and changes.

For the upstream F-Droid listing, see [FlClash on F-Droid](https://chen08209.github.io/FlClash-fdroid-repo/repo?fingerprint=789D6D32668712EF7672F9E58DEEB15FBD6DCEEC5AE7A4371EA72F2AAE8A12FD).

## Getting started

1. Install the package for your platform from [Releases](https://github.com/Filterrr/FlClash/releases).
2. Open FlClash and import a profile using its subscription link or configuration file.
3. Select a proxy and start the client.

### Android automation intents

Android apps can control the client with these broadcast actions:

```text
com.follow.clash.action.START
com.follow.clash.action.STOP
com.follow.clash.action.CHANGE
```

## Build from source

### Requirements

- Flutter and Dart (compatible with the SDK constraint in [`pubspec.yaml`](pubspec.yaml))
- Go toolchain
- Platform build tools; Android builds also require Android SDK and NDK

Initialize submodules before building:

```bash
git submodule update --init --recursive
```

Then run the platform build script from the repository root:

```bash
# Android
dart setup.dart android

# Windows
dart setup.dart windows --arch amd64

# Linux
dart setup.dart linux --arch amd64

# macOS
dart setup.dart macos --arch arm64
```

Use `--arch arm64` or `--arch amd64` where supported. Windows builds require Windows; macOS builds require macOS. Linux builds need GTK, app-indicator, keybinder, and packaging tools; the setup script installs these system dependencies. For Android, install the Android SDK/NDK and configure `ANDROID_NDK` as required by your environment.

## Support the project

If FlClash is useful to you, consider leaving a ⭐ on GitHub. For questions and community updates, visit the [Telegram channel](https://t.me/FlClash).

---

<div align="center"><sub>Open source · Ad-free · Built for desktop and mobile</sub></div>
