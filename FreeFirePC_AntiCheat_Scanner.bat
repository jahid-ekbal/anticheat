@echo off
REM ============================================================================
REM FREEFIRE PC - ANTI-CHEAT DETECTION SCANNER v1.0
REM ============================================================================
REM
REM LEGAL DISCLAIMER:
REM ===============================================================================
REM This tool is designed ONLY for:
REM - System administrators performing security audits
REM - Players checking their own systems for violations
REM - Game studios detecting unauthorized modifications
REM
REM DO NOT USE TO:
REM - Bypass anti-cheat systems
REM - Modify game files or memory
REM - Distribute cheats or hacks
REM - Damage other systems
REM
REM This tool performs READ-ONLY detection only. No system modifications occur.
REM By running this tool, you agree to use it lawfully and responsibly.
REM ===============================================================================
REM
REM PURPOSE:
REM - Scan for known cheat indicators
REM - Detect suspicious processes and DLLs
REM - Identify VM/VPS/Hardware anomalies
REM - Generate timestamped report
REM
REM AUTHOR: Security Detection Tool
REM VERSION: 1.0
REM DATE: February 2026
REM
REM ============================================================================

setlocal enabledelayedexpansion

REM ============================================================================
REM OUTPUT FUNCTION DEFINITION
REM ============================================================================

REM Function to write to both console and report file
REM Usage: call :writeOutput "message" [severity_level]
REM severity_level: INFO, WARNING, ALERT, OK, CAUTION (optional)

:writeOutput
setlocal enabledelayedexpansion
set "output_msg=%~1"
set "severity=%~2"

if "%severity%"=="" set "severity=INFO"

REM Add color coding to console
if "%severity%"=="ALERT" (
    color 0C
) else if "%severity%"=="WARNING" (
    color 0E
) else if "%severity%"=="CAUTION" (
    color 0D
) else if "%severity%"=="OK" (
    color 0A
)

echo [%severity%] !output_msg!
echo [%severity%] !output_msg! >> %reportfile%

endlocal
exit /b 0

REM ============================================================================
REM LOGIN AUTHENTICATION
REM ============================================================================

color 0B
cls
echo.
echo ============================================================================
echo                    TEAM REGIX - SECURITY DIVISION
echo              FreeFirePC Anti-Cheat Detection Scanner v1.0
echo ============================================================================
echo.
echo This tool is made by TEAM REGIX
echo.

set loginattempts=0
set maxattempts=3

:login_prompt
if %loginattempts% geq %maxattempts% (
    echo.
    echo ============================================================================
    echo [ERROR] Maximum login attempts exceeded (%maxattempts%^)
    echo ============================================================================
    echo.
    echo Access Denied. Tool will close.
    echo.
    pause
    exit /b 1
)

set /p username="Enter Username: "
set /p password="Enter Password: "

if "%username%"=="regix" (
    if "%password%"=="jahid" (
        color 0A
        cls
        echo.
        echo ============================================================================
        echo                    [OK] AUTHENTICATION SUCCESSFUL
        echo ============================================================================
        echo.
        echo Welcome to TEAM REGIX Security Scanner!
        echo.
        timeout /t 2 /nobreak
        goto authentication_success
    ) else (
        set /a loginattempts+=1
        cls
        color 0C
        echo.
        echo ============================================================================
        echo [ERROR] Incorrect Password!
        echo ============================================================================
        echo.
        echo Attempts remaining: %maxattempts% - %loginattempts%
        echo.
        pause
        color 0B
        cls
        goto login_prompt
    )
) else (
    set /a loginattempts+=1
    cls
    color 0C
    echo.
    echo ============================================================================
    echo [ERROR] Incorrect Username!
    echo ============================================================================
    echo.
    echo Attempts remaining: %maxattempts% - %loginattempts%
    echo.
    pause
    color 0B
    cls
    goto login_prompt
)

:authentication_success

REM ============================================================================
REM SETUP & CONFIGURATION
REM ============================================================================

title FreeFirePC - Anti-Cheat Detection Scanner | TEAM REGIX

REM Get timestamp for report filename
for /f "tokens=2-4 delims=/ " %%a in ('date /t') do (set mydate=%%c-%%a-%%b)
for /f "tokens=1-2 delims=/:" %%a in ('time /t') do (set mytime=%%a-%%b)
set timestamp=%mydate%_%mytime%
set SCANNER_MAKER=TEAM REGIX

