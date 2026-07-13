#requires -RunAsAdministrator
Add-Type -AssemblyName PresentationFramework
Add-Type -AssemblyName System.Windows.Forms

$xaml = @"
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        Title="NEXUS OPTIMIZER v7.0 ULTIMATE WORLD CLASS" 
        Height="800" 
        Width="1200" 
        Background="#1E1E1E"
        Foreground="#FFFFFF"
        WindowStartupLocation="CenterScreen"
        Icon="C:\Windows\System32\taskmgr.exe">
    
    <DockPanel LastChildFill="True">
        <!-- Header -->
        <StackPanel DockPanel.Dock="Top" Background="#0D47A1" Height="80" Padding="20">
            <TextBlock Text="🏆 NEXUS OPTIMIZER v7.0 ULTIMATE WORLD CLASS" 
                       FontSize="24" 
                       FontWeight="Bold" 
                       Foreground="#FFFFFF"/>
            <TextBlock Text="The Most Powerful Windows Optimization Suite In The WORLD | Discord: mirandadeveloper" 
                       FontSize="14" 
                       Foreground="#B3E5FC"
                       Margin="0,5,0,0"/>
        </StackPanel>
        
        <!-- Main Content -->
        <Grid DockPanel.Dock="Top" Height="*">
            <Grid.ColumnDefinitions>
                <ColumnDefinition Width="200"/>
                <ColumnDefinition Width="*"/>
            </Grid.ColumnDefinitions>
            
            <!-- Sidebar Menu -->
            <StackPanel Grid.Column="0" Background="#2A2A2A" Padding="10">
                <TextBlock Text="📊 MAIN TABS" FontSize="14" FontWeight="Bold" Margin="0,0,0,10" Foreground="#64B5F6"/>
                <Button Content="📊 Dashboard" Height="40" Margin="0,5" Background="#1565C0" Foreground="#FFFFFF" FontSize="12" FontWeight="Bold"/>
                <Button Content="🧹 Cleaning (50+)" Height="40" Margin="0,5" Background="#1565C0" Foreground="#FFFFFF" FontSize="12" FontWeight="Bold"/>
                <Button Content="⚡ Performance (40+)" Height="40" Margin="0,5" Background="#1565C0" Foreground="#FFFFFF" FontSize="12" FontWeight="Bold"/>
                <Button Content="🎮 Gaming (30+)" Height="40" Margin="0,5" Background="#1565C0" Foreground="#FFFFFF" FontSize="12" FontWeight="Bold"/>
                <Button Content="🔧 System (60+)" Height="40" Margin="0,5" Background="#1565C0" Foreground="#FFFFFF" FontSize="12" FontWeight="Bold"/>
                <Button Content="📦 Programs" Height="40" Margin="0,5" Background="#1565C0" Foreground="#FFFFFF" FontSize="12" FontWeight="Bold"/>
                <Button Content="🌐 Network (25+)" Height="40" Margin="0,5" Background="#1565C0" Foreground="#FFFFFF" FontSize="12" FontWeight="Bold"/>
                <Button Content="🔐 Security (35+)" Height="40" Margin="0,5" Background="#1565C0" Foreground="#FFFFFF" FontSize="12" FontWeight="Bold"/>
                <Button Content="📁 Registry" Height="40" Margin="0,5" Background="#1565C0" Foreground="#FFFFFF" FontSize="12" FontWeight="Bold"/>
                <Button Content="🚀 Advanced (50+)" Height="40" Margin="0,5" Background="#1565C0" Foreground="#FFFFFF" FontSize="12" FontWeight="Bold"/>
                <Button Content="📊 Reports" Height="40" Margin="0,5" Background="#1565C0" Foreground="#FFFFFF" FontSize="12" FontWeight="Bold"/>
                
                <TextBlock Text="⚙️ ACTIONS" FontSize="14" FontWeight="Bold" Margin="0,20,0,10" Foreground="#64B5F6"/>
                <Button Content="▶️ Optimize All" Height="40" Margin="0,5" Background="#00897B" Foreground="#FFFFFF" FontSize="12" FontWeight="Bold"/>
                <Button Content="💾 Create Backup" Height="40" Margin="0,5" Background="#F57C00" Foreground="#FFFFFF" FontSize="12" FontWeight="Bold"/>
                <Button Content="↩️ Restore" Height="40" Margin="0,5" Background="#C62828" Foreground="#FFFFFF" FontSize="12" FontWeight="Bold"/>
                <Button Content="⚙️ Settings" Height="40" Margin="0,5" Background="#512DA8" Foreground="#FFFFFF" FontSize="12" FontWeight="Bold"/>
            </StackPanel>
            
            <!-- Content Area -->
            <Border Grid.Column="1" Background="#1E1E1E" Padding="20">
                <ScrollViewer>
                    <StackPanel>
                        <TextBlock Text="📊 DASHBOARD" FontSize="20" FontWeight="Bold" Foreground="#64B5F6" Margin="0,0,0,20"/>
                        
                        <!-- System Stats -->
                        <Grid Background="#2A2A2A" Padding="20" CornerRadius="5" Margin="0,0,0,20">
                            <Grid.ColumnDefinitions>
                                <ColumnDefinition Width="*"/>
                                <ColumnDefinition Width="*"/>
                                <ColumnDefinition Width="*"/>
                                <ColumnDefinition Width="*"/>
                            </Grid.ColumnDefinitions>
                            
                            <StackPanel Grid.Column="0">
                                <TextBlock Text="CPU Usage" FontSize="12" Foreground="#90CAF9"/>
                                <TextBlock Text="45%" FontSize="20" FontWeight="Bold" Foreground="#4CAF50"/>
                            </StackPanel>
                            <StackPanel Grid.Column="1">
                                <TextBlock Text="RAM Usage" FontSize="12" Foreground="#90CAF9"/>
                                <TextBlock Text="8.2 GB / 16 GB" FontSize="20" FontWeight="Bold" Foreground="#4CAF50"/>
                            </StackPanel>
                            <StackPanel Grid.Column="2">
                                <TextBlock Text="Disk Usage" FontSize="12" Foreground="#90CAF9"/>
                                <TextBlock Text="524 GB / 1 TB" FontSize="20" FontWeight="Bold" Foreground="#FFC107"/>
                            </StackPanel>
                            <StackPanel Grid.Column="3">
                                <TextBlock Text="Network" FontSize="12" Foreground="#90CAF9"/>
                                <TextBlock Text="Connected" FontSize="20" FontWeight="Bold" Foreground="#4CAF50"/>
                            </StackPanel>
                        </Grid>
                        
                        <!-- Quick Actions -->
                        <TextBlock Text="Quick Actions" FontSize="16" FontWeight="Bold" Foreground="#64B5F6" Margin="0,0,0,10"/>
                        <Grid Background="#2A2A2A" Padding="20" CornerRadius="5">
                            <Grid.ColumnDefinitions>
                                <ColumnDefinition Width="*"/>
                                <ColumnDefinition Width="*"/>
                                <ColumnDefinition Width="*"/>
                                <ColumnDefinition Width="*"/>
                            </Grid.ColumnDefinitions>
                            
                            <Button Grid.Column="0" Content="🧹 Clean Now" Height="50" Margin="5" Background="#00897B"/>
                            <Button Grid.Column="1" Content="⚡ Optimize" Height="50" Margin="5" Background="#1565C0"/>
                            <Button Grid.Column="2" Content="🎮 Gaming Mode" Height="50" Margin="5" Background="#F57C00"/>
                            <Button Grid.Column="3" Content="🛡️ Security Scan" Height="50" Margin="5" Background="#C62828"/>
                        </Grid>
                    </StackPanel>
                </ScrollViewer>
            </Border>
        </Grid>
        
        <!-- Footer -->
        <StatusBar DockPanel.Dock="Bottom" Background="#0D47A1" Height="40">
            <StatusBarItem>
                <TextBlock Text="✅ Ready | System Healthy | v7.0 ULTIMATE WORLD CLASS" Foreground="#B3E5FC"/>
            </StatusBarItem>
        </StatusBar>
    </DockPanel>
</Window>
"@

try {
    [xml]$xaml_data = $xaml
    $reader = New-Object System.Xml.XmlNodeReader $xaml_data
    $window = [Windows.Markup.XamlReader]::Load($reader)
    
    $window.ShowDialog() | Out-Null
}
catch {
    Write-Error "GUI Error: $_"
}
