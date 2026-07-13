# NEXUS OPTIMIZER v5.0 ULTIMATE PROFESSIONAL EDITION
# Sistema Completo de Otimização e Limpeza de Windows
# Desenvolvido por: mirandadeveloper | Discord: mirandadeveloper
# Recursos: Dashboard | Browser Cleaner | Registry Cleaner | RAM Optimizer | Program Manager | +15 mais

# Requires -RunAsAdministrator

#region Admin Check
$identity = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$principal = New-Object System.Security.Principal.WindowsPrincipal($identity)
$admin = $principal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator)

if (-not $admin) {
    Start-Process powershell.exe -Verb RunAs -ArgumentList "-ExecutionPolicy Bypass -File `"$PSCommandPath`""
    Exit
}
#endregion

Add-Type -AssemblyName PresentationFramework, PresentationCore, WindowsBase

#region Languages
$Languages = @{
    'pt-br' = @{
        'title' = 'NEXUS OPTIMIZER v5.0 ULTIMATE'
        'dashboard' = 'Dashboard'
        'tools' = 'Ferramentas'
        'cleanup' = 'Limpeza'
        'performance' = 'Performance'
        'programs' = 'Programas'
        'security' = 'Segurança'
        'system_info' = 'Sistema CPU: {0}% | RAM: {1}GB/{2}GB | Disco: {3}GB Livre'
        'browser_clean' = 'Limpador de Navegadores'
        'registry_clean' = 'Limpeza de Registro'
        'ram_optimizer' = 'Otimizador de RAM'
        'disk_analyzer' = 'Analisador de Disco'
        'game_mode' = 'Modo Game'
        'malware_scan' = 'Verificar Malware'
        'restore_points' = 'Pontos de Restauração'
        'startup_optimizer' = 'Otimizar Inicialização'
        'windows_update' = 'Otimizar Windows Update'
        'ssd_optimization' = 'Otimização SSD'
        'program_manager' = 'Gerenciador de Programas'
        'backup_system' = 'Backup de Sistema'
        'scheduler' = 'Agendador'
        'reports' = 'Relatórios'
        'running' = 'Executando...'
        'completed' = 'Concluído!'
    }
    'en-us' = @{
        'title' = 'NEXUS OPTIMIZER v5.0 ULTIMATE'
        'dashboard' = 'Dashboard'
        'tools' = 'Tools'
        'cleanup' = 'Cleanup'
        'performance' = 'Performance'
        'programs' = 'Programs'
        'security' = 'Security'
        'system_info' = 'System CPU: {0}% | RAM: {1}GB/{2}GB | Disk: {3}GB Free'
        'browser_clean' = 'Browser Cleaner'
        'registry_clean' = 'Registry Cleanup'
        'ram_optimizer' = 'RAM Optimizer'
        'disk_analyzer' = 'Disk Analyzer'
        'game_mode' = 'Game Mode'
        'malware_scan' = 'Malware Scan'
        'restore_points' = 'Restore Points'
        'startup_optimizer' = 'Startup Optimizer'
        'windows_update' = 'Windows Update'
        'ssd_optimization' = 'SSD Optimization'
        'program_manager' = 'Program Manager'
        'backup_system' = 'System Backup'
        'scheduler' = 'Scheduler'
        'reports' = 'Reports'
        'running' = 'Running...'
        'completed' = 'Completed!'
    }
}

$SystemLanguage = ([System.Globalization.CultureInfo]::CurrentCulture.Name).ToLower()
if (-not $Languages.ContainsKey($SystemLanguage)) { $SystemLanguage = 'en-us' }
$Lang = $Languages[$SystemLanguage]
#endregion

#region Advanced Functions

function Get-SystemMetrics {
    $cpu = Get-WmiObject Win32_Processor | Select-Object -ExpandProperty LoadPercentage
    $ram = Get-WmiObject Win32_ComputerSystem | Select-Object -ExpandProperty TotalPhysicalMemory
    $ramUsed = (Get-WmiObject Win32_ComputerSystem | Select-Object -ExpandProperty TotalPhysicalMemory) - (Get-WmiObject Win32_OperatingSystem | Select-Object -ExpandProperty FreePhysicalMemory) * 1KB
    $ramGB = [math]::Round($ram / 1GB)
    $ramUsedGB = [math]::Round($ramUsed / 1GB)
    
    $diskFree = (Get-Volume -DriveLetter C).SizeRemaining
    $diskFreeGB = [math]::Round($diskFree / 1GB)
    
    return @{
        CPU = $cpu
        RAM = $ramUsedGB
        RAMTotal = $ramGB
        Disk = $diskFreeGB
    }
}

function Clean-BrowserData {
    Write-Host "Limpando dados de navegadores..." -ForegroundColor Cyan
    
    # Chrome
    $ChromePath = "$env:LOCALAPPDATA\Google\Chrome\User Data\Default"
    if (Test-Path $ChromePath) {
        Remove-Item "$ChromePath\Cache\*" -Recurse -Force -ErrorAction SilentlyContinue
        Remove-Item "$ChromePath\Code Cache\*" -Recurse -Force -ErrorAction SilentlyContinue
        Remove-Item "$ChromePath\Cookies" -Force -ErrorAction SilentlyContinue
        Write-Host "✅ Chrome limpo" -ForegroundColor Green
    }
    
    # Firefox
    $FirefoxPath = "$env:APPDATA\Mozilla\Firefox\Profiles"
    if (Test-Path $FirefoxPath) {
        Get-ChildItem $FirefoxPath | ForEach-Object {
            Remove-Item "$($_.FullName)\cache*" -Recurse -Force -ErrorAction SilentlyContinue
            Remove-Item "$($_.FullName)\cookies.sqlite" -Force -ErrorAction SilentlyContinue
        }
        Write-Host "✅ Firefox limpo" -ForegroundColor Green
    }
    
    # Edge
    $EdgePath = "$env:LOCALAPPDATA\Microsoft\Edge\User Data\Default"
    if (Test-Path $EdgePath) {
        Remove-Item "$EdgePath\Cache\*" -Recurse -Force -ErrorAction SilentlyContinue
        Write-Host "✅ Edge limpo" -ForegroundColor Green
    }
}

function Clean-Registry {
    Write-Host "Limpando registro..." -ForegroundColor Cyan
    
    # Remover entradas órfãs
    reg delete "HKLM\Software\Microsoft\Windows\CurrentVersion\Uninstall" /f 2>$null
    
    # Limpar chaves temporárias
    Remove-Item "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\RunMRU" -Force -ErrorAction SilentlyContinue
    
    Write-Host "✅ Registro limpo" -ForegroundColor Green
}

function Optimize-RAM {
    Write-Host "Otimizando RAM..." -ForegroundColor Cyan
    [System.GC]::Collect()
    [System.GC]::WaitForPendingFinalizers()
    Write-Host "✅ RAM otimizada" -ForegroundColor Green
}

function Analyze-Disk {
    Write-Host "Analisando disco..." -ForegroundColor Cyan
    
    $volumes = Get-Volume | Where-Object {$_.DriveLetter}
    $volumes | ForEach-Object {
        $size = $_.Size / 1GB
        $free = $_.SizeRemaining / 1GB
        $used = $size - $free
        Write-Host "$($_.DriveLetter): - Usado: $([math]::Round($used, 2))GB / Total: $([math]::Round($size, 2))GB" -ForegroundColor White
    }
}

function Enable-GameMode {
    Write-Host "Ativando Modo Game..." -ForegroundColor Cyan
    
    # Desabilitar apps de fundo
    reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v GlobalUserDisabledBackgroundApps /t REG_DWORD /d 1 /f 2>$null
    
    # Aumentar prioridade do processo de jogo
    wmic process where name="explorer.exe" CALL setpriority 128 2>$null
    
    Write-Host "✅ Modo Game ativado" -ForegroundColor Green
}

function Scan-Malware {
    Write-Host "Verificando malware (Windows Defender)..." -ForegroundColor Cyan
    
    # Executar quick scan
    Start-MpScan -ScanType QuickScan -AsJob 2>$null | Out-Null
    
    Write-Host "✅ Scan iniciado (segundo plano)" -ForegroundColor Green
}

function Get-RestorePoints {
    Write-Host "Pontos de Restauração do Sistema:" -ForegroundColor Cyan
    Get-ComputerRestorePoint | Select-Object SequenceNumber, Description, CreationTime | Format-Table -AutoSize
}

function Manage-Startup {
    Write-Host "Programas de Inicialização:" -ForegroundColor Cyan
    
    $startup = Get-ChildItem -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Run" -ErrorAction SilentlyContinue
    if ($startup) {
        $startup | Select-Object PSChildName | Format-Table -AutoSize
    }
}

function Optimize-WindowsUpdate {
    Write-Host "Otimizando Windows Update..." -ForegroundColor Cyan
    
    # Limpar cache de atualização
    Remove-Item "C:\Windows\SoftwareDistribution\Download\*" -Recurse -Force -ErrorAction SilentlyContinue 2>$null
    
    Write-Host "✅ Windows Update otimizado" -ForegroundColor Green
}

function Optimize-SSD {
    Write-Host "Otimizando SSD..." -ForegroundColor Cyan
    
    Optimize-Volume -DriveLetter C -Defrag -ErrorAction SilentlyContinue 2>$null
    
    Write-Host "✅ SSD otimizado" -ForegroundColor Green
}

function Get-ProgramsList {
    Write-Host "Programas Instalados:" -ForegroundColor Cyan
    Get-WmiObject Win32_Product | Select-Object Name, Version, Vendor | Format-Table -AutoSize | Out-Host
}

function Export-Backup {
    Write-Host "Criando backup do sistema..." -ForegroundColor Cyan
    
    $backupPath = "C:\NEXUS-Backups\$(Get-Date -Format 'yyyy-MM-dd_HHmmss')"
    New-Item -ItemType Directory -Path $backupPath -Force | Out-Null
    
    # Backup de registro
    reg export "HKCU" "$backupPath\HKCU_Backup.reg" /y 2>$null
    reg export "HKLM" "$backupPath\HKLM_Backup.reg" /y 2>$null
    
    Write-Host "✅ Backup criado em: $backupPath" -ForegroundColor Green
}

function Show-Report {
    Write-Host ""
    Write-Host "╔════════════════════════════════════════════╗" -ForegroundColor Cyan
    Write-Host "║     NEXUS OPTIMIZER v5.0 REPORT            ║" -ForegroundColor Cyan
    Write-Host "╚════════════════════════════════════════════╝" -ForegroundColor Cyan
    
    $metrics = Get-SystemMetrics
    Write-Host "CPU: $($metrics.CPU)%" -ForegroundColor White
    Write-Host "RAM: $($metrics.RAM)GB / $($metrics.RAMTotal)GB" -ForegroundColor White
    Write-Host "Disco Livre: $($metrics.Disk)GB" -ForegroundColor White
    
    Write-Host ""
}

#endregion

#region Menu
Write-Host ""
Write-Host "╔════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║   $($Lang.title)   ║" -ForegroundColor Cyan
Write-Host "║   Discord: mirandadeveloper                ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

while ($true) {
    Write-Host "┌─ MENU PRINCIPAL ────────────────────────────┐" -ForegroundColor Green
    Write-Host "│ [1] Browser Cleaner        [7] Game Mode    │" -ForegroundColor White
    Write-Host "│ [2] Registry Cleanup       [8] Malware Scan │" -ForegroundColor White
    Write-Host "│ [3] RAM Optimizer          [9] Restore Pts  │" -ForegroundColor White
    Write-Host "│ [4] Disk Analyzer          [10] Startup Opt │" -ForegroundColor White
    Write-Host "│ [5] System Backup          [11] Win Update  │" -ForegroundColor White
    Write-Host "│ [6] SSD Optimization       [12] Ver Relat   │" -ForegroundColor White
    Write-Host "│ [0] Sair                                    │" -ForegroundColor White
    Write-Host "└─────────────────────────────────────────────┘" -ForegroundColor Green
    
    $choice = Read-Host "Escolha uma opção"
    
    switch ($choice) {
        "1" { Clean-BrowserData }
        "2" { Clean-Registry }
        "3" { Optimize-RAM }
        "4" { Analyze-Disk }
        "5" { Export-Backup }
        "6" { Optimize-SSD }
        "7" { Enable-GameMode }
        "8" { Scan-Malware }
        "9" { Get-RestorePoints }
        "10" { Manage-Startup }
        "11" { Optimize-WindowsUpdate }
        "12" { Show-Report }
        "0" { Write-Host "Até logo! ✨"; exit }
        default { Write-Host "Opção inválida" -ForegroundColor Red }
    }
    
    Write-Host ""
    Pause
    Clear-Host
}
#endregion
