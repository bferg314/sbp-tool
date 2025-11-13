# SteamProtocol.ps1
# Standalone Steam Browser Protocol launcher
# Use this if you don't want to use Flow Launcher or want direct PowerShell access
#
# Disclaimer: This is an unofficial tool. For official Steam Browser Protocol docs:
# https://developer.valvesoftware.com/wiki/Steam_browser_protocol

param(
    [Parameter(Position=0)]
    [string]$Command = "help"
)

$commands = @{
    # Status
    "online" = "steam://friends/status/online"
    "away" = "steam://friends/status/away"
    "busy" = "steam://friends/status/busy"
    "offline" = "steam://friends/status/offline"
    "invisible" = "steam://friends/status/offline"
    
    # Navigation
    "bigpicture" = "steam://open/bigpicture"
    "bp" = "steam://open/bigpicture"
    "friends" = "steam://open/friends"
    "downloads" = "steam://open/downloads"
    "library" = "steam://open/games"
    "games" = "steam://open/games"
    "settings" = "steam://open/settings"
    "console" = "steam://open/console"
    
    # Store
    "store" = "steam://store"
    "storefront" = "steam://url/StoreFrontPage"
    "account" = "steam://url/StoreAccount"
    
    # Support
    "support" = "steam://url/SupportFrontPage"
    "tickets" = "steam://url/MyHelpRequests"
    
    # Media
    "screenshots" = "steam://open/screenshots"
    "music" = "steam://open/music"
    
    # Community
    "community" = "steam://url/CommunityHome"
    "profile" = "steam://url/SteamIDMyProfile"
    "inventory" = "steam://url/CommunityInventory"
    
    # System
    "exit" = "steam://exit"
    "flush" = "steam://flushconfig"
}

function Show-Help {
    Write-Host ""
    Write-Host "Steam Browser Protocol Launcher" -ForegroundColor Cyan
    Write-Host "==============================" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Usage: .\SteamProtocol.ps1 [command]" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Status Commands:" -ForegroundColor Green
    Write-Host "  online, away, busy, offline, invisible"
    Write-Host ""
    Write-Host "Navigation:" -ForegroundColor Green
    Write-Host "  bigpicture (bp), friends, downloads, library, games"
    Write-Host "  settings, console"
    Write-Host ""
    Write-Host "Store & Account:" -ForegroundColor Green
    Write-Host "  store, storefront, account, support, tickets"
    Write-Host ""
    Write-Host "Media:" -ForegroundColor Green
    Write-Host "  screenshots, music"
    Write-Host ""
    Write-Host "Community:" -ForegroundColor Green
    Write-Host "  community, profile, inventory"
    Write-Host ""
    Write-Host "System:" -ForegroundColor Green
    Write-Host "  exit, flush"
    Write-Host ""
    Write-Host "Examples:" -ForegroundColor Yellow
    Write-Host "  .\SteamProtocol.ps1 online"
    Write-Host "  .\SteamProtocol.ps1 bigpicture"
    Write-Host "  .\SteamProtocol.ps1 friends"
    Write-Host ""
    Write-Host "Tip: Create shortcuts or aliases for your most used commands!" -ForegroundColor Cyan
    Write-Host ""
}

function Invoke-SteamCommand {
    param([string]$Url)
    
    try {
        Start-Process $Url
        Write-Host "✓ Launched: $Url" -ForegroundColor Green
        return $true
    } catch {
        Write-Host "✗ Error launching command: $_" -ForegroundColor Red
        return $false
    }
}

# Main logic
$Command = $Command.ToLower()

if ($Command -eq "help" -or $Command -eq "-h" -or $Command -eq "--help" -or $Command -eq "?") {
    Show-Help
    exit 0
}

if ($commands.ContainsKey($Command)) {
    $url = $commands[$Command]
    Invoke-SteamCommand -Url $url
} else {
    Write-Host "Unknown command: $Command" -ForegroundColor Red
    Write-Host "Use 'help' to see available commands" -ForegroundColor Yellow
    exit 1
}
