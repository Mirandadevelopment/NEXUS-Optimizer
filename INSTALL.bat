@echo off
REM NEXUS OPTIMIZER - Installer
REM Author: mirandadeveloper
REM Description: Instala e executa o NEXUS OPTIMIZER

title NEXUS OPTIMIZER Installer
color 0A
cls

echo.
echo ??????????????????????????????????????????
echo ?   NEXUS OPTIMIZER v3.0 Installer       ?
echo ?   Discord: mirandadeveloper            ?
echo ??????????????????????????????????????????
echo.

REM Verificar se tem privil?gios de admin
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo [!] Erro: Este script requer privil?gios de administrador!
    echo [+] Clique com direito no arquivo e selecione "Executar como administrador"
    echo.
    pause
    exit /b 1
)

echo [+] Privil?gios de administrador confirmados
echo.

REM Buscar o script principal
set ScriptPath=%~dp0src\NEXUS-OPTIMIZER.ps1

if not exist "%ScriptPath%" (
    echo [!] Erro: NEXUS-OPTIMIZER.ps1 n?o encontrado em: %ScriptPath%
    pause
    exit /b 1
)

echo [+] Script encontrado: %ScriptPath%
echo.

REM Executar o script PowerShell
echo [+] Iniciando NEXUS OPTIMIZER...
echo.

powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%ScriptPath%"

if %errorlevel% neq 0 (
    echo.
    echo [!] Erro ao executar o script
    pause
    exit /b 1
)

echo.
echo [+] Instala??o conclu?da com sucesso!
pause
exit /b 0
