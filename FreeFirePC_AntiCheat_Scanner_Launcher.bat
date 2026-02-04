@echo off
REM This is a simple launcher for the main scanner
REM If the main scanner won't start, try this file instead

setlocal enabledelayedexpansion

REM Get the script directory
for %%I in ("%~dp0.") do set "SCRIPT_DIR=%%~fI"

REM Look for the main scanner in the same directory
if exist "%SCRIPT_DIR%\FreeFirePC_AntiCheat_Scanner.bat" (
    echo Launching FreeFirePC Anti-Cheat Scanner...
    echo.
    timeout /t 1 /nobreak
    call "%SCRIPT_DIR%\FreeFirePC_AntiCheat_Scanner.bat"
    exit /b 0
) else (
    echo ERROR: FreeFirePC_AntiCheat_Scanner.bat not found!
    echo.
    echo Make sure both files are in the same folder:
    echo - FreeFirePC_AntiCheat_Scanner.bat
    echo - FreeFirePC_AntiCheat_Scanner_Launcher.bat
    echo.
    pause
    exit /b 1
)
