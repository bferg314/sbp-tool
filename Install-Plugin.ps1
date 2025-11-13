# Install-SteamBrowserProtocolPlugin.ps1
# Installation script for Steam Browser Protocol Flow Launcher Plugin
# Note: This is an unofficial tool. For official Steam Browser Protocol docs:
# https://developer.valvesoftware.com/wiki/Steam_browser_protocol

$ErrorActionPreference = "Stop"

Write-Host "====================================" -ForegroundColor Cyan
Write-Host "Steam Browser Protocol Plugin Installer" -ForegroundColor Cyan
Write-Host "====================================" -ForegroundColor Cyan
Write-Host ""

# Find Flow Launcher plugins directory
$flowDataPath = "$env:APPDATA\FlowLauncher"
$pluginsPath = "$flowDataPath\Plugins"

if (-not (Test-Path $pluginsPath)) {
    Write-Host "Error: Flow Launcher plugins directory not found at $pluginsPath" -ForegroundColor Red
    Write-Host "Please make sure Flow Launcher is installed." -ForegroundColor Red
    exit 1
}

Write-Host "Found Flow Launcher plugins directory: $pluginsPath" -ForegroundColor Green

# Create plugin directory
$pluginName = "sbp-tool"
$targetPath = "$pluginsPath\$pluginName"

if (Test-Path $targetPath) {
    Write-Host ""
    Write-Host "Plugin directory already exists. Do you want to overwrite it? (Y/N)" -ForegroundColor Yellow
    $response = Read-Host
    if ($response -ne "Y" -and $response -ne "y") {
        Write-Host "Installation cancelled." -ForegroundColor Yellow
        exit 0
    }
    Remove-Item -Path $targetPath -Recurse -Force
}

Write-Host "Creating plugin directory..." -ForegroundColor Cyan
New-Item -ItemType Directory -Path $targetPath -Force | Out-Null

# Get current script directory
$sourceDir = $PSScriptRoot

# Copy plugin files
Write-Host "Copying plugin files..." -ForegroundColor Cyan
Copy-Item -Path "$sourceDir\plugin.json" -Destination $targetPath -Force
Copy-Item -Path "$sourceDir\main.py" -Destination $targetPath -Force
Copy-Item -Path "$sourceDir\README.md" -Destination $targetPath -Force

# Try to download a Steam icon
Write-Host "Downloading Steam icon..." -ForegroundColor Cyan
try {
    $iconUrl = "https://upload.wikimedia.org/wikipedia/commons/thumb/8/83/Steam_icon_logo.svg/512px-Steam_icon_logo.svg.png"
    Invoke-WebRequest -Uri $iconUrl -OutFile "$targetPath\icon.png" -UseBasicParsing
    Write-Host "Icon downloaded successfully!" -ForegroundColor Green
} catch {
    Write-Host "Warning: Could not download icon. Plugin will work but use default icon." -ForegroundColor Yellow
    Write-Host "You can manually add icon.png later. See ICON_INSTRUCTIONS.txt" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "====================================" -ForegroundColor Green
Write-Host "Installation Complete!" -ForegroundColor Green
Write-Host "====================================" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "1. Restart Flow Launcher (type 'restart flow' in Flow Launcher)" -ForegroundColor White
Write-Host "2. Type 'sbp' to start using the plugin!" -ForegroundColor White
Write-Host ""
Write-Host "Common commands:" -ForegroundColor Cyan
Write-Host "  sbp online       - Set status to online" -ForegroundColor White
Write-Host "  sbp bigpicture   - Open Big Picture mode" -ForegroundColor White
Write-Host "  sbp friends      - Open friends list" -ForegroundColor White
Write-Host "  sbp store        - Open Steam store" -ForegroundColor White
Write-Host ""
Write-Host "For full list of commands, see README.md in the plugin directory:" -ForegroundColor Cyan
Write-Host "$targetPath" -ForegroundColor White
Write-Host ""

# Ask if user wants to restart Flow Launcher
Write-Host "Do you want to restart Flow Launcher now? (Y/N)" -ForegroundColor Yellow
$restart = Read-Host

if ($restart -eq "Y" -or $restart -eq "y") {
    Write-Host "Restarting Flow Launcher..." -ForegroundColor Cyan
    
    # Kill Flow Launcher process
    Get-Process -Name "Flow.Launcher" -ErrorAction SilentlyContinue | Stop-Process -Force
    
    Start-Sleep -Seconds 2
    
    # Find and start Flow Launcher
    $flowExe = "$flowDataPath\..\FlowLauncher\Flow.Launcher.exe"
    if (-not (Test-Path $flowExe)) {
        # Try alternate locations
        $flowExe = "C:\Users\$env:USERNAME\AppData\Local\FlowLauncher\Flow.Launcher.exe"
    }
    
    if (Test-Path $flowExe) {
        Start-Process $flowExe
        Write-Host "Flow Launcher restarted!" -ForegroundColor Green
    } else {
        Write-Host "Could not find Flow Launcher executable. Please start it manually." -ForegroundColor Yellow
    }
} else {
    Write-Host "Remember to restart Flow Launcher to load the plugin!" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Enjoy your new Steam Browser Protocol plugin!" -ForegroundColor Cyan
