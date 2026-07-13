# NEXUS OPTIMIZER v4.0 - GUI PROFESSIONAL EDITION
# With Interactive Interface for Windows Optimization
# Created by: mirandadeveloper
# Discord: mirandadeveloper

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

#region Load Assemblies
Add-Type -AssemblyName PresentationFramework, PresentationCore, WindowsBase, System.Windows.Forms
[System.Windows.Forms.Application]::EnableVisualStyles()
#endregion

#region Languages
$Languages = @{
    'pt-br' = @{
        'title' = 'NEXUS OPTIMIZER v4.0'
        'select_lang' = 'Selecione seu Idioma'
        'temp_files' = '🗑️  Limpeza de Temp Files'
        'cache' = '💾 Limpeza de Cache'
        'services' = '⚙️  Otimizar Serviços'
        'telemetry' = '📡 Desabilitar Telemetria'
        'bloatware' = '📦 Remover Bloatware'
        'drivers' = '🔧 Limpar Drivers'
        'notifications' = '🔔 Desabilitar Notificações'
        'startup' = '⚡ Otimizar Startup'
        'eventlog' = '📋 Limpar Event Viewer'
        'dns' = '🌐 Flush DNS'
        'programs' = '📥 Desinstalar Programas'
        'start' = '▶️  Iniciar Otimização'
        'cancel' = 'Cancelar'
        'discord' = 'Discord: mirandadeveloper'
        'select_all' = 'Selecionar Tudo'
        'deselect_all' = 'Desselecionar Tudo'
        'optimize_all' = 'Otimizar Tudo'
        'status' = 'Status:'
        'completed' = 'Concluído!'
        'running' = 'Executando...'
    }
    'en-us' = @{
        'title' = 'NEXUS OPTIMIZER v4.0'
        'select_lang' = 'Select Your Language'
        'temp_files' = '🗑️  Clean Temp Files'
        'cache' = '💾 Clean Cache'
        'services' = '⚙️  Optimize Services'
        'telemetry' = '📡 Disable Telemetry'
        'bloatware' = '📦 Remove Bloatware'
        'drivers' = '🔧 Clean Drivers'
        'notifications' = '🔔 Disable Notifications'
        'startup' = '⚡ Optimize Startup'
        'eventlog' = '📋 Clean Event Viewer'
        'dns' = '🌐 Flush DNS'
        'programs' = '📥 Uninstall Programs'
        'start' = '▶️  Start Optimization'
        'cancel' = 'Cancel'
        'discord' = 'Discord: mirandadeveloper'
        'select_all' = 'Select All'
        'deselect_all' = 'Deselect All'
        'optimize_all' = 'Optimize All'
        'status' = 'Status:'
        'completed' = 'Completed!'
        'running' = 'Running...'
    }
    'es-es' = @{
        'title' = 'NEXUS OPTIMIZER v4.0'
        'select_lang' = 'Seleccione su Idioma'
        'temp_files' = '🗑️  Limpiar Archivos Temp'
        'cache' = '💾 Limpiar Caché'
        'services' = '⚙️  Optimizar Servicios'
        'telemetry' = '📡 Desactivar Telemetría'
        'bloatware' = '📦 Eliminar Bloatware'
        'drivers' = '🔧 Limpiar Drivers'
        'notifications' = '🔔 Desactivar Notificaciones'
        'startup' = '⚡ Optimizar Inicio'
        'eventlog' = '📋 Limpiar Event Viewer'
        'dns' = '🌐 Vaciar DNS'
        'programs' = '📥 Desinstalar Programas'
        'start' = '▶️  Iniciar Optimización'
        'cancel' = 'Cancelar'
        'discord' = 'Discord: mirandadeveloper'
        'select_all' = 'Seleccionar Todo'
        'deselect_all' = 'Deseleccionar Todo'
        'optimize_all' = 'Optimizar Todo'
        'status' = 'Estado:'
        'completed' = '¡Completado!'
        'running' = 'En ejecución...'
    }
    'fr-fr' = @{
        'title' = 'NEXUS OPTIMIZER v4.0'
        'select_lang' = 'Sélectionnez Votre Langue'
        'temp_files' = '🗑️  Nettoyer les Fichiers Temp'
        'cache' = '💾 Nettoyer le Cache'
        'services' = '⚙️  Optimiser les Services'
        'telemetry' = '📡 Désactiver la Télémétrie'
        'bloatware' = '📦 Supprimer les Bloatwares'
        'drivers' = '🔧 Nettoyer les Pilotes'
        'notifications' = '🔔 Désactiver les Notifications'
        'startup' = '⚡ Optimiser le Démarrage'
        'eventlog' = '📋 Nettoyer Event Viewer'
        'dns' = '🌐 Vider le DNS'
        'programs' = '📥 Désinstaller des Programmes'
        'start' = '▶️  Démarrer l''Optimisation'
        'cancel' = 'Annuler'
        'discord' = 'Discord: mirandadeveloper'
        'select_all' = 'Tout Sélectionner'
        'deselect_all' = 'Tout Désélectionner'
        'optimize_all' = 'Tout Optimiser'
        'status' = 'État:'
        'completed' = 'Terminé!'
        'running' = 'En cours...'
    }
}