REM Get Desktop path for report file
for /f "tokens=*" %%a in ('echo %userprofile%\Desktop') do set DESKTOP_PATH=%%a

REM Report file path (saved to Desktop)
set reportfile=%DESKTOP_PATH%\AntiCheat_Report_%mydate%.txt

REM Initialize counters
set riskcount_high=0
set riskcount_medium=0
set riskcount_low=0

REM ============================================================================
REM WELCOME & START SCAN
REM ============================================================================

cls
color 0A
echo.
echo ============================================================================
echo             TEAM REGIX - FREEFIRE PC ANTI-CHEAT DETECTION SCANNER
echo                            AUTHORIZED ACCESS ONLY
echo ============================================================================
echo.
echo [*] Scanning System Environment for Cheat Indicators...
echo [*] Report will be saved to your Desktop: %reportfile%
echo [*] Timestamp: %timestamp%
echo [*] Scanner Version: 1.0 (TEAM REGIX Security Division)
echo.
echo This tool performs READ-ONLY scanning. No system modifications will occur.
echo.
pause

REM Create report file header
(
    echo ============================================================================
    echo              TEAM REGIX - FREEFIRE PC ANTI-CHEAT DETECTION REPORT
    echo ============================================================================
    echo.
    echo Report Generated: %mydate% %mytime%
    echo Scanner Version: 1.0
    echo Developed By: TEAM REGIX - Security Division
    echo.
    echo ============================================================================
    echo                            SYSTEM INFORMATION
    echo ============================================================================
) > %reportfile%

REM ============================================================================
REM SECTION 1: SYSTEM INFO & BRANDING
REM ============================================================================

color 0B
echo.
echo [^^!] Gathering Comprehensive System Information and PC Configuration...

REM Get Windows version and build
for /f "tokens=2 delims==" %%a in ('wmic os get caption /value ^| find "="') do set winos=%%a
for /f "tokens=2 delims==" %%a in ('wmic os get buildnumber /value ^| find "="') do set os_build=%%a
for /f "tokens=2 delims==" %%a in ('wmic os get version /value ^| find "="') do set os_version=%%a

REM Get processor info
for /f "tokens=2 delims==" %%a in ('wmic cpu get name /value ^| find "="') do set cpu=%%a
for /f "tokens=2 delims==" %%a in ('wmic cpu get numberofcores /value ^| find "="') do set cpu_cores=%%a
for /f "tokens=2 delims==" %%a in ('wmic cpu get numberoflogicalprocessors /value ^| find "="') do set cpu_logical=%%a
for /f "tokens=2 delims==" %%a in ('wmic cpu get maxclockspeed /value ^| find "="') do set cpu_speed=%%a

REM Get RAM info
for /f "tokens=2 delims==" %%a in ('wmic os get totalvisiblememorysize /value ^| find "="') do set ram_kb=%%a
for /f "tokens=2 delims==" %%a in ('wmic os get freephysicalmemory /value ^| find "="') do set ram_free_kb=%%a

REM Get system model and manufacturer
for /f "tokens=2 delims==" %%a in ('wmic computersystem get model /value ^| find "="') do set sysmodel=%%a
for /f "tokens=2 delims==" %%a in ('wmic computersystem get manufacturer /value ^| find "="') do set sysmfg=%%a

REM Get BIOS info
for /f "tokens=2 delims==" %%a in ('wmic bios get manufacturer /value ^| find "="') do set bios_mfg=%%a
for /f "tokens=2 delims==" %%a in ('wmic bios get smbiosbiosversion /value ^| find "="') do set bios_version=%%a

REM Get hostname and current user
for /f %%a in ('hostname') do set hostname=%%a
echo %username% > temp_user.txt
set /p current_user=<temp_user.txt
del temp_user.txt

REM Calculate RAM in GB
set /a ram_gb=%ram_kb%/1048576
set /a ram_free_gb=%ram_free_kb%/1048576

REM Get disk information
for /f "tokens=2 delims==" %%a in ('wmic logicaldisk where name^="C:" get size /value ^| find "="') do set disk_size=%%a
for /f "tokens=2 delims==" %%a in ('wmic logicaldisk where name^="C:" get freespace /value ^| find "="') do set disk_free=%%a

