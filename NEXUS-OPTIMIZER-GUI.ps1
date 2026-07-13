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
Add-Type -AssemblyName PresentationFramework, PresentationCore, WindowsBase
#endregion

#region Languages
$Languages = @{
    'pt-br' = @{
        'title' = 'NEXUS OPTIMIZER v4.0'
        'select_lang' = 'Selecione os Recursos'
        'temp_files' = 'Limpeza de Temp Files'
        'cache' = 'Limpeza de Cache'
        'services' = 'Otimizar Servicos'
        'telemetry' = 'Desabilitar Telemetria'
        'bloatware' = 'Remover Bloatware'
        'drivers' = 'Limpar Drivers'
        'notifications' = 'Desabilitar Notificacoes'
        'startup' = 'Otimizar Startup'
        'eventlog' = 'Limpar Event Viewer'
        'dns' = 'Flush DNS'
        'programs' = 'Desinstalar Programas'
        'start' = 'INICIAR OTIMIZACAO'
        'cancel' = 'Cancelar'
        'discord' = 'Discord: mirandadeveloper'
        'select_all' = 'Selecionar Tudo'
        'deselect_all' = 'Desselecionar Tudo'
        'optimize_all' = 'Otimizar Tudo'
        'status' = 'Status:'
        'completed' = 'Concluido!'
        'running' = 'Executando...'
        'duration' = 'Duracao:'
    }
    'en-us' = @{
        'title' = 'NEXUS OPTIMIZER v4.0'
        'select_lang' = 'Select Resources'
        'temp_files' = 'Clean Temp Files'
        'cache' = 'Clean Cache'
        'services' = 'Optimize Services'
        'telemetry' = 'Disable Telemetry'
        'bloatware' = 'Remove Bloatware'
        'drivers' = 'Clean Drivers'
        'notifications' = 'Disable Notifications'
        'startup' = 'Optimize Startup'
        'eventlog' = 'Clean Event Viewer'
        'dns' = 'Flush DNS'
        'programs' = 'Uninstall Programs'
        'start' = 'START OPTIMIZATION'
        'cancel' = 'Cancel'
        'discord' = 'Discord: mirandadeveloper'
        'select_all' = 'Select All'
        'deselect_all' = 'Deselect All'
        'optimize_all' = 'Optimize All'
        'status' = 'Status:'
        'completed' = 'Completed!'
        'running' = 'Running...'
        'duration' = 'Duration:'
    }
    'es-es' = @{
        'title' = 'NEXUS OPTIMIZER v4.0'
        'select_lang' = 'Seleccione Recursos'
        'temp_files' = 'Limpiar Archivos Temp'
        'cache' = 'Limpiar Cache'
        'services' = 'Optimizar Servicios'
        'telemetry' = 'Desactivar Telemetria'
        'bloatware' = 'Eliminar Bloatware'
        'drivers' = 'Limpiar Drivers'
        'notifications' = 'Desactivar Notificaciones'
        'startup' = 'Optimizar Inicio'
        'eventlog' = 'Limpiar Event Viewer'
        'dns' = 'Vaciar DNS'
        'programs' = 'Desinstalar Programas'
        'start' = 'INICIAR OPTIMIZACION'
        'cancel' = 'Cancelar'
        'discord' = 'Discord: mirandadeveloper'
        'select_all' = 'Seleccionar Todo'
        'deselect_all' = 'Deseleccionar Todo'
        'optimize_all' = 'Optimizar Todo'
        'status' = 'Estado:'
        'completed' = 'Completado!'
        'running' = 'En ejecucion...'
        'duration' = 'Duracion:'
    }
}

$SystemLanguage = ([System.Globalization.CultureInfo]::CurrentCulture.Name).ToLower()
if (-not $Languages.ContainsKey($SystemLanguage)) { $SystemLanguage = 'en-us' }
$Lang = $Languages[$SystemLanguage]
#endregion