$SystemLanguage = ([System.Globalization.CultureInfo]::CurrentCulture.Name).ToLower()
if (-not $Languages.ContainsKey($SystemLanguage)) { $SystemLanguage = 'en-us' }
$Lang = $Languages[$SystemLanguage]
#endregion

#region XAML UI
$XAML = @"
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        Title="$($Lang.title)"
        WindowStartupLocation="CenterScreen"
        Background="#1e1e1e"
        Foreground="#ffffff"
        Width="1000"
        Height="800"
        ResizeMode="CanResize"
        WindowStyle="SingleBorderWindow">
    <Grid Background="#1e1e1e">
        <StackPanel Margin="20" VerticalAlignment="Stretch">
            
            <!-- Header -->
            <Grid Margin="0,0,0,20" Background="#2d2d2d" Padding="15" CornerRadius="8">
                <StackPanel>
                    <TextBlock Text="$($Lang.title)" FontSize="28" FontWeight="Bold" Foreground="#00d4ff" Margin="0,0,0,5"/>
                    <TextBlock Text="$($Lang.discord)" FontSize="12" Foreground="#ff6b00" FontWeight="Bold"/>
                </StackPanel>
            </Grid>

            <!-- Features Selection -->
            <GroupBox Header="$($Lang.select_lang)" Foreground="#ffffff" Margin="0,0,0,15" Background="#2d2d2d" Padding="15">
                <StackPanel>
                    <Grid Margin="0,0,0,10">
                        <Grid.ColumnDefinitions>
                            <ColumnDefinition Width="*"/>
                            <ColumnDefinition Width="*"/>
                            <ColumnDefinition Width="*"/>
                        </Grid.ColumnDefinitions>
                        <Button x:Name="BTN_SelectAll" Content="$($Lang.select_all)" Grid.Column="0" Margin="0,0,5,0" Background="#00a8cc" Foreground="white" Padding="10"/>
                        <Button x:Name="BTN_DeselectAll" Content="$($Lang.deselect_all)" Grid.Column="1" Margin="5,0,5,0" Background="#333333" Foreground="white" Padding="10"/>
                        <Button x:Name="BTN_OptimizeAll" Content="$($Lang.optimize_all)" Grid.Column="2" Margin="5,0,0,0" Background="#00cc88" Foreground="black" Padding="10" FontWeight="Bold"/>
                    </Grid>

                    <ScrollViewer Height="250" VerticalScrollBarVisibility="Auto" Margin="0,0,0,10">
                        <StackPanel x:Name="PANEL_Checkboxes">
                            <CheckBox x:Name="CB_TempFiles" Content="$($Lang.temp_files)" Foreground="#ffffff" Margin="0,5" FontSize="11" IsChecked="True"/>
                            <CheckBox x:Name="CB_Cache" Content="$($Lang.cache)" Foreground="#ffffff" Margin="0,5" FontSize="11" IsChecked="True"/>
                            <CheckBox x:Name="CB_Services" Content="$($Lang.services)" Foreground="#ffffff" Margin="0,5" FontSize="11" IsChecked="True"/>
                            <CheckBox x:Name="CB_Telemetry" Content="$($Lang.telemetry)" Foreground="#ffffff" Margin="0,5" FontSize="11" IsChecked="True"/>
                            <CheckBox x:Name="CB_Bloatware" Content="$($Lang.bloatware)" Foreground="#ffffff" Margin="0,5" FontSize="11"/>
                            <CheckBox x:Name="CB_Drivers" Content="$($Lang.drivers)" Foreground="#ffffff" Margin="0,5" FontSize="11"/>
                            <CheckBox x:Name="CB_Notifications" Content="$($Lang.notifications)" Foreground="#ffffff" Margin="0,5" FontSize="11" IsChecked="True"/>
                            <CheckBox x:Name="CB_Startup" Content="$($Lang.startup)" Foreground="#ffffff" Margin="0,5" FontSize="11"/>
                            <CheckBox x:Name="CB_EventLog" Content="$($Lang.eventlog)" Foreground="#ffffff" Margin="0,5" FontSize="11"/>
                            <CheckBox x:Name="CB_DNS" Content="$($Lang.dns)" Foreground="#ffffff" Margin="0,5" FontSize="11" IsChecked="True"/>
                            <CheckBox x:Name="CB_Programs" Content="$($Lang.programs)" Foreground="#ffffff" Margin="0,5" FontSize="11"/>
                        </StackPanel>
                    </ScrollViewer>
                </StackPanel>
            </GroupBox>

            <!-- Output Log -->
            <TextBlock Text="$($Lang.status)" FontSize="12" Foreground="#888888" Margin="0,0,0,5"/>
            <TextBox x:Name="TB_Output" 
                     Background="#0d0d0d" 
                     Foreground="#00ff00"
                     Height="200"
                     TextWrapping="Wrap"
                     VerticalScrollBarVisibility="Auto"
                     FontFamily="Courier New"
                     FontSize="10"
                     IsReadOnly="True"
                     Padding="10"
                     Margin="0,0,0,15"
                     Opacity="0.9"/>

            <!-- Status Bar -->
            <Grid Margin="0,0,0,15">
                <Grid.ColumnDefinitions>
                    <ColumnDefinition Width="*"/>
                    <ColumnDefinition Width="Auto"/>
                </Grid.ColumnDefinitions>
                <TextBlock x:Name="TB_Status" Text="" Foreground="#00ff00" FontSize="11" Grid.Column="0"/>
                <ProgressBar x:Name="PB_Progress" Width="150" Height="15" Grid.Column="1" Background="#2d2d2d" Foreground="#00d4ff"/>
            </Grid>

            <!-- Buttons -->
            <Grid Margin="0,0,0,0">
                <Grid.ColumnDefinitions>
                    <ColumnDefinition Width="*"/>
                    <ColumnDefinition Width="*"/>
                </Grid.ColumnDefinitions>
                <Button x:Name="BTN_Start" Content="$($Lang.start)" Background="#00d4ff" Foreground="#000000" FontSize="14" FontWeight="Bold" Padding="15,20" Grid.Column="0" Margin="0,0,5,0" Height="50" Cursor="Hand"/>
                <Button x:Name="BTN_Cancel" Content="$($Lang.cancel)" Background="#cc0000" Foreground="white" FontSize="14" FontWeight="Bold" Padding="15,20" Grid.Column="1" Margin="5,0,0,0" Height="50" Cursor="Hand"/>
            </Grid>
        </StackPanel>
    </Grid>