REM Calculate disk in GB
set /a disk_gb=%disk_size%/1073741824
set /a disk_free_gb=%disk_free%/1073741824

REM Get network adapter info
for /f "tokens=2 delims==" %%a in ('wmic nic get name /value ^| find "=" ^| findstr /v "^$"') do set "nics=!nics! %%a"

REM Write comprehensive system info to report
(
    echo ============================================================================
    echo                        COMPREHENSIVE SYSTEM INFORMATION
    echo ============================================================================
    echo.
    echo [PC BRANDING & IDENTIFICATION]
    echo Hostname: %hostname%
    echo Current User: %current_user%
    echo System Manufacturer: %sysmfg%
    echo System Model: %sysmodel%
    echo.
    echo [OPERATING SYSTEM]
    echo OS Name: %winos%
    echo OS Version: %os_version%
    echo OS Build: %os_build%
    echo.
    echo [PROCESSOR INFORMATION]
    echo CPU Name: %cpu%
    echo CPU Cores: %cpu_cores%
    echo CPU Logical Processors: %cpu_logical%
    echo CPU Max Clock Speed: %cpu_speed% MHz
    echo.
    echo [MEMORY CONFIGURATION]
    echo Total RAM: %ram_gb% GB ^(%ram_kb% KB^)
    echo Available RAM: %ram_free_gb% GB ^(%ram_free_kb% KB^)
    echo.
    echo [STORAGE CONFIGURATION]
    echo C:\ Drive Total Size: %disk_gb% GB
    echo C:\ Drive Free Space: %disk_free_gb% GB
    echo.
    echo [BIOS INFORMATION]
    echo BIOS Manufacturer: %bios_mfg%
    echo BIOS Version: %bios_version%
    echo.
    echo [NETWORK ADAPTERS]
    echo %nics%
    echo.
) >> %reportfile%

REM ============================================================================
REM SECTION 2: PROCESS SCANNING (Cheat Keywords) - STEP BY STEP
REM ============================================================================

color 0C
echo.
echo [^^!] STEP 1 OF 9: Scanning Running Processes for Cheat Indicators...

(
    echo ============================================================================
    echo [STEP 1/9] SUSPICIOUS PROCESS SCAN (Cheat-Related Keywords^)
    echo ============================================================================
    echo.
    echo DESCRIPTION: This step scans all currently running processes against
    echo a database of known cheat engine keywords and suspicious tools.
    echo.
    echo KEYWORDS BEING CHECKED:
    echo - Cheat Engines: cheatengine, artmoney, speedhack, holyengine
    echo - Emulators: memu, nox, bluestacks, ldplayer, amiduos, vmos
    echo - Injection Tools: injector, hacker, trainer, modloader
    echo - Network Tools: botnet, remoteshell, proxy
    echo.
) >> %reportfile%

REM Keywords to search for in running processes
set "cheatkeys=cheatengine;artmoney;speedhack;holyengine;memu;nox;bluestacks;ldplayer;amiduos;vmos;faxplayer;injector;hacker;trainer;mod;hack;botnet;remoteshell;proxy"

setlocal enabledelayedexpansion
set found_suspicious=0

for /f "tokens=1,*" %%a in ('tasklist') do (
    set "procname=%%a"
    for %%k in (cheatengine artmoney speedhack holyengine memu nox bluestacks ldplayer amiduos vmos faxplayer injector hacker trainer modloader botnet remoteshell proxy) do (
        if "!procname:%%k=!"  neq "!procname!" (
            echo [ALERT] Suspicious process: %%a ^| Keyword: %%k
            echo [ALERT] Suspicious process: %%a ^| Keyword: %%k >> %reportfile%
            set found_suspicious=1
            set /a riskcount_high+=1
        )
    )
)

if %found_suspicious%==0 (
    echo [OK] No obvious cheat-related processes found.
    echo [OK] No obvious cheat-related processes found. >> %reportfile%
) else (
    echo.
    echo [WARNING] Found suspicious processes matching cheat keywords.
    echo [WARNING] Found suspicious processes matching cheat keywords. >> %reportfile%
)

