# FocusScroll

**繁體中文** | [English](README.md)

一款輕量級 Windows 工具，可在不切換操作焦點的情況下，控制另一台螢幕的內容捲動。

## 功能特色

- **跨螢幕背景滾動：** 不需要移動滑鼠，即可控制另一個螢幕上的視窗。
- **自動視窗偵測：** 自動尋找目標螢幕上重疊面積最大的視窗。
- **統一快捷鍵：** 使用 `Win + 滑鼠滾輪` 控制另一個螢幕。
- **短影音切換：** 支援相容短影音平台的影片切換操作。
- **不切換視窗焦點：** 操作另一個螢幕時，保留目前的前景視窗。

## 系統需求

- Windows 10 / Windows 11
- AutoHotkey v2（只有執行或修改 `.ahk` 原始碼時才需要）

## 使用方式

1. 前往 GitHub 的 Releases 頁面下載 `DualMonitorScroll_v2.1_stable.exe`。
2. 執行程式。
3. 將滑鼠移至任一螢幕。
4. 使用以下快捷鍵：

| 快捷鍵 | 功能 |
|---|---|
| `Win + 滑鼠滾輪向上` | 向上滾動／切換上一部影片 |
| `Win + 滑鼠滾輪向下` | 向下滾動／切換下一部影片 |

程式會自動偵測滑鼠所在螢幕，並控制另一個螢幕上的視窗。

## 專案檔案

- `DualMonitorScroll_v2.1_stable.ahk`：AutoHotkey v2 原始程式碼。
- `DualMonitorScroll_v2.1_stable.exe`：編譯後的 Windows 執行檔。

## 版本資訊

目前版本：**v2.1**

## 授權條款

本專案採用 [PolyForm Noncommercial License 1.0.0](LICENSE)。

允許非商業用途的使用、修改與散布，但須保留原作者聲明及授權條款。
禁止商業用途。