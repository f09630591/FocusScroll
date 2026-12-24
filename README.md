# FocusScroll

[繁體中文](README.zh-TW.md) | **English**

A lightweight Windows utility for scrolling another monitor without switching focus.

## Features

- **Background Scrolling:** Control the opposite monitor without moving the mouse cursor.
- **Automatic Window Detection:** Selects the window with the largest overlapping area on the target monitor.
- **Unified Shortcut:** Use `Win + Mouse Wheel` to control the other monitor.
- **Short Video Navigation:** Supports short-video navigation on compatible platforms.
- **No Focus Switching:** Keeps the current foreground window active while controlling the other monitor.

## Requirements

- Windows 10 / Windows 11
- AutoHotkey v2 (only required for running or editing the `.ahk` source file)

## Usage

1. Download `DualMonitorScroll_v2.1_stable.exe` from the Releases page.
2. Run the executable.
3. Move your mouse to either monitor.
4. Use the following shortcuts:

| Shortcut | Action |
|---|---|
| `Win + Wheel Up` | Scroll up / Previous video |
| `Win + Wheel Down` | Scroll down / Next video |

The program automatically targets the opposite monitor.

## Project Files

- `DualMonitorScroll_v2.1_stable.ahk` — AutoHotkey v2 source code.
- `DualMonitorScroll_v2.1_stable.exe` — Compiled Windows executable.

## Version

Current version: **v2.1**

## License

This project is licensed under the [PolyForm Noncommercial License 1.0.0](LICENSE).

Noncommercial use, modification, and redistribution are permitted, provided that the required copyright notice and license terms are retained.
Commercial use is prohibited.