(
    echo.
    echo ============================================================================
) >> %reportfile%

REM ============================================================================
REM SECTION 3: EMULATOR DETECTION - STEP 2
REM ============================================================================

color 0D
echo [^^!] STEP 2 OF 9: Detecting Android Emulators...

(
    echo [STEP 2/9] EMULATOR DETECTION
    echo ============================================================================
    echo.
    echo DESCRIPTION: Checks for Android emulators running on this system.
    echo FreeFirePC is designed for mobile devices, so emulator detection is
    echo important to verify if the game is being played on legitimate hardware.
    echo.
    echo EMULATORS BEING CHECKED:
    echo - MEmu Player
    echo - LD Player
    echo - Nox Player
    echo - BlueStacks
    echo - VMOS
    echo.
) >> %reportfile%

set emulator_detected=0

tasklist | find /i "memu" >nul && (
    echo [DETECTED] MEmu Emulator
    echo [DETECTED] MEmu Emulator >> %reportfile%
    set emulator_detected=1
)

tasklist | find /i "ldplayer" >nul && (
    echo [DETECTED] LD Player Emulator
    echo [DETECTED] LD Player Emulator >> %reportfile%
    set emulator_detected=1
)

tasklist | find /i "noxplayer" >nul && (
    echo [DETECTED] Nox Player Emulator
    echo [DETECTED] Nox Player Emulator >> %reportfile%
    set emulator_detected=1
)

tasklist | find /i "bluestacks" >nul && (
    echo [DETECTED] BlueStacks Emulator
    echo [DETECTED] BlueStacks Emulator >> %reportfile%
    set emulator_detected=1
)

tasklist | find /i "vmos" >nul && (
    echo [DETECTED] VMOS Emulator ^(Virtualized^)
    echo [DETECTED] VMOS Emulator (Virtualized) >> %reportfile%
    set /a riskcount_low+=1
)

if %emulator_detected%==0 (
    echo [INFO] No known emulators currently running
    echo [INFO] No known emulators currently running >> %reportfile%
) else (
    echo [INFO] Emulator detected. FreeFirePC requires emulator verification.
    echo [INFO] Emulator detected. FreeFirePC requires emulator verification. >> %reportfile%
)

(
    echo.
    echo ============================================================================
) >> %reportfile%

REM ============================================================================
REM SECTION 4: DRIVER SCAN (Suspicious Drivers) - STEP 3
REM ============================================================================

color 0E
echo [^^!] STEP 3 OF 9: Scanning System Drivers...

(
    echo [STEP 3/9] DRIVER ANALYSIS (Unsigned/Suspicious Drivers^)
    echo ============================================================================
    echo.
    echo DESCRIPTION: Analyzes system drivers for unsigned or suspicious drivers
    echo that could indicate driver-level cheating or system modifications.
    echo Unsigned drivers are flagged as they pose potential security risks.
    echo.
    echo SCAN DETAILS:
    echo - Queries all system drivers
    echo - Checks for unsigned driver flags
    echo - Reports driver manufacturer and status
    echo.
) >> %reportfile%

REM Get driver list
(
    echo Listing unsigned and potentially suspicious drivers:
    echo.
) >> %reportfile%

driverquery /v /fo list > temp_drivers.txt 2>nul
if exist temp_drivers.txt (
    findstr /i "unsigned no" temp_drivers.txt >> %reportfile%
    echo [INFO] Driver scan completed. See report for unsigned drivers.
    del temp_drivers.txt
) else (
    echo [INFO] Could not enumerate drivers (may require admin rights)
    echo [INFO] Could not enumerate drivers (may require admin rights) >> %reportfile%
)

(
    echo.
    echo ============================================================================
) >> %reportfile%

REM ============================================================================
REM SECTION 5: DLL INJECTION CHECK - STEP 4
REM ============================================================================

color 0F
echo [^^!] STEP 4 OF 9: Checking for DLL Injection Indicators...

(
    echo [STEP 4/9] DLL INJECTION SCAN
    echo ============================================================================
    echo.
    echo DESCRIPTION: Scans for DLL files in sensitive locations that indicate
    echo potential DLL injection attacks. Injected DLLs are commonly used for
    echo runtime memory patching and cheat functionality.
    echo.
    echo LOCATIONS SCANNED:
    echo - Windows TEMP folder (%TEMP%\)
    echo - User AppData folder (%APPDATA%\)
    echo.
) >> %reportfile%