</Window>
"@

$Window = [Windows.Markup.XamlReader]::Parse($XAML)
$Grid = $Window.Content

# Get Controls
$CB_TempFiles = $Grid.FindName("CB_TempFiles")
$CB_Cache = $Grid.FindName("CB_Cache")
$CB_Services = $Grid.FindName("CB_Services")
$CB_Telemetry = $Grid.FindName("CB_Telemetry")
$CB_Bloatware = $Grid.FindName("CB_Bloatware")
$CB_Drivers = $Grid.FindName("CB_Drivers")
$CB_Notifications = $Grid.FindName("CB_Notifications")
$CB_Startup = $Grid.FindName("CB_Startup")
$CB_EventLog = $Grid.FindName("CB_EventLog")
$CB_DNS = $Grid.FindName("CB_DNS")
$CB_Programs = $Grid.FindName("CB_Programs")
$TB_Output = $Grid.FindName("TB_Output")
$TB_Status = $Grid.FindName("TB_Status")
$PB_Progress = $Grid.FindName("PB_Progress")
$BTN_Start = $Grid.FindName("BTN_Start")
$BTN_Cancel = $Grid.FindName("BTN_Cancel")
$BTN_SelectAll = $Grid.FindName("BTN_SelectAll")
$BTN_DeselectAll = $Grid.FindName("BTN_DeselectAll")
$BTN_OptimizeAll = $Grid.FindName("BTN_OptimizeAll")
#endregion

