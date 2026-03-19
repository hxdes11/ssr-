# ======================================================
# PROJECT: RAVENX SYSTEM OPTIMIZER (Xstaff Edition)
# FEATURES: CPU/GPU Boost, Deep Clean, FiveM Priority
# ======================================================

# --- Global Configuration & Colors ---
$PASSWORD = "Xstaff" 
$DISCORD_URL = "https://discord.gg/U58xjtbnPH"
$PINK = "Magenta"
$CYAN = "Cyan"
$YELLOW = "Yellow"
$GREEN = "Green"
$RED = "Red"
$WHITE = "White"

# ?????????????????????? (UI)
function Show-Header {
    Clear-Host
    Write-Host "######################################################" -ForegroundColor $PINK
    Write-Host "      ____                             __  __ " -ForegroundColor $PINK
    Write-Host "     / __ \____ __   _____  ____      \ \/ / " -ForegroundColor $PINK
    Write-Host "    / /_/ / __ `/ | / / _ \/ __ \      \  /  " -ForegroundColor $PINK
    Write-Host "   / _, _/ /_/ /| |/ /  __/ / / /      /  \  " -ForegroundColor $PINK
    Write-Host "  /_/ |_|\__,_/ |___/\___/_/ /_/      /_/\_\ " -ForegroundColor $PINK
    Write-Host "                                              " -ForegroundColor $CYAN
    Write-Host "          [ RAVENX SYSTEM OPTIMIZER ]         " -ForegroundColor $CYAN
    Write-Host "######################################################" -ForegroundColor $PINK
}

# --- ?????????????????????????? ---

function Start-Optimization {
    Show-Header
    Write-Host "`n[>] Applying Ultimate Performance Power Plan..." -ForegroundColor $CYAN
    powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61 | Out-Null
    powercfg -setactive e9a42b02-d5df-448d-aa00-03f14749eb61
    
    Write-Host "[>] Tweaking System Responsiveness..." -ForegroundColor $CYAN
    $RegistryPath = "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile"
    if (Test-Path $RegistryPath) {
        Set-ItemProperty -Path $RegistryPath -Name "SystemResponsiveness" -Value 0 -ErrorAction SilentlyContinue
        Set-ItemProperty -Path $RegistryPath -Name "NetworkThrottlingIndex" -Value 0xffffffff -ErrorAction SilentlyContinue
    }
    
    Write-Host "`n[?] CPU/GPU Optimized for Maximum FPS!" -ForegroundColor $GREEN
    Write-Host "------------------------------------------------------"
    Pause ; Main-Menu
}

function Start-Cleaning {
    Show-Header
    Write-Host "`n[>] Purging System Junk & Temp Files..." -ForegroundColor $YELLOW
    $dirs = @("$env:TEMP\*", "C:\Windows\Temp\*", "$env:LOCALAPPDATA\Crashes\*")
    foreach ($d in $dirs) { 
        Remove-Item $d -Recurse -Force -ErrorAction SilentlyContinue 
    }
    
    Write-Host "[>] Flushing DNS Cache..." -ForegroundColor $YELLOW
    ipconfig /flushdns | Out-Null
    
    Write-Host "`n[?] System Cleaned & Refreshed!" -ForegroundColor $GREEN
    Write-Host "------------------------------------------------------"
    Pause ; Main-Menu
}

function FiveM-Special {
    Show-Header
    Write-Host "`n[>] Setting FiveM Process to High Priority..." -ForegroundColor $CYAN
    $process = Get-Process FiveM* -ErrorAction SilentlyContinue
    if ($process) {
        $process | ForEach-Object { $_.PriorityClass = "High" }
        Write-Host "[?] FiveM is now prioritized by CPU!" -ForegroundColor $GREEN
    } else {
        Write-Host "[!] FiveM is not running. Please open the game first." -ForegroundColor $RED
    }
    Write-Host "`n[Tip] Don't forget to Turn Off VSync in-game to unlock FPS!" -ForegroundColor $WHITE
    Write-Host "------------------------------------------------------"
    Pause ; Main-Menu
}

function Restore-Defaults {
    Show-Header
    Write-Host "`n[!] Reverting to Windows Default Settings..." -ForegroundColor $YELLOW
    powercfg -setactive 381b4222-f694-41f0-9685-ff5bb260df2e
    $RegistryPath = "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile"
    if (Test-Path $RegistryPath) {
        Set-ItemProperty -Path $RegistryPath -Name "SystemResponsiveness" -Value 14 -ErrorAction SilentlyContinue
    }
    Write-Host "`n[?] System Restored to Balanced Mode." -ForegroundColor $GREEN
    Write-Host "------------------------------------------------------"
    Pause ; Main-Menu
}

# --- ???????? ---
function Main-Menu {
    Show-Header
    Write-Host " [1] ?? EXTREME OPTIMIZER (Full Power)" -ForegroundColor $WHITE
    Write-Host " [2] ?? DEEP CLEANING (Cache/Temp)" -ForegroundColor $WHITE
    Write-Host " [3] ?? FIVEM TWEAKS (High Priority)" -ForegroundColor $WHITE
    Write-Host " [4] ??  RESTORE DEFAULTS (??????????)" -ForegroundColor $YELLOW
    Write-Host " [5] ? EXIT" -ForegroundColor $RED
    Write-Host "------------------------------------------------------" -ForegroundColor $PINK
    
    $choice = Read-Host "SELECT OPERATION (1-5)"
    switch ($choice) {
        1 { Start-Optimization }
        2 { Start-Cleaning }
        3 { FiveM-Special }
        4 { Restore-Defaults }
        5 { exit }
        Default { Main-Menu }
    }
}

# --- ?????????????????? (Login) ---
try {
    Show-Header
    Write-Host "`n[!] Restricted Access: Please verify Staff Identity." -ForegroundColor $YELLOW
    $inputPass = Read-Host "ENTER ACCESS KEY"

    if ($inputPass -eq $PASSWORD) {
        Write-Host "`n[?] Access Granted! Opening Discord..." -ForegroundColor $GREEN
        Start-Process $DISCORD_URL
        Start-Sleep -Seconds 2
        Main-Menu
    } else {
        Write-Host "`n[?] ACCESS DENIED: Invalid Key." -ForegroundColor $RED
        Write-Host "Press Enter to exit..." -ForegroundColor $WHITE
        Read-Host
        exit
    }
}
catch {
    Write-Host "`n[!] An error occurred: $($_.Exception.Message)" -ForegroundColor $RED
    Read-Host "Press Enter to exit..."
}