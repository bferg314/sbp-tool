# Quick Start Guide

> **Disclaimer:** This is an unofficial tool. For official Steam Browser Protocol documentation, visit: https://developer.valvesoftware.com/wiki/Steam_browser_protocol

Choose your preferred method of using Steam Browser Protocol commands!

## Option 1: Flow Launcher Plugin (Recommended)

Best for: Quick access via keyboard launcher

### Installation

1. Run the installer:
   ```powershell
   .\Install-Plugin.ps1
   ```

2. Restart Flow Launcher (or type `restart flow` in Flow Launcher)

3. Start using it with `sbp`!

### Usage Examples
- `Alt+Space` (opens Flow Launcher)
- Type: `sbp online` → Sets status to online
- Type: `sbp bp` → Opens Big Picture mode
- Type: `sbp friends` → Opens friends list

---

## Option 2: Standalone PowerShell Script

Best for: Direct PowerShell access, custom shortcuts, or if you don't use Flow Launcher

### Setup

1. Place `SteamProtocol.ps1` in a convenient location (e.g., `C:\Scripts\`)

2. Use it from PowerShell:
   ```powershell
   .\SteamProtocol.ps1 online
   .\SteamProtocol.ps1 bigpicture
   ```

### Create Keyboard Shortcuts (Windows)

#### Method A: Using the Included AutoHotkey Script

1. Install AutoHotkey v2 from https://www.autohotkey.com/

2. Run the included `steam-hotkeys.ahk` script
   - Double-click to run
   - Right-click tray icon for menu
   - Add to Windows Startup folder for auto-start

3. Use the pre-configured hotkeys:
   - `Ctrl+Alt+1/2/3/4` = Status changes
   - `Ctrl+Alt+B` = Big Picture
   - `Ctrl+Alt+F` = Friends
   - See the .ahk file for all hotkeys!

#### Method B: Using AutoHotkey with PowerShell Script

1. Install AutoHotkey v2 from https://www.autohotkey.com/

2. Create a custom script (e.g., `steam-shortcuts.ahk`):
   ```ahk
   ; Ctrl+Alt+1 = Set Online
   ^!1::Run("powershell.exe -WindowStyle Hidden -Command C:\Scripts\SteamProtocol.ps1 online")
   
   ; Ctrl+Alt+2 = Set Away
   ^!2::Run("powershell.exe -WindowStyle Hidden -Command C:\Scripts\SteamProtocol.ps1 away")
   
   ; Ctrl+Alt+B = Big Picture
   ^!b::Run("powershell.exe -WindowStyle Hidden -Command C:\Scripts\SteamProtocol.ps1 bigpicture")
   
   ; Ctrl+Alt+F = Friends
   ^!f::Run("powershell.exe -WindowStyle Hidden -Command C:\Scripts\SteamProtocol.ps1 friends")
   ```

3. Run the .ahk script (add to Windows Startup folder for auto-start)

#### Method C: Windows Shortcuts

1. Right-click on Desktop → New → Shortcut

2. Enter location:
   ```
   powershell.exe -WindowStyle Hidden -Command "C:\Scripts\SteamProtocol.ps1 online"
   ```

3. Name it (e.g., "Steam - Set Online")

4. Right-click the shortcut → Properties → Shortcut key → Set your hotkey

Repeat for each command you want!

---

## Option 3: PowerShell Profile Aliases

Add quick aliases to your PowerShell profile for ultra-fast access.

1. Open your PowerShell profile:
   ```powershell
   notepad $PROFILE
   ```

2. Add these aliases:
   ```powershell
   # Steam Browser Protocol Shortcuts
   function Steam-Online { Start-Process "steam://friends/status/online" }
   function Steam-Away { Start-Process "steam://friends/status/away" }
   function Steam-Busy { Start-Process "steam://friends/status/busy" }
   function Steam-BigPicture { Start-Process "steam://open/bigpicture" }
   function Steam-Friends { Start-Process "steam://open/friends" }
   
   # Short aliases
   Set-Alias -Name sbp-on -Value Steam-Online
   Set-Alias -Name sbp-away -Value Steam-Away
   Set-Alias -Name sbp-bp -Value Steam-BigPicture
   ```

3. Reload profile:
   ```powershell
   . $PROFILE
   ```

4. Use it:
   ```powershell
   sbp-on
   sbp-bp
   ```

---

## Most Useful Commands

### Quick Status Changes
- `online` - Back from AFK
- `away` - Stepping away
- `busy` - Don't disturb me
- `offline` - Go invisible

### Navigation
- `bigpicture` or `bp` - Couch gaming mode
- `friends` - Check who's online
- `downloads` - Monitor game downloads
- `library` - Browse your games

### Quick Access
- `store` - Browse new releases
- `screenshots` - View your captures
- `settings` - Change preferences

---

## Pro Tips

1. **Flow Launcher + Custom Shortcuts**: Use Flow Launcher for most commands, but set up AHK hotkeys for your 2-3 most frequent actions (like status changes)

2. **Stream Deck Integration**: If you have a Stream Deck, you can trigger these PowerShell commands from buttons!

3. **Voice Control**: Use Windows Voice Access or similar tools to trigger the PowerShell scripts

4. **Morning Routine**: Create a script that sets you online and opens your friends list:
   ```powershell
   .\SteamProtocol.ps1 online
   Start-Sleep -Milliseconds 500
   .\SteamProtocol.ps1 friends
   ```

5. **Gaming Setup**: Create a "start gaming" script:
   ```powershell
   .\SteamProtocol.ps1 busy
   .\SteamProtocol.ps1 bigpicture
   ```

---

## Troubleshooting

**Commands not working?**
- Ensure Steam is installed and running
- Test manually: Paste `steam://open/friends` in your browser address bar

**Flow Launcher not finding plugin?**
- Check it's in: `%APPDATA%\FlowLauncher\Plugins\`
- Restart Flow Launcher
- Type `restart flow` in Flow Launcher

**PowerShell execution policy error?**
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

---

## Next Steps

1. Pick your preferred method above
2. Set up shortcuts for your 3-5 most used commands
3. Gradually add more as needed

Happy gaming!