#region Functions
function Add-Log {
    param([string]$Message)
    $TB_Output.AppendText("[$(Get-Date -Format 'HH:mm:ss')] $Message`n")
    $TB_Output.ScrollToEnd()
    [System.Windows.Forms.Application]::Current.Dispatcher.Invoke([action]{})
}

function Set-Status {
    param([string]$Text, [int]$Progress = 0)
    $TB_Status.Text = $Text
    $PB_Progress.Value = $Progress
}

function Clean-TempFiles {
    try {
        Add-Log "$($Lang.temp_files)..."
        Remove-Item "$env:TEMP\*" -Recurse -Force -ErrorAction SilentlyContinue 2>$null
        Remove-Item "$env:WINDIR\Temp\*" -Recurse -Force -ErrorAction SilentlyContinue 2>$null
        Add-Log "✅ Temp files cleaned"
    } catch {
        Add-Log "❌ Error: $_"
    }
}

function Clean-Cache {
    try {
        Add-Log "$($Lang.cache)..."
        Remove-Item "$env:LOCALAPPDATA\Temp\*" -Recurse -Force -ErrorAction SilentlyContinue 2>$null
        ipconfig /flushdns 2>$null | Out-Null
        Add-Log "✅ Cache cleaned"
    } catch {
        Add-Log "❌ Error: $_"
    }
}

function Disable-Services {
    try {
        Add-Log "$($Lang.services)..."
        $Services = @('DiagTrack', 'dmwappushservice', 'DoSvc', 'WbioSrvc')
        foreach ($Service in $Services) {
            Stop-Service -Name $Service -Force -ErrorAction SilentlyContinue 2>$null
            Set-Service -Name $Service -StartupType Disabled -ErrorAction SilentlyContinue 2>$null
        }
        Add-Log "✅ Services optimized"
    } catch {
        Add-Log "❌ Error: $_"
    }
}

function Disable-Telemetry {
    try {
        Add-Log "$($Lang.telemetry)..."
        reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v AllowDiagnosticData /t REG_DWORD /d 0 /f 2>$null
        reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v Start_TrackProgs /t REG_DWORD /d 0 /f 2>$null
        Add-Log "✅ Telemetry disabled"
    } catch {
        Add-Log "❌ Error: $_"
    }
}