#region XAML UI (Fixed)
$XAML = @"
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        Title="$($Lang.title)"
        WindowStartupLocation="CenterScreen"
        Background="#1e1e1e"
        Foreground="#ffffff"
        Width="950"
        Height="750">
    <Grid Background="#1e1e1e">
        <DockPanel LastChildFill="True" Margin="15">
            
            <!-- Header -->
            <Border DockPanel.Dock="Top" Background="#0d0d0d" CornerRadius="5" Padding="15" Margin="0,0,0,15">
                <StackPanel>
                    <TextBlock Text="$($Lang.title)" FontSize="28" FontWeight="Bold" Foreground="#00d4ff"/>
                    <TextBlock Text="$($Lang.discord)" FontSize="11" Foreground="#ff6b00" Margin="0,5,0,0"/>
                </StackPanel>
            </Border>

            <!-- Buttons Bar -->
            <StackPanel DockPanel.Dock="Top" Orientation="Horizontal" Margin="0,0,0,10" Height="40">
                <Button x:Name="BTN_SelectAll" Content="$($Lang.select_all)" Background="#00a8cc" Foreground="white" Padding="15,10" Margin="0,0,5,0" FontWeight="Bold"/>
                <Button x:Name="BTN_DeselectAll" Content="$($Lang.deselect_all)" Background="#555555" Foreground="white" Padding="15,10" Margin="5,0,5,0" FontWeight="Bold"/>
                <Button x:Name="BTN_OptimizeAll" Content="$($Lang.optimize_all)" Background="#00cc88" Foreground="black" Padding="15,10" Margin="5,0,0,0" FontWeight="Bold"/>
            </StackPanel>

            <!-- Checkboxes -->
            <Border DockPanel.Dock="Top" Background="#2d2d2d" CornerRadius="5" Padding="15" Margin="0,0,0,15">
                <ScrollViewer VerticalScrollBarVisibility="Auto" Height="250">
                    <StackPanel x:Name="PANEL_Checkboxes">
                        <CheckBox x:Name="CB_TempFiles" Content="$($Lang.temp_files)" Foreground="#ffffff" Margin="0,5" FontSize="11" IsChecked="True" Padding="10,0"/>
                        <CheckBox x:Name="CB_Cache" Content="$($Lang.cache)" Foreground="#ffffff" Margin="0,5" FontSize="11" IsChecked="True" Padding="10,0"/>
                        <CheckBox x:Name="CB_Services" Content="$($Lang.services)" Foreground="#ffffff" Margin="0,5" FontSize="11" IsChecked="True" Padding="10,0"/>
                        <CheckBox x:Name="CB_Telemetry" Content="$($Lang.telemetry)" Foreground="#ffffff" Margin="0,5" FontSize="11" IsChecked="True" Padding="10,0"/>
                        <CheckBox x:Name="CB_Bloatware" Content="$($Lang.bloatware)" Foreground="#ffffff" Margin="0,5" FontSize="11" Padding="10,0"/>
                        <CheckBox x:Name="CB_Drivers" Content="$($Lang.drivers)" Foreground="#ffffff" Margin="0,5" FontSize="11" Padding="10,0"/>
                        <CheckBox x:Name="CB_Notifications" Content="$($Lang.notifications)" Foreground="#ffffff" Margin="0,5" FontSize="11" IsChecked="True" Padding="10,0"/>
                        <CheckBox x:Name="CB_Startup" Content="$($Lang.startup)" Foreground="#ffffff" Margin="0,5" FontSize="11" Padding="10,0"/>
                        <CheckBox x:Name="CB_EventLog" Content="$($Lang.eventlog)" Foreground="#ffffff" Margin="0,5" FontSize="11" Padding="10,0"/>
                        <CheckBox x:Name="CB_DNS" Content="$($Lang.dns)" Foreground="#ffffff" Margin="0,5" FontSize="11" IsChecked="True" Padding="10,0"/>
                    </StackPanel>
                </ScrollViewer>
            </Border>

            <!-- Output Log -->
            <StackPanel DockPanel.Dock="Bottom" Margin="0,15,0,0">
                <Grid Margin="0,0,0,10" Height="30">
                    <Grid.ColumnDefinitions>
                        <ColumnDefinition Width="*"/>
                        <ColumnDefinition Width="200"/>
                    </Grid.ColumnDefinitions>
                    <TextBlock x:Name="TB_Status" Text="" Foreground="#00ff00" FontSize="11" Grid.Column="0" VerticalAlignment="Center"/>
                    <ProgressBar x:Name="PB_Progress" Grid.Column="1" Background="#333333" Foreground="#00d4ff" Margin="10,0,0,0"/>
                </Grid>

                <TextBox x:Name="TB_Output" 
                         Background="#0d0d0d" 
                         Foreground="#00ff00"
                         Height="150"
                         TextWrapping="Wrap"
                         VerticalScrollBarVisibility="Auto"
                         FontFamily="Courier New"
                         FontSize="9"
                         IsReadOnly="True"
                         Padding="10"
                         Margin="0,0,0,10"
                         Opacity="0.95"/>

                <Grid Height="50">
                    <Grid.ColumnDefinitions>
                        <ColumnDefinition Width="*"/>
                        <ColumnDefinition Width="200"/>
                    </Grid.ColumnDefinitions>
                    <Button x:Name="BTN_Start" Content="$($Lang.start)" Background="#00d4ff" Foreground="black" FontSize="12" FontWeight="Bold" Grid.Column="0" Margin="0,0,5,0" Cursor="Hand"/>
                    <Button x:Name="BTN_Cancel" Content="$($Lang.cancel)" Background="#cc0000" Foreground="white" FontSize="12" FontWeight="Bold" Grid.Column="1" Margin="5,0,0,0" Cursor="Hand"/>
                </Grid>
            </StackPanel>
        </DockPanel>
    </Grid>
</Window>
"@

try {
    $Window = [Windows.Markup.XamlReader]::Parse($XAML)
} catch {
    Write-Host "XAML Parse Error: $_" -ForegroundColor Red
    exit 1
}

