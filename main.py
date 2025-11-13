#!/usr/bin/env python3
# -*- coding: utf-8 -*-

# sbp-tool - Unofficial Steam Browser Protocol Flow Launcher Plugin
# Disclaimer: This is not affiliated with Valve. For official Steam Browser Protocol docs:
# https://developer.valvesoftware.com/wiki/Steam_browser_protocol

import sys
import json
import os
from subprocess import Popen, STARTUPINFO, STARTF_USESHOWWINDOW

# Flow Launcher base class
class FlowLauncher:
    """
    Base class for Flow Launcher plugins
    """
    
    def __init__(self):
        self.rpc_request = json.loads(sys.argv[1])
        # proxy is not working now
        self.proxy = sys.argv[2] if len(sys.argv) > 2 else None
        
        request_method_name = self.rpc_request.get("method")
        request_parameters = self.rpc_request.get("parameters")
        
        methods = {
            "query": self.query,
            "context_menu": self.context_menu,
        }
        
        # Add custom methods from child class
        for method_name in dir(self):
            if not method_name.startswith("_") and callable(getattr(self, method_name)):
                methods[method_name] = getattr(self, method_name)
        
        if request_method_name in methods:
            if request_parameters:
                result = methods[request_method_name](*request_parameters)
            else:
                result = methods[request_method_name]()
            
            if result is not None:
                print(json.dumps(result))
    
    def query(self, query=""):
        """
        Query method - should be overridden by child class
        """
        return {"result": []}
    
    def context_menu(self, data):
        """
        Context menu method - should be overridden by child class
        """
        return {"result": []}