set injection_found=0

REM Check temp folders for suspicious DLLs
if exist "%temp%" (
    echo [INFO] Checking temporary folders for injector DLLs...
    echo [INFO] Checking temporary folders for injector DLLs... >> %reportfile%
    
    dir "%temp%\*.dll" 2>nul | find ".dll" >nul && (
        echo [CAUTION] DLL files found in TEMP folder:
        echo [CAUTION] DLL files found in TEMP folder: >> %reportfile%
        dir "%temp%\*.dll" >> %reportfile%
        set injection_found=1
        set /a riskcount_medium+=1
    )
)

if exist "%appdata%" (
    dir "%appdata%\*.dll" 2>nul | find ".dll" >nul && (
        echo [CAUTION] DLL files found in AppData folder
        echo [CAUTION] DLL files found in AppData folder >> %reportfile%
        set injection_found=1
        set /a riskcount_medium+=1
    )
)

if %injection_found%==0 (
    echo [OK] No obvious DLL injection patterns detected.
    echo [OK] No obvious DLL injection patterns detected. >> %reportfile%
)

(
    echo.
    echo ============================================================================
) >> %reportfile%

REM ============================================================================
REM SECTION 6: HARDWARE ANOMALIES - STEP 5
REM ============================================================================

color 07
echo [^^!] STEP 5 OF 9: Scanning Hardware Configuration...

(
    echo [STEP 5/9] HARDWARE ANOMALY DETECTION
    echo ============================================================================
    echo.
    echo DESCRIPTION: Analyzes hardware configuration to detect virtual or
    echo emulated graphics devices that would indicate a VM or non-standard setup.
    echo.
    echo HARDWARE CHECKS:
    echo - GPU Count and Type
    echo - Virtualized GPU Detection
    echo - QXL Video Device (Common in VMs)
    echo.
) >> %reportfile%

REM Get device count
for /f %%a in ('wmic path win32_videocontroller get name ^| find /c "Video"') do set gpu_count=%%a

(
    echo GPU Count: %gpu_count%
) >> %reportfile%

REM Check for virtualized GPUs
wmic path win32_videocontroller get name | find /i "virtual" >nul && (
    echo [WARN] Virtualized GPU detected
    echo [WARN] Virtualized GPU detected >> %reportfile%
    set /a riskcount_medium+=1
) || (
    echo [OK] No virtualized GPU detected
    echo [OK] No virtualized GPU detected >> %reportfile%
)

REM Check for uncommon hardware
wmic path win32_videocontroller get name | find /i "qxl" >nul && (
    echo [ALERT] QXL Video Device (VM indicator) detected
    echo [ALERT] QXL Video Device (VM indicator) detected >> %reportfile%
    set /a riskcount_high+=1
)

(
    echo.
    echo ============================================================================
) >> %reportfile%

REM ============================================================================
REM SECTION 7: VIRTUALIZATION DETECTION - STEP 6
REM ============================================================================

color 08
echo [^^!] STEP 6 OF 9: Detecting Virtualization/VM Environment...

(
    echo [STEP 6/9] VIRTUALIZATION LAYER DETECTION
    echo ============================================================================
    echo.
    echo DESCRIPTION: Detects if system is running on virtualized infrastructure
    echo such as VMware, VirtualBox, Hyper-V, or QEMU. Virtualization can be
    echo used to isolate cheat tools and evade some security measures.
    echo.
    echo VIRTUALIZATION SYSTEMS CHECKED:
    echo - Microsoft Hyper-V
    echo - VMware
    echo - Oracle VirtualBox
    echo - QEMU/KVM
    echo.
) >> %reportfile%

set vm_found=0

REM Check for Hyper-V
reg query "HKLM\SOFTWARE\Microsoft\Hyper-V" >nul 2>&1 && (
    echo [DETECTED] Hyper-V Virtualization Enabled
    echo [DETECTED] Hyper-V Virtualization Enabled >> %reportfile%
    set vm_found=1
    set /a riskcount_low+=1
)