# Get Controls
$CB_TempFiles = $Window.FindName("CB_TempFiles")
$CB_Cache = $Window.FindName("CB_Cache")
$CB_Services = $Window.FindName("CB_Services")
$CB_Telemetry = $Window.FindName("CB_Telemetry")
$CB_Bloatware = $Window.FindName("CB_Bloatware")
$CB_Drivers = $Window.FindName("CB_Drivers")
$CB_Notifications = $Window.FindName("CB_Notifications")
$CB_Startup = $Window.FindName("CB_Startup")
$CB_EventLog = $Window.FindName("CB_EventLog")
$CB_DNS = $Window.FindName("CB_DNS")
$TB_Output = $Window.FindName("TB_Output")
$TB_Status = $Window.FindName("TB_Status")
$PB_Progress = $Window.FindName("PB_Progress")
$BTN_Start = $Window.FindName("BTN_Start")
$BTN_Cancel = $Window.FindName("BTN_Cancel")
$BTN_SelectAll = $Window.FindName("BTN_SelectAll")
$BTN_DeselectAll = $Window.FindName("BTN_DeselectAll")
$BTN_OptimizeAll = $Window.FindName("BTN_OptimizeAll")
#endregion

#region Functions
function Add-Log {
    param([string]$Message)
    $TB_Output.Dispatcher.Invoke([action]{
        $TB_Output.AppendText("[$(Get-Date -Format 'HH:mm:ss')] $Message`n")
        $TB_Output.ScrollToEnd()
    })
}

function Set-Status {
    param([string]$Text, [int]$Progress = 0)
    $TB_Status.Dispatcher.Invoke([action]{
        $TB_Status.Text = $Text
        $PB_Progress.Value = [Math]::Min($Progress, 100)
    })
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
        $Bloatware = @('Microsoft.BingWeather', 'Microsoft.GetHelp', 'Microsoft.MicrosoftStickyNotes', 'Microsoft.MicrosoftSolitaireCollection')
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
#endregion

#region Event Handlers
$BTN_Start.Add_Click({
    $BTN_Start.IsEnabled = $false
    $BTN_Cancel.IsEnabled = $false
    
    $startTime = Get-Date
    $total = 10
    $current = 0
    
    if ($CB_TempFiles.IsChecked) { 
        Clean-TempFiles
        $current++
        Set-Status "$($Lang.running) ($current/$total)" ([int]($current/$total*100))
        Start-Sleep -Milliseconds 500
    }
    
    if ($CB_Cache.IsChecked) { 
        Clean-Cache
        $current++
        Set-Status "$($Lang.running) ($current/$total)" ([int]($current/$total*100))
        Start-Sleep -Milliseconds 500
    }
    
    if ($CB_Services.IsChecked) { 
        Disable-Services
        $current++
        Set-Status "$($Lang.running) ($current/$total)" ([int]($current/$total*100))
        Start-Sleep -Milliseconds 500
    }
    
    if ($CB_Telemetry.IsChecked) { 
        Disable-Telemetry
        $current++
        Set-Status "$($Lang.running) ($current/$total)" ([int]($current/$total*100))
        Start-Sleep -Milliseconds 500
    }
    
    if ($CB_Bloatware.IsChecked) { 
        Remove-Bloatware
        $current++
        Set-Status "$($Lang.running) ($current/$total)" ([int]($current/$total*100))
        Start-Sleep -Milliseconds 500
    }
    
    if ($CB_Drivers.IsChecked) { 
        Clean-Drivers
        $current++
        Set-Status "$($Lang.running) ($current/$total)" ([int]($current/$total*100))
        Start-Sleep -Milliseconds 500
    }
    
    if ($CB_Notifications.IsChecked) { 
        Disable-Notifications
        $current++
        Set-Status "$($Lang.running) ($current/$total)" ([int]($current/$total*100))
        Start-Sleep -Milliseconds 500
    }
    
    if ($CB_Startup.IsChecked) { 
        Optimize-Startup
        $current++
        Set-Status "$($Lang.running) ($current/$total)" ([int]($current/$total*100))
        Start-Sleep -Milliseconds 500
    }
    
    if ($CB_EventLog.IsChecked) { 
        Clean-EventLog
        $current++
        Set-Status "$($Lang.running) ($current/$total)" ([int]($current/$total*100))
        Start-Sleep -Milliseconds 500
    }
    
    if ($CB_DNS.IsChecked) { 
        Flush-DNS
        $current++
        Set-Status "$($Lang.running) ($current/$total)" ([int]($current/$total*100))
        Start-Sleep -Milliseconds 500
    }
    
    $endTime = Get-Date
    $duration = ($endTime - $startTime).TotalSeconds
    
    Add-Log ""
    Add-Log "✅ $($Lang.completed) - $($Lang.duration) $([Math]::Round($duration, 2))s"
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
    
    Start-Sleep -Milliseconds 200
    $BTN_Start.RaiseEvent([System.Windows.RoutedEventArgs]::new([System.Windows.Controls.Button]::ClickEvent))
})
#endregion

$null = $Window.ShowDialog()