class SteamBrowserProtocol(FlowLauncher):
    
    def __init__(self):
        # Define all available Steam protocol commands BEFORE calling super().__init__()
        self.commands = {
            # Status commands
            'online': {
                'title': 'Set Status: Online',
                'subtitle': 'Change your Steam status to Online',
                'command': 'steam://friends/status/online',
                'icon': '🟢'
            },
            'away': {
                'title': 'Set Status: Away',
                'subtitle': 'Change your Steam status to Away',
                'command': 'steam://friends/status/away',
                'icon': '🟡'
            },
            'busy': {
                'title': 'Set Status: Busy',
                'subtitle': 'Change your Steam status to Busy',
                'command': 'steam://friends/status/busy',
                'icon': '🔴'
            },
            'offline': {
                'title': 'Set Status: Offline',
                'subtitle': 'Change your Steam status to Offline',
                'command': 'steam://friends/status/offline',
                'icon': '⚫'
            },
            'invisible': {
                'title': 'Set Status: Invisible',
                'subtitle': 'Change your Steam status to Invisible',
                'command': 'steam://friends/status/invisible',
                'icon': '👻'
            },
            
            # Main Steam windows
            'bigpicture': {
                'title': 'Open Big Picture Mode',
                'subtitle': 'Launch Steam in Big Picture Mode',
                'command': 'steam://open/bigpicture',
                'icon': '🎮'
            },
            'bp': {
                'title': 'Open Big Picture Mode',
                'subtitle': 'Launch Steam in Big Picture Mode (shortcut)',
                'command': 'steam://open/bigpicture',
                'icon': '🎮'
            },
            'friends': {
                'title': 'Open Friends List',
                'subtitle': 'Open your Steam friends list',
                'command': 'steam://open/friends',
                'icon': '👥'
            },
            'downloads': {
                'title': 'Open Downloads',
                'subtitle': 'View current Steam downloads',
                'command': 'steam://open/downloads',
                'icon': '⬇️'
            },
            'library': {
                'title': 'Open Library',
                'subtitle': 'Open your Steam library',
                'command': 'steam://open/games',
                'icon': '📚'
            },
            'games': {
                'title': 'Open Games',
                'subtitle': 'Open your Steam games library',
                'command': 'steam://open/games',
                'icon': '🎯'
            },
            'settings': {
                'title': 'Open Settings',
                'subtitle': 'Open Steam settings',
                'command': 'steam://open/settings',
                'icon': '⚙️'
            },
            'console': {
                'title': 'Open Console',
                'subtitle': 'Open Steam developer console',
                'command': 'steam://open/console',
                'icon': '💻'
            },
            
            # Store
            'store': {
                'title': 'Open Store',
                'subtitle': 'Browse the Steam Store',
                'command': 'steam://store',
                'icon': '🏪'
            },
            'storefront': {
                'title': 'Open Storefront',
                'subtitle': 'Open Steam storefront homepage',
                'command': 'steam://url/StoreFrontPage',
                'icon': '🏪'
            },
            
            # Account & Support
            'account': {
                'title': 'Open Account',
                'subtitle': 'View your Steam account details',
                'command': 'steam://url/StoreAccount',
                'icon': '👤'
            },
            'support': {
                'title': 'Open Support',
                'subtitle': 'Access Steam Support',
                'command': 'steam://url/SupportFrontPage',
                'icon': '❓'
            },
            'tickets': {
                'title': 'My Support Tickets',
                'subtitle': 'View your Steam support requests',
                'command': 'steam://url/MyHelpRequests',
                'icon': '🎫'
            },
            
            # Screenshots & Media
            'screenshots': {
                'title': 'Open Screenshots',
                'subtitle': 'View your Steam screenshots',
                'command': 'steam://open/screenshots',
                'icon': '📸'
            },
            'music': {
                'title': 'Open Music Player',
                'subtitle': 'Open Steam music player',
                'command': 'steam://open/music',
                'icon': '🎵'
            },
            
            # Community
            'community': {
                'title': 'Open Community Home',
                'subtitle': 'Browse Steam Community',
                'command': 'steam://url/CommunityHome',
                'icon': '🌐'
            },
            'profile': {
                'title': 'My Profile',
                'subtitle': 'View your Steam profile',
                'command': 'steam://url/SteamIDMyProfile',
                'icon': '👤'
            },
            'inventory': {
                'title': 'My Inventory',
                'subtitle': 'View your Steam inventory',
                'command': 'steam://url/CommunityInventory',
                'icon': '🎒'
            },
            
            # System
            'exit': {
                'title': 'Exit Steam',
                'subtitle': 'Close the Steam client',
                'command': 'steam://exit',
                'icon': '🚪'
            },
            'flushconfig': {
                'title': 'Flush Config',
                'subtitle': 'Reload Steam configuration',
                'command': 'steam://flushconfig',
                'icon': '🔄'
            }
        }
        
        # Now call parent init after commands are defined
        super().__init__()
    
    def query(self, query):
        """
        Handle queries from Flow Launcher
        """
        results = []
        search_term = query.strip().lower()
        
        # If no search term, show all commands
        if not search_term:
            results.append({
                "Title": "Steam Browser Protocol Commands",
                "SubTitle": "Type a command name to filter (e.g., 'online', 'bigpicture', 'friends')",
                "IcoPath": "icon.png"
            })
            # Show most common commands when no query
            common = ['online', 'away', 'busy', 'bigpicture', 'friends', 'store', 'downloads']
            for cmd in common:
                if cmd in self.commands:
                    results.append(self._create_result(cmd))
        else:
            # Filter commands based on search term
            for cmd_key, cmd_data in self.commands.items():
                if (search_term in cmd_key.lower() or 
                    search_term in cmd_data['title'].lower() or
                    search_term in cmd_data['subtitle'].lower()):
                    results.append(self._create_result(cmd_key))
        
        return {"result": results}
    
    def _create_result(self, command_key):
        """
        Create a result dictionary for a command
        """
        cmd = self.commands[command_key]
        return {
            "Title": f"{cmd['icon']} {cmd['title']}",
            "SubTitle": cmd['subtitle'],
            "IcoPath": "icon.png",
            "JsonRPCAction": {
                "method": "execute_command",
                "parameters": [cmd['command']]
            }
        }
    
    def execute_command(self, steam_url):
        """
        Execute a Steam protocol command
        """
        try:
            # Use Popen to launch the steam:// URL without showing a console window
            if os.name == 'nt':  # Windows
                startupinfo = STARTUPINFO()
                startupinfo.dwFlags |= STARTF_USESHOWWINDOW
                Popen(['cmd', '/c', 'start', '', steam_url], 
                      shell=False, 
                      startupinfo=startupinfo)
            else:
                Popen(['xdg-open', steam_url], shell=False)
        except Exception as e:
            pass
    
    def context_menu(self, data):
        """
        Context menu for commands (right-click or Ctrl+O)
        """
        return {
            "result": [
                {
                    "Title": "Copy Command to Clipboard",
                    "SubTitle": f"Copy: {data}",
                    "IcoPath": "icon.png",
                    "JsonRPCAction": {
                        "method": "copy_to_clipboard",
                        "parameters": [data]
                    }
                }
            ]
        }
    
    def copy_to_clipboard(self, text):
        """
        Copy text to clipboard (optional feature)
        """
        try:
            import pyperclip
            pyperclip.copy(text)
        except:
            pass


if __name__ == "__main__":
    SteamBrowserProtocol()