REM Check for VMware
tasklist | find /i "vmtoolsd" >nul && (
    echo [DETECTED] VMware Tools found
    echo [DETECTED] VMware Tools found >> %reportfile%
    set vm_found=1
    set /a riskcount_low+=1
)

REM Check for VirtualBox
tasklist | find /i "vboxservice" >nul && (
    echo [DETECTED] VirtualBox Guest Additions found
    echo [DETECTED] VirtualBox Guest Additions found >> %reportfile%
    set vm_found=1
    set /a riskcount_low+=1
)

REM Check for QEMU
tasklist | find /i "qemu" >nul && (
    echo [DETECTED] QEMU Virtualization detected
    echo [DETECTED] QEMU Virtualization detected >> %reportfile%
    set vm_found=1
    set /a riskcount_low+=1
)

if %vm_found%==0 (
    echo [OK] No virtualization layers detected
    echo [OK] No virtualization layers detected >> %reportfile%
) else (
    echo [INFO] System is running on virtualized infrastructure
    echo [INFO] System is running on virtualized infrastructure >> %reportfile%
)

(
    echo.
    echo ============================================================================
) >> %reportfile%

REM ============================================================================
REM SECTION 8: DEBUGGER DETECTION - STEP 7
REM ============================================================================

color 09
echo [^^!] STEP 7 OF 9: Checking for Debuggers and Hooking Tools...

(
    echo [STEP 7/9] DEBUGGER ^& HOOKING TOOL DETECTION
    echo ============================================================================
    echo.
    echo DESCRIPTION: Detects debuggers and reverse-engineering tools commonly
    echo used to analyze, modify, or hook into game code and memory at runtime.
    echo These tools are frequently used for advanced cheating techniques.
    echo.
    echo TOOLS BEING CHECKED:
    echo - x64dbg (64-bit debugger)
    echo - OllyDBG (32-bit debugger)
    echo - WinDBG (Windows debugger)
    echo - Cheat Engine
    echo - Art Money
    echo - IDA (Disassembler/Decompiler)
    echo.
) >> %reportfile%

set debugger_found=0

REM Common debuggers and analysis tools
tasklist | find /i "x64dbg" >nul && (
    echo [ALERT] x64dbg Debugger found!
    echo [ALERT] x64dbg Debugger found! >> %reportfile%
    set debugger_found=1
    set /a riskcount_high+=1
)

tasklist | find /i "ollydbg" >nul && (
    echo [ALERT] OllyDBG found!
    echo [ALERT] OllyDBG found! >> %reportfile%
    set debugger_found=1
    set /a riskcount_high+=1
)

tasklist | find /i "windbg" >nul && (
    echo [CAUTION] WinDBG Debugger running
    echo [CAUTION] WinDBG Debugger running >> %reportfile%
    set debugger_found=1
    set /a riskcount_medium+=1
)

tasklist | find /i "cheatengine" >nul && (
    echo [ALERT] Cheat Engine detected!
    echo [ALERT] Cheat Engine detected! >> %reportfile%
    set debugger_found=1
    set /a riskcount_high+=1
)

tasklist | find /i "artmoney" >nul && (
    echo [ALERT] Art Money detected!
    echo [ALERT] Art Money detected! >> %reportfile%
    set debugger_found=1
    set /a riskcount_high+=1
)

tasklist | find /i "ida" >nul && (
    echo [CAUTION] IDA disassembler detected
    echo [CAUTION] IDA disassembler detected >> %reportfile%
    set debugger_found=1
    set /a riskcount_medium+=1
)

if %debugger_found%==0 (
    echo [OK] No known debuggers detected
    echo [OK] No known debuggers detected >> %reportfile%
) else (
    echo [WARNING] Found debugger/analysis tools
    echo [WARNING] Found debugger/analysis tools >> %reportfile%
)

(
    echo.
    echo ============================================================================
) >> %reportfile%

REM ============================================================================
REM SECTION 9: NETWORK & VPN INDICATORS - STEP 8
REM ============================================================================

color 0A
echo [^^!] STEP 8 OF 9: Scanning Network Configuration...

