@echo off
chcp 65001 > nul
setlocal
title Copilot Key to VS Code
cd /d "%~dp0"

rem ---------------------------------------------------------------------------
rem Installer for Copilot Key to VS Code.
rem Options: try it now, install permanently (shortcut in the Windows Startup
rem folder) or restore Copilot (stop the remap and remove the shortcut).
rem ---------------------------------------------------------------------------

if not exist "CopilotToVSCode.ps1" goto missing
if not exist "LanzadorCopilot.vbs" goto missing

echo ============================================
echo    Copilot Key to VS Code
echo ============================================
echo.
echo Select language / Elige idioma / Escolhe idioma:
echo   1. English
echo   2. Español
echo   3. Galego
echo.
set "lng="
set /p "lng=Choice / Opción / Opçom: "
if "%lng%"=="2" goto lang-es
if "%lng%"=="3" goto lang-gl

:lang-en
set "M_TITLE=MAIN MENU"
set "M_TEST=1. Try it now (temporary session, visible window)"
set "M_INST=2. Install permanently (start with Windows)"
set "M_REST=3. Restore Copilot (stop the remap and uninstall)"
set "M_EXIT=4. Exit"
set "M_CHOOSE=Choose an option:"
set "M_ACTIVE=The remap is already running."
set "M_LAUNCH=Starting a test session. A PowerShell window will open; close it to stop the remap."
set "M_TESTOK=Test session started. Press the Copilot key to open VS Code."
set "M_CREATING=Creating the startup shortcut..."
set "M_SHORTCUT_OK=Startup shortcut created."
set "M_STARTING=Starting the remap in the background..."
set "M_INSTOK=Installed. The remap will start automatically with Windows."
set "M_STOPPING=Stopping the remap and removing the startup shortcut..."
set "M_RESTORED=Done. Copilot works normally again."
set "M_PRESS=Press any key to return to the menu..."
goto menu

:lang-es
set "M_TITLE=MENU PRINCIPAL"
set "M_TEST=1. Probar ahora (sesión temporal, ventana visible)"
set "M_INST=2. Instalar para siempre (inicio con Windows)"
set "M_REST=3. Restaurar Copilot (detener el remapeo y desinstalar)"
set "M_EXIT=4. Salir"
set "M_CHOOSE=Elige una opción:"
set "M_ACTIVE=El remapeo ya está en ejecución."
set "M_LAUNCH=Iniciando sesión de prueba. Se abrirá una ventana de PowerShell; ciérrala para detener el remapeo."
set "M_TESTOK=Sesión de prueba iniciada. Pulsa la tecla Copilot para abrir VS Code."
set "M_CREATING=Creando el acceso directo de inicio..."
set "M_SHORTCUT_OK=Acceso directo de inicio creado."
set "M_STARTING=Iniciando el remapeo en segundo plano..."
set "M_INSTOK=Instalado. El remapeo se iniciará automaticamente con Windows."
set "M_STOPPING=Deteniendo el remapeo y eliminando el acceso directo de inicio..."
set "M_RESTORED=Listo. Copilot vuelve a funcionar con normalidad."
set "M_PRESS=Pulsa cualquier tecla para volver al menu..."
goto menu

:lang-gl
set "M_TITLE=MENU PRINCIPAL"
set "M_TEST=1. Probar agora (sessom temporal, janela vissível)"
set "M_INST=2. Instalar para sempre (início com Windows)"
set "M_REST=3. Restaurar Copilot (deter o remapeio e desinstalar)"
set "M_EXIT=4. Sair"
set "M_CHOOSE=Escolhe uma opçom:"
set "M_ACTIVE=O remapeio já está em execuçom."
set "M_LAUNCH=Iniciando sessom de prova. Abrira-se uma janela de PowerShell; pecha-a para deter o remapeio."
set "M_TESTOK=Sessom de prova iniciada. Prime a tecla Copilot para abrir VS Code."
set "M_CREATING=Criando o acesso direito de início..."
set "M_SHORTCUT_OK=Acesso direito de início criado."
set "M_STARTING=Iniciando o remapeio em segundo plano..."
set "M_INSTOK=Instalado. O remapeio iniciará-se automaticamente com Windows."
set "M_STOPPING=Detendo o remapeio e eliminando o acesso direito de início..."
set "M_RESTORED=Feito. Copilot volve funcionar com normalidade."
set "M_PRESS=Prime qualquer tecla para volver ao menu..."
goto menu

