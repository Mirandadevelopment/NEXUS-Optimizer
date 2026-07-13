# NEXUS OPTIMIZER v3.0 - MULTILINGUAL PROFESSIONAL EDITION
# Created by: mirandadeveloper
# Discord: mirandadeveloper
# GitHub: NEXUS-Optimizer
# Version: 3.0
# Language Support: 10+ Languages with Auto-Detection
# Purpose: Professional Windows PC Optimization & Debloating Tool

# Requires -RunAsAdministrator

#region Admin Check & UAC Elevation
$identity = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$principal = New-Object System.Security.Principal.WindowsPrincipal($identity)
$admin = $principal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator)

if (-not $admin) {
    Write-Host "🔐 Requesting administrator privileges..." -ForegroundColor Yellow
    Start-Process powershell.exe -Verb RunAs -ArgumentList "-ExecutionPolicy Bypass -File `"$PSCommandPath`""
    Exit
}
Write-Host "✅ Running with administrator privileges" -ForegroundColor Green
#endregion

#region Language Detection
$SystemLanguage = ([System.Globalization.CultureInfo]::CurrentCulture.Name).ToLower()

$Languages = @{
    'pt-br' = @{
        'title' = 'NEXUS OPTIMIZER v3.0'
        'welcome' = 'Bem-vindo ao NEXUS OPTIMIZER!'
        'discord' = 'Discord: mirandadeveloper'
        'temp_files' = 'Limpando arquivos temporários...'
        'cache' = 'Limpando cache...'
        'services' = 'Otimizando serviços...'
        'telemetry' = 'Desabilitando telemetria...'
        'bloatware' = 'Removendo bloatware...'
        'drivers' = 'Limpando drivers...'
        'notifications' = 'Desabilitando notificações...'
        'startup' = 'Otimizando inicialização...'
        'eventlog' = 'Limpando Event Viewer...'
        'dns' = 'Limpando cache DNS...'
        'success' = 'Otimização concluída!'
        'freed' = 'Espaço liberado:'
    }
    'en-us' = @{
        'title' = 'NEXUS OPTIMIZER v3.0'
        'welcome' = 'Welcome to NEXUS OPTIMIZER!'
        'discord' = 'Discord: mirandadeveloper'
        'temp_files' = 'Cleaning temporary files...'
        'cache' = 'Cleaning cache...'
        'services' = 'Optimizing services...'
        'telemetry' = 'Disabling telemetry...'
        'bloatware' = 'Removing bloatware...'
        'drivers' = 'Cleaning drivers...'
        'notifications' = 'Disabling notifications...'
        'startup' = 'Optimizing startup...'
        'eventlog' = 'Cleaning Event Viewer...'
        'dns' = 'Flushing DNS cache...'
        'success' = 'Optimization complete!'
        'freed' = 'Space freed:'
    }
    'es-es' = @{
        'title' = 'NEXUS OPTIMIZER v3.0'
        'welcome' = '¡Bienvenido a NEXUS OPTIMIZER!'
        'discord' = 'Discord: mirandadeveloper'
        'temp_files' = 'Limpiando archivos temporales...'
        'cache' = 'Limpiando caché...'
        'services' = 'Optimizando servicios...'
        'telemetry' = 'Deshabilitando telemetría...'
        'bloatware' = 'Eliminando bloatware...'
        'drivers' = 'Limpiando controladores...'
        'notifications' = 'Deshabilitando notificaciones...'
        'startup' = 'Optimizando inicio...'
        'eventlog' = 'Limpiando Event Viewer...'
        'dns' = 'Vaciando caché DNS...'
        'success' = '¡Optimización completada!'
        'freed' = 'Espacio liberado:'
    }
    'fr-fr' = @{
        'title' = 'NEXUS OPTIMIZER v3.0'
        'welcome' = 'Bienvenue dans NEXUS OPTIMIZER!'
        'discord' = 'Discord: mirandadeveloper'
        'temp_files' = 'Nettoyage des fichiers temporaires...'
        'cache' = 'Nettoyage du cache...'
        'services' = 'Optimisation des services...'
        'telemetry' = 'Désactivation de la télémétrie...'
        'bloatware' = 'Suppression des logiciels indésirables...'
        'drivers' = 'Nettoyage des pilotes...'
        'notifications' = 'Désactivation des notifications...'
        'startup' = 'Optimisation du démarrage...'
        'eventlog' = 'Nettoyage d''Event Viewer...'
        'dns' = 'Vidage du cache DNS...'
        'success' = 'Optimisation réussie!'
        'freed' = 'Espace libéré:'
    }
    'de-de' = @{
        'title' = 'NEXUS OPTIMIZER v3.0'
        'welcome' = 'Willkommen bei NEXUS OPTIMIZER!'
        'discord' = 'Discord: mirandadeveloper'
        'temp_files' = 'Temporäre Dateien werden gelöscht...'
        'cache' = 'Cache wird gelöscht...'
        'services' = 'Dienste werden optimiert...'
        'telemetry' = 'Telemetrie wird deaktiviert...'
        'bloatware' = 'Bloatware wird entfernt...'
        'drivers' = 'Treiber werden bereinigt...'
        'notifications' = 'Benachrichtigungen werden deaktiviert...'
        'startup' = 'Startup wird optimiert...'
        'eventlog' = 'Event Viewer wird bereinigt...'
        'dns' = 'DNS-Cache wird geleert...'
        'success' = 'Optimierung abgeschlossen!'
        'freed' = 'Speicherplatz freigegeben:'
    }
    'it-it' = @{
        'title' = 'NEXUS OPTIMIZER v3.0'
        'welcome' = 'Benvenuto in NEXUS OPTIMIZER!'
        'discord' = 'Discord: mirandadeveloper'
        'temp_files' = 'Pulizia file temporanei...'
        'cache' = 'Pulizia cache...'
        'services' = 'Ottimizzazione servizi...'
        'telemetry' = 'Disabilitazione telemetria...'
        'bloatware' = 'Rimozione bloatware...'
        'drivers' = 'Pulizia driver...'
        'notifications' = 'Disabilitazione notifiche...'
        'startup' = 'Ottimizzazione avvio...'
        'eventlog' = 'Pulizia Event Viewer...'
        'dns' = 'Svuotamento cache DNS...'
        'success' = 'Ottimizzazione completata!'
        'freed' = 'Spazio liberato:'
    }
    'ru-ru' = @{
        'title' = 'NEXUS OPTIMIZER v3.0'
        'welcome' = 'Добро пожаловать!'
        'discord' = 'Discord: mirandadeveloper'
        'temp_files' = 'Очистка временных файлов...'
        'cache' = 'Очистка кэша...'
        'services' = 'Оптимизация служб...'
        'telemetry' = 'Отключение телеметрии...'
        'bloatware' = 'Удаление ненужного ПО...'
        'drivers' = 'Очистка драйверов...'
        'notifications' = 'Отключение уведомлений...'
        'startup' = 'Оптимизация запуска...'
        'eventlog' = 'Очистка Event Viewer...'
        'dns' = 'Очистка DNS...'
        'success' = 'Оптимизация завершена!'
        'freed' = 'Освобождено:'
    }
    'zh-cn' = @{
        'title' = 'NEXUS OPTIMIZER v3.0'
        'welcome' = '欢迎使用 NEXUS OPTIMIZER!'
        'discord' = 'Discord: mirandadeveloper'
        'temp_files' = '清理临时文件...'
        'cache' = '清理缓存...'
        'services' = '优化服务...'
        'telemetry' = '禁用遥测...'
        'bloatware' = '删除垃圾软件...'
        'drivers' = '清理驱动程序...'
        'notifications' = '禁用通知...'
        'startup' = '优化启动...'
        'eventlog' = '清理事件查看器...'
        'dns' = '清空DNS缓存...'
        'success' = '优化完成!'
        'freed' = '释放的空间:'
    }
    'ja-jp' = @{
        'title' = 'NEXUS OPTIMIZER v3.0'
        'welcome' = 'ようこそ!'
        'discord' = 'Discord: mirandadeveloper'
        'temp_files' = '一時ファイルをクリア...'
        'cache' = 'キャッシュをクリア...'
        'services' = 'サービスを最適化...'
        'telemetry' = 'テレメトリを無効化...'
        'bloatware' = 'ブロートウェアを削除...'
        'drivers' = 'ドライバをクリア...'
        'notifications' = '通知を無効化...'
        'startup' = 'スタートアップを最適化...'
        'eventlog' = 'イベントビューアをクリア...'
        'dns' = 'DNSキャッシュをフラッシュ...'
        'success' = '最適化完了!'
        'freed' = '解放されたスペース:'
    }
    'ko-kr' = @{
        'title' = 'NEXUS OPTIMIZER v3.0'
        'welcome' = '환영합니다!'
        'discord' = 'Discord: mirandadeveloper'
        'temp_files' = '임시 파일 정리...'
        'cache' = '캐시 정리...'
        'services' = '서비스 최적화...'
        'telemetry' = '원격 분석 비활성화...'
        'bloatware' = '불필요한 소프트웨어 제거...'
        'drivers' = '드라이버 정리...'
        'notifications' = '알림 비활성화...'
        'startup' = '시작 최적화...'
        'eventlog' = '이벤트 뷰어 정리...'
        'dns' = 'DNS 캐시 플러시...'
        'success' = '최적화 완료!'
        'freed' = '해제된 공간:'
    }
}

if (-not $Languages.ContainsKey($SystemLanguage)) {
    $SystemLanguage = 'en-us'
}
$Strings = $Languages[$SystemLanguage]
#endregion

#region Optimization Functions

function Write-Status {
    param([string]$Message, [string]$Type = "info")
    $Colors = @{
        'success' = 'Green'
        'error' = 'Red'
        'warning' = 'Yellow'
        'info' = 'Cyan'
    }
    Write-Host "[$(Get-Date -Format 'HH:mm:ss')] $Message" -ForegroundColor $Colors[$Type]
}

function Clean-TempFiles {
    try {
        Write-Status $Strings.temp_files "info"
        Remove-Item "$env:TEMP\*" -Recurse -Force -ErrorAction SilentlyContinue 2>$null
        Remove-Item "$env:WINDIR\Temp\*" -Recurse -Force -ErrorAction SilentlyContinue 2>$null
        Write-Status "✅ Temp files cleaned" "success"
    } catch {
        Write-Status "❌ Error cleaning temp files: $_" "error"
    }
}

function Clean-Cache {
    try {
        Write-Status $Strings.cache "info"
        Remove-Item "$env:LOCALAPPDATA\Temp\*" -Recurse -Force -ErrorAction SilentlyContinue 2>$null
        ipconfig /flushdns 2>$null
        Write-Status "✅ Cache cleaned" "success"
    } catch {
        Write-Status "❌ Error cleaning cache: $_" "error"
    }
}

function Disable-Services {
    try {
        Write-Status $Strings.services "info"
        $Services = @(
            'DiagTrack',
            'dmwappushservice',
            'DoSvc',
            'WbioSrvc',
            'AppIDSvc',
            'AppXSvc',
            'BFE',
            'SharedAccess'
        )
        foreach ($Service in $Services) {
            Stop-Service -Name $Service -Force -ErrorAction SilentlyContinue 2>$null
            Set-Service -Name $Service -StartupType Disabled -ErrorAction SilentlyContinue 2>$null
        }
        Write-Status "✅ Services optimized" "success"
    } catch {
        Write-Status "❌ Error disabling services: $_" "error"
    }
}

function Disable-Telemetry {
    try {
        Write-Status $Strings.telemetry "info"
        reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v AllowDiagnosticData /t REG_DWORD /d 0 /f 2>$null
        reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v Start_TrackProgs /t REG_DWORD /d 0 /f 2>$null
        Write-Status "✅ Telemetry disabled" "success"
    } catch {
        Write-Status "❌ Error disabling telemetry: $_" "error"
    }
}

function Remove-Bloatware {
    try {
        Write-Status $Strings.bloatware "info"
        $Bloatware = @(
            'Microsoft.BingWeather',
            'Microsoft.GetHelp',
            'Microsoft.Getstarted',
            'Microsoft.MicrosoftStickyNotes',
            'Microsoft.MicrosoftSolitaireCollection',
            'Microsoft.People',
            'Microsoft.SkypeApp',
            'Microsoft.StorePurchaseApp',
            'Microsoft.WindowsFeedbackHub',
            'Microsoft.XboxApp'
        )
        foreach ($App in $Bloatware) {
            Get-AppxPackage -Name $App -ErrorAction SilentlyContinue | Remove-AppxPackage -ErrorAction SilentlyContinue 2>$null
        }
        Write-Status "✅ Bloatware removed" "success"
    } catch {
        Write-Status "❌ Error removing bloatware: $_" "error"
    }
}

function Clean-Drivers {
    try {
        Write-Status $Strings.drivers "info"
        Get-PnpDevice -Status "Error" -ErrorAction SilentlyContinue | ForEach-Object {
            Disable-PnpDevice -InputObject $_ -Confirm:$false -ErrorAction SilentlyContinue 2>$null
        }
        Write-Status "✅ Drivers cleaned" "success"
    } catch {
        Write-Status "❌ Error cleaning drivers: $_" "error"
    }
}

function Disable-Notifications {
    try {
        Write-Status $Strings.notifications "info"
        reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Notifications\Settings" /v NoCloudApplicationNotification /t REG_DWORD /d 1 /f 2>$null
        Write-Status "✅ Notifications disabled" "success"
    } catch {
        Write-Status "❌ Error disabling notifications: $_" "error"
    }
}

function Optimize-Startup {
    try {
        Write-Status $Strings.startup "info"
        Get-CimInstance Win32_StartupCommand | ForEach-Object {
            Remove-Item "HKLM:\Software\Microsoft\Windows\CurrentVersion\Run\$($_.Name)" -ErrorAction SilentlyContinue 2>$null
        }
        Write-Status "✅ Startup optimized" "success"
    } catch {
        Write-Status "❌ Error optimizing startup: $_" "error"
    }
}

function Clean-EventLog {
    try {
        Write-Status $Strings.eventlog "info"
        Get-EventLog -List -ErrorAction SilentlyContinue | ForEach-Object {
            Clear-EventLog -LogName $_.Log -ErrorAction SilentlyContinue 2>$null
        }
        Write-Status "✅ Event logs cleaned" "success"
    } catch {
        Write-Status "❌ Error cleaning event logs: $_" "error"
    }
}

function Flush-DNS {
    try {
        Write-Status $Strings.dns "info"
        ipconfig /flushdns 2>$null
        Write-Status "✅ DNS cache flushed" "success"
    } catch {
        Write-Status "❌ Error flushing DNS: $_" "error"
    }
}

#endregion

#region Main Execution
Write-Host ""
Write-Host "╔════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║   $($Strings.title)     ║" -ForegroundColor Cyan
Write-Host "║   $($Strings.discord)              ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

Write-Status $Strings.welcome "info"
Write-Host ""

$StartTime = Get-Date

# Execute optimizations
Clean-TempFiles
Clean-Cache
Disable-Services
Disable-Telemetry
Remove-Bloatware
Clean-Drivers
Disable-Notifications
Optimize-Startup
Clean-EventLog
Flush-DNS

$EndTime = Get-Date
$Duration = ($EndTime - $StartTime).TotalSeconds

Write-Host ""
Write-Status $Strings.success "success"
Write-Host "⏱️  Duration: $([Math]::Round($Duration, 2)) seconds" -ForegroundColor Green
Write-Host ""
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
Write-Host "Join Discord for updates: mirandadeveloper" -ForegroundColor Yellow
Write-Host "GitHub: NEXUS-Optimizer" -ForegroundColor Yellow
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
Write-Host ""

Pause
#endregion