(
    echo [STEP 8/9] NETWORK ^& VPN INDICATOR SCAN
    echo ============================================================================
    echo.
    echo DESCRIPTION: Checks for VPN adapters and proxy configurations that
    echo could indicate attempts to bypass geo-restrictions or hide malicious
    echo network activity related to cheat tool updates or C&C communications.
    echo.
    echo NETWORK CHECKS:
    echo - TAP-Windows (OpenVPN)
    echo - Tunnel Adapters (Generic VPN)
    echo - Proxy Server Configuration
    echo.
) >> %reportfile%

set vpn_found=0

REM Check for VPN adapters
ipconfig | find /i "tap-windows" >nul && (
    echo [INFO] TAP-Windows (OpenVPN) adapter found
    echo [INFO] TAP-Windows (OpenVPN) adapter found >> %reportfile%
    set vpn_found=1
    set /a riskcount_low+=1
)

ipconfig | find /i "tunneladapter" >nul && (
    echo [INFO] Tunnel adapter detected (VPN/Proxy)
    echo [INFO] Tunnel adapter detected (VPN/Proxy) >> %reportfile%
    set vpn_found=1
    set /a riskcount_low+=1
)

REM Check for proxy settings
reg query "HKCU\Software\Microsoft\Windows\CurrentVersion\Internet Settings" | find "ProxyServer" >nul && (
    echo [INFO] Proxy settings configured
    echo [INFO] Proxy settings configured >> %reportfile%
    set vpn_found=1
    set /a riskcount_low+=1
)

if %vpn_found%==0 (
    echo [OK] No VPN/Proxy indicators found
    echo [OK] No VPN/Proxy indicators found >> %reportfile%
)

(
    echo.
    echo ============================================================================
) >> %reportfile%

REM ============================================================================
REM SECTION 10: SUSPICIOUS SERVICES - STEP 9
REM ============================================================================

color 0B
echo [^^!] STEP 9 OF 9: Checking System Services...

(
    echo [STEP 9/9] SUSPICIOUS BACKGROUND SERVICES
    echo ============================================================================
    echo.
    echo DESCRIPTION: Scans system background services for suspicious naming
    echo conventions or hidden services related to cheating tools. Services
    echo running in the background can persist and stay hidden from normal processes.
    echo.
    echo SCAN METHOD:
    echo - Queries active services list
    echo - Searches for cheat/hack related keywords
    echo - Reports any matching services
    echo.
) >> %reportfile%

REM Check for suspicious services
net start | find /i "cheat" >nul && (
    echo [ALERT] Suspicious service with cheat-related name
    echo [ALERT] Suspicious service with cheat-related name >> %reportfile%
    set /a riskcount_high+=1
)

net start | find /i "hack" >nul && (
    echo [ALERT] Suspicious service detected
    echo [ALERT] Suspicious service detected >> %reportfile%
    set /a riskcount_high+=1
)

(
    echo [INFO] Service scan completed
    echo [INFO] Service scan completed >> %reportfile%
    echo.
    echo ============================================================================
) >> %reportfile%

REM ============================================================================
REM SECTION 11: ANALYSIS & SUMMARY - FINAL REPORT
REM ============================================================================

color 0C
echo.
echo [^^!] Generating Final Analysis and Risk Assessment Report...

(
    echo ============================================================================
    echo                    FINAL RISK ASSESSMENT SUMMARY
    echo ============================================================================
    echo.
    echo SCAN COMPLETION TIME: %mydate% %mytime%
    echo.
    echo RISK FINDINGS BREAKDOWN:
    echo ============================================================================
    echo.
    echo HIGH RISK FINDINGS:     %riskcount_high%
    echo MEDIUM RISK FINDINGS:   %riskcount_medium%
    echo LOW RISK FINDINGS:      %riskcount_low%
    echo.
) >> %reportfile%

REM Calculate overall risk level
set overall_risk=LOW
if %riskcount_medium% gtr 0 set overall_risk=MEDIUM
if %riskcount_high% gtr 0 set overall_risk=HIGH

