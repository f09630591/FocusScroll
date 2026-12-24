
#Requires AutoHotkey v2.0
#SingleInstance Force

; 統一使用全螢幕座標系統
CoordMode "Mouse", "Screen"


TrayTip("Dual Monitor Scroll", "穩定性 v2.1 已啟動", 1)

; =================================
; Win + 滾輪
; =================================

#WheelUp::{
    ScrollOtherMonitor(120)
}

#WheelDown::{
    ScrollOtherMonitor(-120)
}
; =================================
; 跨螢幕背景滾輪
; =================================

ScrollOtherMonitor(delta) {

    if (MonitorGetCount() != 2)
        return

    MouseGetPos(&mx, &my)

    ; 判斷滑鼠所在螢幕
    current := 0

    Loop 2 {
        MonitorGet(A_Index, &l, &t, &r, &b)

        if (mx >= l && mx < r && my >= t && my < b) {
            current := A_Index
            break
        }
    }

    if (!current)
        return

    ; 取得另一個螢幕
    target := current = 1 ? 2 : 1
    MonitorGet(target, &tl, &tt, &tr, &tb)

    
; =================================
; 尋找目標螢幕上重疊面積最大的視窗
; =================================

bestHwnd := 0
bestArea := 0
bestTitle := ""
bestProcess := ""

for hwnd in WinGetList() {

    try {
        ; 排除不可見視窗
        if !(WinGetStyle("ahk_id " hwnd) & 0x10000000)
            continue

        ; 排除最小化視窗
        if (WinGetMinMax("ahk_id " hwnd) = -1)
            continue

        ; 排除桌面與工作列
        cls := WinGetClass("ahk_id " hwnd)

        if (cls = "Progman"
            || cls = "WorkerW"
            || cls = "Shell_TrayWnd"
            || cls = "Shell_SecondaryTrayWnd")
            continue

        ; 排除腳本本身
        process := WinGetProcessName("ahk_id " hwnd)

        if (process = "AutoHotkey.exe"
            || process = "AutoHotkey64.exe"
            || process = "AutoHotkey32.exe")
            continue

        WinGetPos(&x, &y, &w, &h, "ahk_id " hwnd)

        if (w <= 0 || h <= 0)
            continue

        ; 計算與目標螢幕的重疊面積
        area := Max(0, Min(x+w,tr)-Max(x,tl))
              * Max(0, Min(y+h,tb)-Max(y,tt))

	; 必須實際與目標螢幕有重疊
	if (area <= 0)
   	    continue
        
	if (area > bestArea) {
            bestArea := area
            bestHwnd := hwnd
            bestTitle := WinGetTitle("ahk_id " hwnd)
            bestProcess := process
        }
    }
}

if (!bestHwnd)
    return


    ; =================================
    ; 計算目標螢幕內的訊息座標
    ; =================================

    WinGetPos(&ex, &ey, &ew, &eh, "ahk_id " bestHwnd)

    il := Max(ex, tl)
    it := Max(ey, tt)
    ir := Min(ex + ew, tr)
    ib := Min(ey + eh, tb)

    tx := il + Floor((ir - il) / 2)
    ty := it + Floor((ib - it) / 2)

    ; WM_MOUSEWHEEL
    lParam := ((ty & 0xFFFF) << 16) | (tx & 0xFFFF)
    wParam := (delta & 0xFFFF) << 16

    ; =================================
    ; 傳送背景滾輪訊息
    ; =================================

    try {
        PostMessage(
            0x20A,
            wParam,
            lParam,
            ,
            "ahk_id " bestHwnd
        )

                WinGetPos(&wx, &wy, &ww, &wh, "ahk_id " bestHwnd)

        
    }
}
