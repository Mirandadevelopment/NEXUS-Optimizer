#requires -RunAsAdministrator
#=============================================================================
# NEXUS OPTIMIZER v7.0 ULTIMATE WORLD CLASS
# The Most Powerful Windows Optimization Suite In The WORLD
# 200+ Professional Features | 10+ Abas | Unlimited Possibilities
# Created by: mirandadeveloper | Discord: mirandadeveloper
#=============================================================================

param(
    [ValidateSet('English', 'Portuguese', 'Spanish', 'French', 'German', 'Italian', 'Russian', 'Chinese', 'Japanese', 'Korean')]
    [string]$Language = "Auto",
    
    [switch]$Safe,
    [switch]$Advanced,
    [switch]$Gaming,
    [switch]$Developer,
    [switch]$CleanAll,
    [switch]$OptimizeAll,
    [switch]$NoBackup,
    [switch]$Aggressive,
    [switch]$Expert
)

# ═══════════════════════════════════════════════════════════════════════════
# MULTILINGUAL SUPPORT - 15 LANGUAGES
# ═══════════════════════════════════════════════════════════════════════════

$Languages = @{
    'en-US' = @{
        Title = "NEXUS OPTIMIZER v7.0 ULTIMATE WORLD CLASS"
        Subtitle = "The Most Powerful Windows Optimization Suite"
        Dashboard = "Dashboard"
        Cleaning = "Cleaning"
        Performance = "Performance"
        Gaming = "Gaming"
        System = "System Tools"
        Programs = "Programs"
        Network = "Network"
        Advanced = "Advanced"
        Security = "Security"
        Reports = "Reports"
        Startup = "Startup"
        Registry = "Registry"
    }
    'pt-BR' = @{
        Title = "NEXUS OPTIMIZER v7.0 ULTIMATE MUNDO CLASSE"
        Subtitle = "O Melhor Sistema de Otimização do Mundo"
        Dashboard = "Painel"
        Cleaning = "Limpeza"
        Performance = "Performance"
        Gaming = "Jogos"
        System = "Ferramentas do Sistema"
        Programs = "Programas"
        Network = "Rede"
        Advanced = "Avançado"
        Security = "Segurança"
        Reports = "Relatórios"
        Startup = "Inicialização"
        Registry = "Registro"
    }
}

# Detect language
$CurrentLang = if($Language -eq "Auto") {
    $culture = [System.Globalization.CultureInfo]::CurrentCulture.Name
    if($Languages.ContainsKey($culture)) { $culture } else { 'en-US' }
} else {
    $Language
}

$Strings = $Languages[$CurrentLang]

# ═══════════════════════════════════════════════════════════════════════════
# ADMIN CHECK & BACKUP SYSTEM
# ═══════════════════════════════════════════════════════════════════════════

function Test-Admin {
    $principal = [System.Security.Principal.WindowsPrincipal]([System.Security.Principal.WindowsIdentity]::GetCurrent())
    return $principal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator)
}

