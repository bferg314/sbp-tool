# Steam Browser Protocol - Flow Launcher Plugin

> **Note:** This is an unofficial tool for using Steam's browser protocol. For official Steam Browser Protocol documentation, visit: https://developer.valvesoftware.com/wiki/Steam_browser_protocol

Quick access to Steam protocol commands directly from Flow Launcher!

## Features

- **Status Changes** - Quickly switch between Online, Away, Busy, and Offline  
- **Big Picture Mode** - Launch Big Picture with a simple command  
- **Friends & Community** - Access friends list, profiles, and community features  
- **Store & Downloads** - Jump to store pages and monitor downloads  
- **Settings & Console** - Quick access to Steam settings and developer console

## Installation

### Method 1: Manual Installation (Recommended for now)

1. Copy the entire `sbp-tool` folder to your Flow Launcher plugins directory:
   - Default location: `%APPDATA%\FlowLauncher\Plugins\`
   - Or type `flow user data` in Flow Launcher to find it

2. Restart Flow Launcher (type `restart flow` in Flow Launcher)

3. Start using it with the `sbp` keyword!

### Method 2: Plugin Manager (Future)

Once published to the Flow Launcher plugin store:
```
pm install SBP Tool
```

## Usage

Type `sbp` followed by a command:

### Common Commands

- `sbp online` - Set status to Online
- `sbp away` - Set status to Away
- `sbp busy` - Set status to Busy
- `sbp offline` - Set status to Offline
- `sbp invisible` - Set status to Invisible
- `sbp bigpicture` or `sbp bp` - Open Big Picture Mode
- `sbp friends` - Open Friends list
- `sbp downloads` - View downloads
- `sbp store` - Open Steam Store
- `sbp library` - Open your game library
- `sbp settings` - Open Steam settings
- `sbp console` - Open developer console

### All Available Commands

**Status:**
- `online`, `away`, `busy`, `offline`, `invisible`

**Navigation:**
- `bigpicture` (or `bp`), `friends`, `downloads`, `library`, `games`, `settings`, `console`

**Store & Account:**
- `store`, `storefront`, `account`, `support`, `tickets`

**Media:**
- `screenshots`, `music`

**Community:**
- `community`, `profile`, `inventory`

**System:**
- `exit`, `flushconfig`

## How It Works

This plugin uses Steam's browser protocol (`steam://`) to trigger various Steam client actions. These are the same URLs that websites and other applications use to interact with Steam.

## Customization

Want to add your own commands? Edit `main.py` and add entries to the `self.commands` dictionary:

```python
'mycommand': {
    'title': 'My Custom Command',
    'subtitle': 'Description of what it does',
    'command': 'steam://your/protocol/here',
    'icon': 'Icon'
}
```

## Troubleshooting

**Plugin not showing up?**
- Make sure you've placed it in the correct plugins directory
- Restart Flow Launcher completely
- Check that `main.py` has execute permissions

**Commands not working?**
- Ensure Steam is installed and the `steam://` protocol is registered
- Try running `steam://open/friends` directly in your browser to test

**Python errors?**
- Flow Launcher requires Python to be installed for Python plugins
- The plugin uses only standard library modules (except optional pyperclip for clipboard support)

## Optional Dependencies

For clipboard support (copy command URLs):
```bash
pip install pyperclip
```

## Credits

Created by Bryan
Inspired by the Steam Browser Protocol documentation: https://developer.valvesoftware.com/wiki/Steam_browser_protocol

## License

Free to use and modify as you wish!

## Contributing

Found a bug or want to add a feature? Feel free to fork and submit a PR!

## Version History

### 1.0.0 (Initial Release)
- Basic command support for status changes, navigation, and common Steam functions
- Icons for visual clarity
- Fuzzy search for commands
