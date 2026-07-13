# NEXUS OPTIMIZER v5.0 ULTIMATE - PREMIUM GUI
# Multi-tab professional interface with dashboard, tools, and real-time monitoring

# Requires -RunAsAdministrator

$identity = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$principal = New-Object System.Security.Principal.WindowsPrincipal($identity)
$admin = $principal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator)

if (-not $admin) {
    Start-Process powershell.exe -Verb RunAs -ArgumentList "-ExecutionPolicy Bypass -File `"$PSCommandPath`""
    Exit
}

Add-Type -AssemblyName PresentationFramework, PresentationCore, WindowsBase

$XAML = @"
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        Title="NEXUS OPTIMIZER v5.0 ULTIMATE - Professional Edition"
        WindowStartupLocation="CenterScreen"
        Background="#0a0e27"
        Foreground="#ffffff"
        Width="1200"
        Height="800">
    <Grid Background="#0a0e27">
        <DockPanel LastChildFill="True">
            
            <!-- Header with Logo -->
            <Border DockPanel.Dock="Top" Background="#1a1f3a" Height="80" Padding="20">
                <Grid>
                    <StackPanel VerticalAlignment="Center">
                        <TextBlock Text="NEXUS OPTIMIZER v5.0 ULTIMATE" FontSize="24" FontWeight="Bold" Foreground="#00d4ff"/>
                        <TextBlock Text="Professional Windows Optimization Suite • Discord: mirandadeveloper" FontSize="11" Foreground="#888888" Margin="0,5,0,0"/>
                    </StackPanel>
                    <StackPanel VerticalAlignment="Center" HorizontalAlignment="Right">
                        <TextBlock x:Name="TB_SystemInfo" Text="" FontSize="11" Foreground="#00cc88" TextAlignment="Right"/>
                    </StackPanel>
                </Grid>
            </Border>

            <!-- Tab Navigation -->
            <Border DockPanel.Dock="Top" Background="#0d1220" Height="50" Padding="10,0">
                <StackPanel Orientation="Horizontal" VerticalAlignment="Center">
                    <Button x:Name="TAB_Dashboard" Content="📊 Dashboard" Style="{DynamicResource TabButton}" Tag="0"/>
                    <Button x:Name="TAB_Cleanup" Content="🧹 Cleanup" Style="{DynamicResource TabButton}" Tag="1"/>
                    <Button x:Name="TAB_Performance" Content="⚡ Performance" Style="{DynamicResource TabButton}" Tag="2"/>
                    <Button x:Name="TAB_Programs" Content="📦 Programs" Style="{DynamicResource TabButton}" Tag="3"/>
                    <Button x:Name="TAB_Tools" Content="🔧 Tools" Style="{DynamicResource TabButton}" Tag="4"/>
                    <Button x:Name="TAB_Reports" Content="📄 Reports" Style="{DynamicResource TabButton}" Tag="5"/>
                </StackPanel>
            </Border>

            <!-- Content Area -->
            <Grid DockPanel.Dock="Bottom" Background="#0a0e27" Margin="10">
                
                <!-- Dashboard Tab -->
                <StackPanel x:Name="Panel_Dashboard" Background="#1a1f3a" Padding="20" Visibility="Visible">
                    <TextBlock Text="System Metrics" FontSize="16" FontWeight="Bold" Foreground="#00d4ff" Margin="0,0,0,15"/>
                    
                    <Grid Height="100">
                        <Grid.ColumnDefinitions>
                            <ColumnDefinition Width="*"/>
                            <ColumnDefinition Width="*"/>
                            <ColumnDefinition Width="*"/>
                        </Grid.ColumnDefinitions>
                        
                        <Border Background="#2a2f4a" CornerRadius="10" Padding="15" Margin="0,0,10,0">
                            <StackPanel VerticalAlignment="Center">
                                <TextBlock Text="CPU Usage" Foreground="#888888" FontSize="12"/>
                                <TextBlock x:Name="TB_CPU" Text="0%" FontSize="24" FontWeight="Bold" Foreground="#00d4ff"/>
                            </StackPanel>
                        </Border>
                        
                        <Border Background="#2a2f4a" CornerRadius="10" Padding="15" Margin="5,0,5,0" Grid.Column="1">
                            <StackPanel VerticalAlignment="Center">
                                <TextBlock Text="Memory" Foreground="#888888" FontSize="12"/>
                                <TextBlock x:Name="TB_RAM" Text="0 GB" FontSize="24" FontWeight="Bold" Foreground="#00cc88"/>
                            </StackPanel>
                        </Border>
                        
                        <Border Background="#2a2f4a" CornerRadius="10" Padding="15" Margin="10,0,0,0" Grid.Column="2">
                            <StackPanel VerticalAlignment="Center">
                                <TextBlock Text="Disk Free" Foreground="#888888" FontSize="12"/>
                                <TextBlock x:Name="TB_Disk" Text="0 GB" FontSize="24" FontWeight="Bold" Foreground="#ffaa00"/>
                            </StackPanel>
                        </Border>
                    </Grid>
                    
                    <StackPanel Margin="0,20,0,0">
                        <TextBlock Text="Quick Actions" FontSize="14" FontWeight="Bold" Foreground="#00d4ff" Margin="0,0,0,10"/>
                        <Grid>
                            <Grid.ColumnDefinitions>
                                <ColumnDefinition Width="*"/>
                                <ColumnDefinition Width="*"/>
                                <ColumnDefinition Width="*"/>
                            </Grid.ColumnDefinitions>
                            <Button x:Name="BTN_QuickClean" Content="Quick Clean" Background="#00d4ff" Foreground="black" Padding="15,10" FontWeight="Bold"/>
                            <Button Content="Optimize Now" Background="#00cc88" Foreground="black" Padding="15,10" FontWeight="Bold" Grid.Column="1" Margin="10,0"/>
                            <Button Content="Scan System" Background="#ff6b00" Foreground="white" Padding="15,10" FontWeight="Bold" Grid.Column="2" Margin="10,0,0,0"/>
                        </Grid>
                    </StackPanel>
                </StackPanel>

                <!-- Cleanup Tab -->
                <StackPanel x:Name="Panel_Cleanup" Background="#1a1f3a" Padding="20" Visibility="Collapsed">
                    <TextBlock Text="Advanced Cleanup Tools" FontSize="16" FontWeight="Bold" Foreground="#00d4ff" Margin="0,0,0,15"/>
                    <ItemsControl>
                        <Button Content="🌐 Clean Browser Data (Chrome, Firefox, Edge)" Padding="15,12" Margin="0,5" FontSize="11" Background="#2a2f4a" Foreground="#ffffff"/>
                        <Button Content="📝 Clean Registry (Safe)" Padding="15,12" Margin="0,5" FontSize="11" Background="#2a2f4a" Foreground="#ffffff"/>
                        <Button Content="🗑️ Clean Temp Files" Padding="15,12" Margin="0,5" FontSize="11" Background="#2a2f4a" Foreground="#ffffff"/>
                        <Button Content="💾 Clean Cache" Padding="15,12" Margin="0,5" FontSize="11" Background="#2a2f4a" Foreground="#ffffff"/>
                        <Button Content="📋 Clean Event Logs" Padding="15,12" Margin="0,5" FontSize="11" Background="#2a2f4a" Foreground="#ffffff"/>
                        <Button Content="📥 Clean Downloads" Padding="15,12" Margin="0,5" FontSize="11" Background="#2a2f4a" Foreground="#ffffff"/>
                    </ItemsControl>
                </StackPanel>

                <!-- Performance Tab -->
                <StackPanel x:Name="Panel_Performance" Background="#1a1f3a" Padding="20" Visibility="Collapsed">
                    <TextBlock Text="Performance Optimization" FontSize="16" FontWeight="Bold" Foreground="#00d4ff" Margin="0,0,0,15"/>
                    <ItemsControl>
                        <Button Content="⚡ RAM Optimizer (Real-time)" Padding="15,12" Margin="0,5" FontSize="11" Background="#2a2f4a" Foreground="#ffffff"/>
                        <Button Content="🎮 Game Mode (Max Performance)" Padding="15,12" Margin="0,5" FontSize="11" Background="#2a2f4a" Foreground="#ffffff"/>
                        <Button Content="🚀 SSD Optimization" Padding="15,12" Margin="0,5" FontSize="11" Background="#2a2f4a" Foreground="#ffffff"/>
                        <Button Content="🌐 Network Optimization" Padding="15,12" Margin="0,5" FontSize="11" Background="#2a2f4a" Foreground="#ffffff"/>
                        <Button Content="⚙️ Startup Programs Manager" Padding="15,12" Margin="0,5" FontSize="11" Background="#2a2f4a" Foreground="#ffffff"/>
                        <Button Content="💤 Sleep/Hibernation Optimizer" Padding="15,12" Margin="0,5" FontSize="11" Background="#2a2f4a" Foreground="#ffffff"/>
                    </ItemsControl>
                </StackPanel>

                <!-- Programs Tab -->
                <StackPanel x:Name="Panel_Programs" Background="#1a1f3a" Padding="20" Visibility="Collapsed">
                    <TextBlock Text="Program Management" FontSize="16" FontWeight="Bold" Foreground="#00d4ff" Margin="0,0,0,15"/>
                    <TextBlock Text="Installed Programs:" Foreground="#888888" FontSize="11"/>
                    <ListBox x:Name="LB_Programs" Background="#0d0e27" Foreground="#ffffff" Height="250" Margin="0,10,0,10"/>
                    <Button Content="🗑️ Uninstall Selected" Background="#cc0000" Foreground="white" Padding="15,10" FontWeight="Bold"/>
                </StackPanel>

                <!-- Tools Tab -->
                <StackPanel x:Name="Panel_Tools" Background="#1a1f3a" Padding="20" Visibility="Collapsed">
                    <TextBlock Text="System Tools" FontSize="16" FontWeight="Bold" Foreground="#00d4ff" Margin="0,0,0,15"/>
                    <ItemsControl>
                        <Button Content="📊 Disk Analyzer" Padding="15,12" Margin="0,5" FontSize="11" Background="#2a2f4a" Foreground="#ffffff"/>
                        <Button Content="🔍 Malware Scanner" Padding="15,12" Margin="0,5" FontSize="11" Background="#2a2f4a" Foreground="#ffffff"/>
                        <Button Content="⏮️ Restore Points Manager" Padding="15,12" Margin="0,5" FontSize="11" Background="#2a2f4a" Foreground="#ffffff"/>
                        <Button Content="💾 System Backup" Padding="15,12" Margin="0,5" FontSize="11" Background="#2a2f4a" Foreground="#ffffff"/>
                        <Button Content="⏱️ Scheduler" Padding="15,12" Margin="0,5" FontSize="11" Background="#2a2f4a" Foreground="#ffffff"/>
                        <Button Content="🖥️ GPU/Display Optimization" Padding="15,12" Margin="0,5" FontSize="11" Background="#2a2f4a" Foreground="#ffffff"/>
                    </ItemsControl>
                </StackPanel>

                <!-- Reports Tab -->
                <StackPanel x:Name="Panel_Reports" Background="#1a1f3a" Padding="20" Visibility="Collapsed">
                    <TextBlock Text="System Reports" FontSize="16" FontWeight="Bold" Foreground="#00d4ff" Margin="0,0,0,15"/>
                    <TextBox Background="#0d0e27" Foreground="#00ff00" Height="300" TextWrapping="Wrap" IsReadOnly="True" Padding="10" FontFamily="Courier New" FontSize="10"/>
                    <Button Content="📥 Export Report (PDF)" Background="#00d4ff" Foreground="black" Padding="15,10" FontWeight="Bold" Margin="0,10,0,0"/>
                </StackPanel>
            </Grid>

            <!-- Status Bar -->
            <Border DockPanel.Dock="Bottom" Background="#1a1f3a" Height="40" Padding="15,0" BorderThickness="0,1,0,0" BorderBrush="#2a2f4a">
                <Grid>
                    <StackPanel Orientation="Horizontal" VerticalAlignment="Center">
                        <TextBlock x:Name="TB_Status" Text="Ready" Foreground="#00cc88" FontSize="11"/>
                        <ProgressBar x:Name="PB_Progress" Width="200" Height="8" Margin="20,0,0,0" Background="#2a2f4a" Foreground="#00d4ff"/>
                    </StackPanel>
                    <TextBlock HorizontalAlignment="Right" VerticalAlignment="Center" Text="v5.0 ULTIMATE • Professional Edition" Foreground="#888888" FontSize="10"/>
                </Grid>
            </Border>
        </DockPanel>
    </Grid>
    
    <Window.Resources>
        <Style x:Key="TabButton" TargetType="Button">
            <Setter Property="Background" Value="Transparent"/>
            <Setter Property="Foreground" Value="#888888"/>
            <Setter Property="Padding" Value="15,0"/>
            <Setter Property="BorderThickness" Value="0"/>
            <Setter Property="FontWeight" Value="Bold"/>
            <Setter Property="Cursor" Value="Hand"/>
        </Style>
    </Window.Resources>
</Window>
"@

try {
    $Window = [Windows.Markup.XamlReader]::Parse($XAML)
    
    # Get controls
    $TB_SystemInfo = $Window.FindName("TB_SystemInfo")
    $TB_CPU = $Window.FindName("TB_CPU")
    $TB_RAM = $Window.FindName("TB_RAM")
    $TB_Disk = $Window.FindName("TB_Disk")
    $TB_Status = $Window.FindName("TB_Status")
    $PB_Progress = $Window.FindName("PB_Progress")
    
    # Get tab panels
    $Panel_Dashboard = $Window.FindName("Panel_Dashboard")
    $Panel_Cleanup = $Window.FindName("Panel_Cleanup")
    $Panel_Performance = $Window.FindName("Panel_Performance")
    $Panel_Programs = $Window.FindName("Panel_Programs")
    $Panel_Tools = $Window.FindName("Panel_Tools")
    $Panel_Reports = $Window.FindName("Panel_Reports")
    
    # Get tab buttons
    $TAB_Dashboard = $Window.FindName("TAB_Dashboard")
    $TAB_Cleanup = $Window.FindName("TAB_Cleanup")
    $TAB_Performance = $Window.FindName("TAB_Performance")
    $TAB_Programs = $Window.FindName("TAB_Programs")
    $TAB_Tools = $Window.FindName("TAB_Tools")
    $TAB_Reports = $Window.FindName("TAB_Reports")
    
    # Tab switching logic
    $tabs = @($Panel_Dashboard, $Panel_Cleanup, $Panel_Performance, $Panel_Programs, $Panel_Tools, $Panel_Reports)
    
    $TAB_Dashboard.Add_Click({
        $tabs | ForEach-Object { $_.Visibility = "Collapsed" }
        $Panel_Dashboard.Visibility = "Visible"
    })
    
    $TAB_Cleanup.Add_Click({
        $tabs | ForEach-Object { $_.Visibility = "Collapsed" }
        $Panel_Cleanup.Visibility = "Visible"
    })
    
    $TAB_Performance.Add_Click({
        $tabs | ForEach-Object { $_.Visibility = "Collapsed" }
        $Panel_Performance.Visibility = "Visible"
    })
    
    $TAB_Programs.Add_Click({
        $tabs | ForEach-Object { $_.Visibility = "Collapsed" }
        $Panel_Programs.Visibility = "Visible"
    })
    
    $TAB_Tools.Add_Click({
        $tabs | ForEach-Object { $_.Visibility = "Collapsed" }
        $Panel_Tools.Visibility = "Visible"
    })
    
    $TAB_Reports.Add_Click({
        $tabs | ForEach-Object { $_.Visibility = "Collapsed" }
        $Panel_Reports.Visibility = "Visible"
    })
    
    # Timer para atualizar métricas
    $timer = New-Object System.Windows.Threading.DispatcherTimer
    $timer.Interval = [timespan]::FromSeconds(2)
    $timer.Add_Tick({
        $cpu = (Get-WmiObject Win32_Processor).LoadPercentage
        $ram = [math]::Round((Get-WmiObject Win32_ComputerSystem).TotalPhysicalMemory / 1GB)
        $ramFree = [math]::Round((Get-WmiObject Win32_OperatingSystem).FreePhysicalMemory / 1MB / 1024)
        $disk = [math]::Round((Get-Volume -DriveLetter C).SizeRemaining / 1GB)
        
        $TB_CPU.Text = "$cpu%"
        $TB_RAM.Text = "$([math]::Max(0, $ram - $ramFree)) GB"
        $TB_Disk.Text = "$disk GB"
    })
    $timer.Start()
    
    $null = $Window.ShowDialog()
    
} catch {
    Write-Host "Error: $_" -ForegroundColor Red
}