function Remove-Bloatware {
    try {
        Add-Log "$($Lang.bloatware)..."
        $Bloatware = @('Microsoft.BingWeather', 'Microsoft.GetHelp', 'Microsoft.MicrosoftStickyNotes')
        foreach ($App in $Bloatware) {
            Get-AppxPackage -Name $App -ErrorAction SilentlyContinue | Remove-AppxPackage -ErrorAction SilentlyContinue 2>$null
        }
        Add-Log "✅ Bloatware removed"
    } catch {
        Add-Log "❌ Error: $_"
    }
}

function Clean-Drivers {
    try {
        Add-Log "$($Lang.drivers)..."
        Get-PnpDevice -Status "Error" -ErrorAction SilentlyContinue | ForEach-Object {
            Disable-PnpDevice -InputObject $_ -Confirm:$false -ErrorAction SilentlyContinue 2>$null
        }
        Add-Log "✅ Drivers cleaned"
    } catch {
        Add-Log "❌ Error: $_"
    }
}

function Disable-Notifications {
    try {
        Add-Log "$($Lang.notifications)..."
        reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Notifications\Settings" /v NoCloudApplicationNotification /t REG_DWORD /d 1 /f 2>$null
        Add-Log "✅ Notifications disabled"
    } catch {
        Add-Log "❌ Error: $_"
    }
}

function Optimize-Startup {
    try {
        Add-Log "$($Lang.startup)..."
        Get-CimInstance Win32_StartupCommand -ErrorAction SilentlyContinue | ForEach-Object {
            Remove-Item "HKLM:\Software\Microsoft\Windows\CurrentVersion\Run\$($_.Name)" -ErrorAction SilentlyContinue 2>$null
        }
        Add-Log "✅ Startup optimized"
    } catch {
        Add-Log "❌ Error: $_"
    }
}

function Clean-EventLog {
    try {
        Add-Log "$($Lang.eventlog)..."
        Get-EventLog -List -ErrorAction SilentlyContinue | ForEach-Object {
            Clear-EventLog -LogName $_.Log -ErrorAction SilentlyContinue 2>$null
        }
        Add-Log "✅ Event logs cleaned"
    } catch {
        Add-Log "❌ Error: $_"
    }
}

function Flush-DNS {
    try {
        Add-Log "$($Lang.dns)..."
        ipconfig /flushdns 2>$null | Out-Null
        Add-Log "✅ DNS cache flushed"
    } catch {
        Add-Log "❌ Error: $_"
    }
}

function Show-Programs {
    $programs = Get-WmiObject Win32_Product | Select-Object Name, Version, Vendor
    $programList = $programs | Out-GridView -Title "$($Lang.programs)" -OutputMode Multiple
    
    foreach ($program in $programList) {
        try {
            Add-Log "Uninstalling: $($program.Name)..."
            Get-WmiObject Win32_Product | Where-Object Name -eq $program.Name | ForEach-Object { $_.Uninstall() | Out-Null }
            Add-Log "✅ $($program.Name) uninstalled"
        } catch {
            Add-Log "❌ Error uninstalling $($program.Name): $_"
        }
    }
}
#endregion

