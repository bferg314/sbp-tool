; Steam Browser Protocol Hotkeys
; AutoHotkey v2 script for quick Steam commands
;
; Disclaimer: This is an unofficial tool. For official Steam Browser Protocol docs:
; https://developer.valvesoftware.com/wiki/Steam_browser_protocol
; 
; Installation:
; 1. Install AutoHotkey v2 from https://www.autohotkey.com/
; 2. Save this file as steam-hotkeys.ahk
; 3. Double-click to run
; 4. (Optional) Add to Startup folder for auto-launch
;
; Hotkey syntax:
; ^ = Ctrl
; ! = Alt
; + = Shift
; # = Win key
;
; Customize the hotkeys below to your preference!

#Requires AutoHotkey v2.0
SendMode("Input")
SetWorkingDir(A_ScriptDir)

; ====================
; STATUS HOTKEYS
; ====================

; Ctrl+Alt+1 = Online
^!1::Run("steam://friends/status/online")

; Ctrl+Alt+2 = Away
^!2::Run("steam://friends/status/away")

; Ctrl+Alt+3 = Busy
^!3::Run("steam://friends/status/busy")

; Ctrl+Alt+4 = Invisible
^!4::Run("steam://friends/status/invisible")

; ====================
; NAVIGATION HOTKEYS
; ====================

; Ctrl+Alt+B = Big Picture
^!b::Run("steam://open/bigpicture")

; Ctrl+Alt+F = Friends List
^!f::Run("steam://open/friends")

; Ctrl+Alt+L = Library
^!l::Run("steam://open/games")

; Ctrl+Alt+D = Downloads
^!d::Run("steam://open/downloads")

; Ctrl+Alt+S = Store
^!s::Run("steam://store")

; ====================
; QUICK ACCESS
; ====================

; Ctrl+Alt+C = Console
^!c::Run("steam://open/console")

; Ctrl+Alt+P = Profile
^!p::Run("steam://url/SteamIDMyProfile")

; Win+Alt+S = Settings
#!s::Run("steam://open/settings")

; ====================
; SYSTEM
; ====================

; Ctrl+Shift+Alt+E = Exit Steam
^+!e:: {
    result := MsgBox("Are you sure you want to exit Steam?", "Exit Steam", "YesNo")
    if (result = "Yes")
        Run("steam://exit")
}

; ====================
; CUSTOM FUNCTIONS
; ====================

; Gaming Mode - Sets status to Busy and opens Big Picture
; Ctrl+Win+G
^#g:: {
    Run("steam://friends/status/busy")
    Sleep(500)
    Run("steam://open/bigpicture")
}

; Work Mode - Sets status to Away and closes Big Picture
; Ctrl+Win+W
^#w::Run("steam://friends/status/away")

; ====================
; TRAY MENU
; ====================

; Add custom tray menu
A_TrayMenu.Delete()
A_TrayMenu.Add("Steam Online", MenuOnline)
A_TrayMenu.Add("Steam Away", MenuAway)
A_TrayMenu.Add("Steam Busy", MenuBusy)
A_TrayMenu.Add("Steam Offline", MenuOffline)
A_TrayMenu.Add()
A_TrayMenu.Add("Big Picture", MenuBigPicture)
A_TrayMenu.Add("Friends List", MenuFriends)
A_TrayMenu.Add()
A_TrayMenu.Add("Edit Script", MenuEdit)
A_TrayMenu.Add("Reload Script", MenuReload)
A_TrayMenu.Add("Exit", MenuExit)

MenuOnline(*) {
    Run("steam://friends/status/online")
}

MenuAway(*) {
    Run("steam://friends/status/away")
}

MenuBusy(*) {
    Run("steam://friends/status/busy")
}

MenuOffline(*) {
    Run("steam://friends/status/offline")
}

MenuBigPicture(*) {
    Run("steam://open/bigpicture")
}

MenuFriends(*) {
    Run("steam://open/friends")
}

MenuEdit(*) {
    Edit()
}

MenuReload(*) {
    Reload()
}

MenuExit(*) {
    ExitApp()
}

; ====================
; STARTUP MESSAGE
; ====================

; Show a tooltip on startup
ToolTip("Steam Hotkeys Loaded! Right-click tray icon for menu.")
SetTimer(() => ToolTip(), -3000)

; ====================
; ADD YOUR OWN HOTKEYS BELOW
; ====================

; Example: Ctrl+Alt+M for Music Player
; ^!m::Run("steam://open/music")
