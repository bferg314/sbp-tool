# Steam Browser Protocol Tools
## Complete Package - Choose Your Adventure!

> **Disclaimer:** This is an unofficial tool for using Steam's browser protocol. This is NOT the official Steam Browser Protocol documentation. For official documentation, visit: https://developer.valvesoftware.com/wiki/Steam_browser_protocol

This package contains **three different ways** to use Steam browser protocol commands with keyboard shortcuts. Pick the one that works best for you!

---

## What's Included

### Option 1: Flow Launcher Plugin (Recommended)
**Files:**
- `plugin.json` - Plugin configuration
- `main.py` - Main plugin logic
- `Install-Plugin.ps1` - Automatic installer

**Best for:** People who already use or are willing to use Flow Launcher

**Pros:**
- Fastest access (just type `sbp` + command)
- Fuzzy search
- Most polished experience
- Visual feedback

**Get Started:** Read `README.md` and run `Install-Plugin.ps1`

---

### Option 2: Standalone PowerShell Script
**File:** `SteamProtocol.ps1`

**Best for:** 
- People who don't want to install Flow Launcher
- Command-line enthusiasts
- Creating custom shortcuts/aliases

**Pros:**
- No dependencies
- Easy to customize
- Can be integrated anywhere (shortcuts, Stream Deck, voice commands)

**Get Started:** Read `QUICK_START.md` section on PowerShell

---

### Option 3: AutoHotkey Script
**File:** `steam-hotkeys.ahk`

**Best for:**
- People who want dedicated global hotkeys
- AutoHotkey v2 users
- Want tray icon menu

**Pros:**
- System-wide hotkeys
- Always running in background
- Tray menu for quick access
- Most customizable

**Get Started:** Read `QUICK_START.md` section on AutoHotkey

---

## Quick Start

### Absolute Fastest Way
1. Install Flow Launcher from https://www.flowlauncher.com/
2. Run `Install-Plugin.ps1`
3. Press `Alt+Space`, type `sbp online`
4. Done!

### Simplest No-Install Way
1. Open PowerShell
2. Navigate to this folder
3. Run: `.\SteamProtocol.ps1 bigpicture`
4. Done!

---

## Documentation

- **README.md** - Flow Launcher plugin documentation
- **QUICK_START.md** - Comprehensive guide for all three options
- **ICON_INSTRUCTIONS.txt** - How to add an icon to the plugin

---

## Most Popular Commands

```
online       - Set status to Online
away         - Set status to Away  
busy         - Set status to Busy
bigpicture   - Open Big Picture Mode (also: bp)
friends      - Open Friends List
store        - Open Steam Store
downloads    - View Downloads
library      - Open Game Library
settings     - Open Settings
console      - Open Developer Console
```

---

## Pro Tips

1. **Mix and Match:** Use Flow Launcher for most commands, but AHK hotkeys for your 2-3 most frequent actions

2. **Morning Routine:** Create a script that sets you online and opens friends list automatically

3. **Gaming Mode:** One hotkey that sets status to Busy + opens Big Picture

4. **Stream Deck:** Use the PowerShell script with Stream Deck buttons

---

## Which Should I Choose?

**Choose Flow Launcher Plugin if:**
- You like keyboard launchers (like Alfred, Spotlight, etc.)
- You want the smoothest experience
- You search for things often with keyboard

**Choose PowerShell Script if:**
- You want minimal dependencies
- You're comfortable with command line
- You want to integrate with other tools/scripts

**Choose AutoHotkey if:**
- You want dedicated hotkeys that work anywhere
- You prefer background tools
- You want a tray icon menu

**Or use all three!** They work great together.

---

## Customization

All three options are easy to customize:

- **Flow Launcher:** Edit `main.py` and add to the `commands` dictionary
- **PowerShell:** Edit `SteamProtocol.ps1` and add to the `$commands` hashtable  
- **AutoHotkey:** Edit `steam-hotkeys.ahk` and add new hotkey definitions

---

## Need Help?

Check `QUICK_START.md` for:
- Detailed installation instructions
- Troubleshooting
- Advanced usage examples
- Keyboard shortcut setup

---

## Steam Protocol Reference

Full list of Steam browser protocol commands:
https://developer.valvesoftware.com/wiki/Steam_browser_protocol

---

**Created by Bryan** | **License:** Free to use and modify!

Enjoy your new Steam shortcuts!
