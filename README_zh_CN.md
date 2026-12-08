<div align="center">
  <img src="assets/images/icon.png" alt="FlClash 应用图标" width="104" />
  <h1>FlClash</h1>
  <p><strong>简洁、跨平台的 Clash.Meta 客户端</strong><br />用清晰直观的界面管理代理配置。</p>
  <p>
    <a href="https://github.com/Filterrr/FlClash/releases"><img alt="GitHub 最新版本" src="https://img.shields.io/github/v/release/Filterrr/FlClash?style=for-the-badge&logo=github&label=Release"></a>
    <a href="https://github.com/Filterrr/FlClash/releases"><img alt="下载量" src="https://img.shields.io/github/downloads/Filterrr/FlClash/total?style=for-the-badge&logo=github"></a>
    <a href="LICENSE"><img alt="许可证" src="https://img.shields.io/github/license/Filterrr/FlClash?style=for-the-badge"></a>
  </p>
  <p><a href="README.md">English</a> · <a href="https://t.me/FlClash">Telegram 社区</a></p>
</div>

## 先看一眼

<div align="center">
  <img src="snapshots/desktop.gif" alt="FlClash 桌面端界面" width="62%" />
  &nbsp;&nbsp;
  <img src="snapshots/mobile.gif" alt="FlClash 移动端界面" width="27%" />
</div>

<p align="center"><sub>桌面端与移动端界面预览 · 图片为动态演示</sub></p>

## FlClash 是什么？

FlClash 是一款基于 **Clash.Meta** 的开源代理客户端，覆盖桌面与移动平台。界面采用 Material You 风格并针对不同屏幕尺寸自适应，简洁易用、无广告。

### 主要特点

- **多平台使用**：支持 Android、Windows、macOS 和 Linux。
- **清爽自适应界面**：Material You 风格、多种主题与深色模式。
- **方便管理配置**：支持导入订阅链接与管理代理配置。
- **跨设备同步**：支持通过 WebDAV 同步应用数据。

## 下载

前往 **[GitHub Releases](https://github.com/Filterrr/FlClash/releases)** 获取适用于各平台的最新版本，并查看对应的版本说明。

也可以查看上游的 [F-Droid 页面](https://chen08209.github.io/FlClash-fdroid-repo/repo?fingerprint=789D6D32668712EF7672F9E58DEEB15FBD6DCEEC5AE7A4371EA72F2AAE8A12FD)。

## 快速开始

1. 从 [Releases](https://github.com/Filterrr/FlClash/releases) 下载并安装对应平台的版本。
2. 启动 FlClash，通过订阅链接或配置文件导入配置。
3. 选择代理并启动客户端。

### Android 自动化 Intent

Android 应用可通过以下广播 action 控制客户端：

```text
com.follow.clash.action.START
com.follow.clash.action.STOP
com.follow.clash.action.CHANGE
```

## 从源码构建

### 环境要求

- Flutter 与 Dart（版本约束见 [`pubspec.yaml`](pubspec.yaml)）
- Go 工具链
- 对应平台的构建工具；构建 Android 版本还需要 Android SDK 和 NDK

先初始化子模块：

```bash
git submodule update --init --recursive
```

在仓库根目录运行对应平台的构建脚本：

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

支持指定时使用 `--arch arm64` 或 `--arch amd64`。Windows、macOS 构建分别需要在对应系统上执行。Linux 构建需要 GTK、app-indicator、keybinder 及打包工具；构建脚本会安装这些系统依赖。Android 构建还需安装 SDK/NDK，并按本机环境配置 `ANDROID_NDK`。

## 支持项目

如果 FlClash 对你有帮助，欢迎在 GitHub 点亮 ⭐。问题交流与项目动态请关注 [Telegram 社区](https://t.me/FlClash)。

---

<div align="center"><sub>开源 · 无广告 · 覆盖桌面与移动平台</sub></div>