(
    echo OVERALL RISK LEVEL: %overall_risk%
    echo.
    echo ============================================================================
    echo                    STEP-BY-STEP SCAN SUMMARY
    echo ============================================================================
    echo.
    echo [STEP 1] Process Scanning .......................... COMPLETED
    echo [STEP 2] Emulator Detection ........................ COMPLETED
    echo [STEP 3] Driver Analysis ........................... COMPLETED
    echo [STEP 4] DLL Injection Detection ................... COMPLETED
    echo [STEP 5] Hardware Anomaly Detection ................ COMPLETED
    echo [STEP 6] Virtualization Detection .................. COMPLETED
    echo [STEP 7] Debugger Detection ........................ COMPLETED
    echo [STEP 8] Network/VPN Detection ..................... COMPLETED
    echo [STEP 9] Suspicious Services Detection ............ COMPLETED
    echo.
    echo ============================================================================
    echo                              RECOMMENDATIONS
    echo ============================================================================
    echo.
) >> %reportfile%

if "%overall_risk%"=="HIGH" (
    (
        echo ^[CRITICAL^] System shows multiple high-risk indicators for cheating
        echo ^[CRITICAL^] Please review findings above carefully
        echo ^[ACTION^] If you did not intentionally install cheat tools:
        echo   1. Scan system with antivirus software
        echo   2. Review installed programs and remove unknown tools
        echo   3. Consider full system cleanup
        echo ^[ACTION^] If flagged items are legitimate:
        echo   1. Whitelist known security/debugging tools
        echo   2. Contact game support for verification
        echo.
    ) >> %reportfile%
    color 0C
    echo.
    echo ================================================================
    echo                  ^^[ALERT^^] HIGH RISK DETECTED
    echo ================================================================
    echo.
    echo Your system shows multiple high-risk indicators for cheating
    echo tools or suspicious modifications. Please review the report.
    echo.
    echo Report Location: %reportfile%
    echo Desktop: %DESKTOP_PATH%
    echo.
    echo Recommendations:
    echo  - Run antivirus scan
    echo  - Review suspicious processes
    echo  - Disable debuggers if not needed
    echo  - Contact game support if unsure
    echo.
) else if "%overall_risk%"=="MEDIUM" (
    (
        echo ^[WARNING^] System shows some suspicious indicators
        echo ^[ACTION^] Recommended checks:
        echo   1. Review emulator and virtualization setup
        echo   2. Verify all installed software
        echo   3. Disable unnecessary tools before playing
        echo   4. Run antivirus scan for extra safety
        echo.
    ) >> %reportfile%
    color 0E
    echo.
    echo ================================================================
    echo                 ^^[WARNING^^] MEDIUM RISK DETECTED
    echo ================================================================
    echo.
    echo Your system shows some suspicious indicators. Please review.
    echo.
    echo Report Location: %reportfile%
    echo Desktop: %DESKTOP_PATH%
    echo.
) else (
    (
        echo ^[OK^] System appears clean from obvious cheat indicators
        echo ^[INFO^] No high-risk tools or suspicious processes detected
        echo ^[REMINDER^] This scan detects common cheat patterns only
        echo ^[REMINDER^] More sophisticated cheats may not be detected
        echo.
    ) >> %reportfile%
    color 0A
    echo.
    echo ================================================================
    echo                    ^^[OK^^] SYSTEM APPEARS CLEAN
    echo ================================================================
    echo.
    echo No obvious cheat indicators detected on your system.
    echo.
    echo Report Location: %reportfile%
    echo Desktop: %DESKTOP_PATH%
    echo.
)

REM Add footer to report
(
    echo ============================================================================
    echo                            SCAN COMPLETION INFO
    echo ============================================================================
    echo.
    echo Scan completed at: %mydate% %mytime%
    echo Scanner Version: 1.0
    echo Developed By: TEAM REGIX - Security Division
    echo.
    echo NOTE:
    echo - This tool performs READ-ONLY detection only
    echo - No system files or drivers were modified
    echo - Results are for informational purposes
    echo - False positives are possible - verify findings before action
    echo.
    echo DISCLAIMER:
    echo This scan uses pattern matching and statistical analysis to identify
    echo potential cheat indicators. Results are not 100%% accurate. Some
    echo legitimate software may trigger alerts. Always verify findings before
    echo taking corrective action.
    echo.
    echo Powered by TEAM REGIX Security Scanner
    echo For issues or false positives, contact game support.
    echo.
    echo ============================================================================
) >> %reportfile%

echo.
echo ================================================================
echo.
echo Report saved to: %reportfile%
echo Desktop Location: %DESKTOP_PATH%
echo Scan completed successfully!
echo.
echo Press any key to close this window...
pause >nul

endlocal
exit /b 0