rem ---------------------------------------------------------------------------

:menu
cls
echo ============================================
echo    Copilot Key to VS Code  -  %M_TITLE%
echo ============================================
echo.
echo   %M_TEST%
echo   %M_INST%
echo   %M_REST%
echo   %M_EXIT%
echo.
echo   %M_CHOOSE%
set "opt="
set /p "opt=> " || exit /b 0
if "%opt%"=="1" goto opt-test
if "%opt%"=="2" goto opt-install
if "%opt%"=="3" goto opt-restore
if "%opt%"=="4" exit /b 0
goto menu

:opt-test
call :check-running
if errorlevel 1 (
    echo.
    echo %M_ACTIVE%
    echo %M_PRESS%
    pause >nul
    goto menu
)
echo.
echo %M_LAUNCH%
start "CopilotKeyToVSCode (test)" powershell.exe -NoProfile -ExecutionPolicy Bypass -File "CopilotToVSCode.ps1"
echo %M_TESTOK%
echo.
echo %M_PRESS%
pause >nul
goto menu

:opt-install
echo.
echo %M_CREATING%
powershell -NoProfile -Command "$ws = New-Object -ComObject WScript.Shell; $s = $ws.CreateShortcut([Environment]::GetFolderPath('Startup') + '\CopilotKeyToVSCode.lnk'); $s.TargetPath = '%~dp0LanzadorCopilot.vbs'; $s.WorkingDirectory = '%~dp0'; $s.Save()"
if errorlevel 1 (
    echo ERROR: could not create the startup shortcut.
    echo %M_PRESS%
    pause >nul
    goto menu
)
echo %M_SHORTCUT_OK%
call :check-running
if errorlevel 1 (
    echo %M_ACTIVE%
) else (
    echo %M_STARTING%
    wscript.exe "LanzadorCopilot.vbs"
    echo %M_INSTOK%
)
echo.
echo %M_PRESS%
pause >nul
goto menu

:opt-restore
echo.
echo %M_STOPPING%
powershell -NoProfile -Command "Get-CimInstance Win32_Process -Filter \"Name='powershell.exe'\" | Where-Object { $_.ProcessId -ne $PID -and $_.CommandLine -match 'CopilotToVSCode.ps1' } | ForEach-Object { Stop-Process -Id $_.ProcessId -Force }; exit 0"
del "%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\CopilotKeyToVSCode.lnk" >nul 2>&1
del "%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\LanzadorCopilot.vbs" >nul 2>&1
echo %M_RESTORED%
echo.
echo %M_PRESS%
pause >nul
goto menu

:check-running
powershell -NoProfile -Command "exit [int](@(Get-CimInstance Win32_Process -Filter \"Name='powershell.exe'\" | Where-Object { $_.ProcessId -ne $PID -and $_.CommandLine -match 'CopilotToVSCode.ps1' }).Count -gt 0)"
exit /b %errorlevel%

:missing
echo.
echo ERROR: CopilotToVSCode.ps1 and LanzadorCopilot.vbs must be in the same
echo folder as this installer.
echo ERROR: CopilotToVSCode.ps1 y LanzadorCopilot.vbs deben estar en la misma
echo carpeta que este instalador.
echo ERRO: CopilotToVSCode.ps1 e LanzadorCopilot.vbs deben estar no mesmo
echo cartafol que este instalador.
echo.
pause
exit /b 1