#region Event Handlers
$BTN_Start.Add_Click({
    $BTN_Start.IsEnabled = $false
    $BTN_Cancel.IsEnabled = $false
    
    $total = 11
    $current = 0
    
    if ($CB_TempFiles.IsChecked) { 
        Clean-TempFiles
        $current++
        Set-Status "$($Lang.running) ($current/$total)" ([int]($current/$total*100))
    }
    
    if ($CB_Cache.IsChecked) { 
        Clean-Cache
        $current++
        Set-Status "$($Lang.running) ($current/$total)" ([int]($current/$total*100))
    }
    
    if ($CB_Services.IsChecked) { 
        Disable-Services
        $current++
        Set-Status "$($Lang.running) ($current/$total)" ([int]($current/$total*100))
    }
    
    if ($CB_Telemetry.IsChecked) { 
        Disable-Telemetry
        $current++
        Set-Status "$($Lang.running) ($current/$total)" ([int]($current/$total*100))
    }
    
    if ($CB_Bloatware.IsChecked) { 
        Remove-Bloatware
        $current++
        Set-Status "$($Lang.running) ($current/$total)" ([int]($current/$total*100))
    }
    
    if ($CB_Drivers.IsChecked) { 
        Clean-Drivers
        $current++
        Set-Status "$($Lang.running) ($current/$total)" ([int]($current/$total*100))
    }
    
    if ($CB_Notifications.IsChecked) { 
        Disable-Notifications
        $current++
        Set-Status "$($Lang.running) ($current/$total)" ([int]($current/$total*100))
    }
    
    if ($CB_Startup.IsChecked) { 
        Optimize-Startup
        $current++
        Set-Status "$($Lang.running) ($current/$total)" ([int]($current/$total*100))
    }
    
    if ($CB_EventLog.IsChecked) { 
        Clean-EventLog
        $current++
        Set-Status "$($Lang.running) ($current/$total)" ([int]($current/$total*100))
    }
    
    if ($CB_DNS.IsChecked) { 
        Flush-DNS
        $current++
        Set-Status "$($Lang.running) ($current/$total)" ([int]($current/$total*100))
    }
    
    if ($CB_Programs.IsChecked) {
        Show-Programs
        $current++
        Set-Status "$($Lang.running) ($current/$total)" ([int]($current/$total*100))
    }
    
    Add-Log ""
    Add-Log "✅✅ $($Lang.completed)"
    Set-Status "$($Lang.completed)" 100
    
    $BTN_Start.IsEnabled = $true
    $BTN_Cancel.IsEnabled = $true
})

$BTN_Cancel.Add_Click({
    $Window.Close()
})

$BTN_SelectAll.Add_Click({
    $CB_TempFiles.IsChecked = $true
    $CB_Cache.IsChecked = $true
    $CB_Services.IsChecked = $true
    $CB_Telemetry.IsChecked = $true
    $CB_Bloatware.IsChecked = $true
    $CB_Drivers.IsChecked = $true
    $CB_Notifications.IsChecked = $true
    $CB_Startup.IsChecked = $true
    $CB_EventLog.IsChecked = $true
    $CB_DNS.IsChecked = $true
    $CB_Programs.IsChecked = $true
})

$BTN_DeselectAll.Add_Click({
    $CB_TempFiles.IsChecked = $false
    $CB_Cache.IsChecked = $false
    $CB_Services.IsChecked = $false
    $CB_Telemetry.IsChecked = $false
    $CB_Bloatware.IsChecked = $false
    $CB_Drivers.IsChecked = $false
    $CB_Notifications.IsChecked = $false
    $CB_Startup.IsChecked = $false
    $CB_EventLog.IsChecked = $false
    $CB_DNS.IsChecked = $false
    $CB_Programs.IsChecked = $false
})

$BTN_OptimizeAll.Add_Click({
    $CB_TempFiles.IsChecked = $true
    $CB_Cache.IsChecked = $true
    $CB_Services.IsChecked = $true
    $CB_Telemetry.IsChecked = $true
    $CB_Bloatware.IsChecked = $true
    $CB_Drivers.IsChecked = $true
    $CB_Notifications.IsChecked = $true
    $CB_Startup.IsChecked = $true
    $CB_EventLog.IsChecked = $true
    $CB_DNS.IsChecked = $true
    $CB_Programs.IsChecked = $true
    
    # Simular click no botão Start
    $BTN_Start.RaiseEvent([System.Windows.RoutedEventArgs]::new([System.Windows.Controls.Button]::ClickEvent))
})
#endregion

$null = $Window.ShowDialog()