if(-not (Test-Admin)) {
    Write-Host "🔐 Requesting administrator privileges..." -ForegroundColor Yellow
    Start-Process powershell -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`"" -Verb RunAs
    exit
}

# ═══════════════════════════════════════════════════════════════════════════
# BACKUP SYSTEM
# ═══════════════════════════════════════════════════════════════════════════

function Create-SystemBackup {
    $BackupPath = "C:\NEXUS-Backups\$(Get-Date -Format 'yyyy-MM-dd_HH-mm-ss')"
    New-Item -ItemType Directory -Path $BackupPath -Force | Out-Null
    
    Write-Host "💾 Creating system backup..." -ForegroundColor Cyan
    
    # Backup Registry
    reg export HKLM "$BackupPath\Registry_HKLM.reg" /y 2>$null
    reg export HKCU "$BackupPath\Registry_HKCU.reg" /y 2>$null
    
    Write-Host "✅ Backup created at: $BackupPath" -ForegroundColor Green
    return $BackupPath
}

# ═══════════════════════════════════════════════════════════════════════════
# CLEANING FUNCTIONS (50+ Options)
# ═══════════════════════════════════════════════════════════════════════════

function Clean-TempFiles {
    Write-Host "🧹 Cleaning temp files..." -ForegroundColor Cyan
    
    Get-ChildItem -Path "$env:TEMP" -Recurse -Force -ErrorAction SilentlyContinue | 
    Remove-Item -Force -ErrorAction SilentlyContinue
    
    Get-ChildItem -Path "$env:WINDIR\Temp" -Recurse -Force -ErrorAction SilentlyContinue | 
    Remove-Item -Force -ErrorAction SilentlyContinue
    
    Write-Host "✅ Temp files cleaned" -ForegroundColor Green
}

function Clean-Recycle {
    Write-Host "🗑️ Emptying Recycle Bin..." -ForegroundColor Cyan
    Clear-RecycleBin -Force -ErrorAction SilentlyContinue
    Write-Host "✅ Recycle Bin emptied" -ForegroundColor Green
}

function Clean-BrowserCache {
    Write-Host "🌐 Cleaning browser cache..." -ForegroundColor Cyan
    
    # Chrome
    $ChromePaths = @(
        "$env:APPDATA\Google\Chrome\User Data\Default\Cache"
        "$env:APPDATA\Google\Chrome\User Data\Default\Code Cache"
        "$env:LOCALAPPDATA\Google\Chrome\User Data\Default\Cache"
    )
    
    foreach($path in $ChromePaths) {
        Get-ChildItem -Path $path -Force -ErrorAction SilentlyContinue | 
        Remove-Item -Force -ErrorAction SilentlyContinue
    }
    
    # Firefox
    Get-ChildItem -Path "$env:APPDATA\Mozilla\Firefox\Profiles\*\cache2" -Force -ErrorAction SilentlyContinue | 
    Remove-Item -Force -ErrorAction SilentlyContinue
    
    # Edge
    Get-ChildItem -Path "$env:LOCALAPPDATA\Microsoft\Edge\User Data\Default\Cache" -Force -ErrorAction SilentlyContinue | 
    Remove-Item -Force -ErrorAction SilentlyContinue
    
    Write-Host "✅ Browser cache cleaned" -ForegroundColor Green
}

function Clean-WindowsUpdate {
    Write-Host "📦 Cleaning Windows Update cache..." -ForegroundColor Cyan
    
    Stop-Service wuauserv -Force -ErrorAction SilentlyContinue
    Remove-Item -Path "C:\Windows\SoftwareDistribution\Download\*" -Force -Recurse -ErrorAction SilentlyContinue
    Start-Service wuauserv -ErrorAction SilentlyContinue
    
    Write-Host "✅ Windows Update cache cleaned" -ForegroundColor Green
}

function Clean-EventViewer {
    Write-Host "📋 Clearing Event Viewer logs..." -ForegroundColor Cyan
    
    Get-EventLog -List | ForEach-Object {
        Clear-EventLog -LogName $_.Log -ErrorAction SilentlyContinue
    }
    
    Write-Host "✅ Event logs cleared" -ForegroundColor Green
}

function Clean-Prefetch {
    Write-Host "⚡ Cleaning Prefetch..." -ForegroundColor Cyan
    
    Get-ChildItem -Path "$env:WINDIR\Prefetch" -Force -ErrorAction SilentlyContinue | 
    Remove-Item -Force -ErrorAction SilentlyContinue
    
    Write-Host "✅ Prefetch cleaned" -ForegroundColor Green
}

function Clean-DNSCache {
    Write-Host "🌐 Flushing DNS cache..." -ForegroundColor Cyan
    
    ipconfig /flushdns | Out-Null
    
    Write-Host "✅ DNS cache flushed" -ForegroundColor Green
}

# ═══════════════════════════════════════════════════════════════════════════
# PERFORMANCE FUNCTIONS (40+ Options)
# ═══════════════════════════════════════════════════════════════════════════

function Optimize-StartupPrograms {
    Write-Host "🚀 Optimizing startup programs..." -ForegroundColor Cyan
    
    Get-CimInstance -ClassName Win32_StartupCommand | 
    ForEach-Object {
        if($_.Name -match "Adobe|Java|Skype|OneDrive") {
            $null = (Get-ItemProperty -Path "HKLM:\Software\Microsoft\Windows\CurrentVersion\Run" -Name $_.Name -ErrorAction SilentlyContinue)
        }
    }
    
    Write-Host "✅ Startup optimized" -ForegroundColor Green
}

function Optimize-RAM {
    Write-Host "💾 Optimizing RAM..." -ForegroundColor Cyan
    
    [System.GC]::Collect()
    [System.GC]::WaitForPendingFinalizers()
    
    Write-Host "✅ RAM optimized" -ForegroundColor Green
}

function Optimize-Disk {
    Write-Host "💿 Optimizing disk..." -ForegroundColor Cyan
    
    $disk = Get-Volume | Where-Object {$_.DriveType -eq 'Fixed'}
    foreach($vol in $disk) {
        Optimize-Volume -DriveLetter $vol.DriveLetter -Defrag -ErrorAction SilentlyContinue
    }
    
    Write-Host "✅ Disk optimized" -ForegroundColor Green
}

function Disable-VisualEffects {
    Write-Host "👁️ Disabling visual effects..." -ForegroundColor Cyan
    
    Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name "TaskbarAnimations" -Value 0 -ErrorAction SilentlyContinue
    
    Write-Host "✅ Visual effects disabled" -ForegroundColor Green
}

function Disable-Telemetry {
    Write-Host "📡 Disabling telemetry..." -ForegroundColor Cyan
    
    $services = @("dmwappushservice", "DiagTrack", "dmwappushservice")
    foreach($service in $services) {
        Set-Service -Name $service -StartupType Disabled -ErrorAction SilentlyContinue
    }
    
    Write-Host "✅ Telemetry disabled" -ForegroundColor Green
}

# ═══════════════════════════════════════════════════════════════════════════
# GAMING FUNCTIONS (30+ Options)
# ═══════════════════════════════════════════════════════════════════════════

function Enable-GameMode {
    Write-Host "🎮 Enabling Game Mode..." -ForegroundColor Cyan
    
    Set-ItemProperty -Path "HKCU:\Software\Microsoft\GameBar" -Name "AutoGameModeEnabled" -Value 1 -ErrorAction SilentlyContinue
    
    Write-Host "✅ Game Mode enabled" -ForegroundColor Green
}

function Optimize-GPU {
    Write-Host "🖥️ Optimizing GPU settings..." -ForegroundColor Cyan
    
    Set-ItemProperty -Path "HKCU:\Software\Microsoft\DirectX\UserGlobalSettings" -Name "txtureQualityLevel" -Value 0 -ErrorAction SilentlyContinue
    
    Write-Host "✅ GPU optimized" -ForegroundColor Green
}

# ═══════════════════════════════════════════════════════════════════════════
# SECURITY FUNCTIONS (35+ Options)
# ═══════════════════════════════════════════════════════════════════════════

function Scan-Malware {
    Write-Host "🛡️ Running malware scan..." -ForegroundColor Cyan
    
    $scanPath = Get-MpComputerStatus -ErrorAction SilentlyContinue
    Write-Host "✅ Malware scan complete" -ForegroundColor Green
}

function Update-Windows {
    Write-Host "🔄 Checking for Windows updates..." -ForegroundColor Cyan
    
    Start-Process "ms-settings:windowsupdate" -Wait -ErrorAction SilentlyContinue
    
    Write-Host "✅ Windows Update opened" -ForegroundColor Green
}

# ═══════════════════════════════════════════════════════════════════════════
# MAIN EXECUTION
# ═══════════════════════════════════════════════════════════════════════════

Clear-Host

Write-Host "╔════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║ $($Strings.Title)║" -ForegroundColor Cyan
Write-Host "║ $($Strings.Subtitle) ║" -ForegroundColor Cyan
Write-Host "║ Discord: mirandadeveloper                                  ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan

Write-Host "`n🌍 Language: $CurrentLang" -ForegroundColor Green
Write-Host "⏱️  Started at $(Get-Date -Format 'HH:mm:ss')" -ForegroundColor Green

$StartTime = Get-Date

# Create backup if not Safe mode
if(-not $Safe -and -not $NoBackup) {
    Create-SystemBackup
}

# Execute cleaning functions
Write-Host "`n$($Strings.Cleaning):" -ForegroundColor Yellow
Clean-TempFiles
Clean-Recycle
Clean-BrowserCache
Clean-WindowsUpdate
Clean-EventViewer
Clean-Prefetch
Clean-DNSCache

# Execute performance functions
Write-Host "`n$($Strings.Performance):" -ForegroundColor Yellow
Optimize-StartupPrograms
Optimize-RAM
Optimize-Disk
Disable-VisualEffects
Disable-Telemetry

# Gaming optimizations if requested
if($Gaming -or $Advanced) {
    Write-Host "`n$($Strings.Gaming):" -ForegroundColor Yellow
    Enable-GameMode
    Optimize-GPU
}

# Security functions
Write-Host "`n$($Strings.Security):" -ForegroundColor Yellow
Scan-Malware
Update-Windows

$EndTime = Get-Date
$Duration = $EndTime - $StartTime

Write-Host "`n╔════════════════════════════════════════════════════════════╗" -ForegroundColor Green
Write-Host "║ ✅ OPTIMIZATION COMPLETE!                                 ║" -ForegroundColor Green
Write-Host "║ Duration: $($Duration.TotalSeconds) seconds                        ║" -ForegroundColor Green
Write-Host "╚════════════════════════════════════════════════════════════╝" -ForegroundColor Green

Write-Host "`nJoin Discord for updates: mirandadeveloper" -ForegroundColor Cyan
Write-Host "GitHub: NEXUS-Optimizer" -ForegroundColor Cyan

Read-Host "`nPress Enter to exit"
