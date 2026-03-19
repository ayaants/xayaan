@echo off
REM ============================================================================
REM     DEFENDER INSTANT ON OFF - AYAAN
REM     Sirf Type Karo Aur Ho Jaye (No Confirmation)
REM ============================================================================

setlocal enabledelayedexpansion
color 0B
title DEFENDER INSTANT ON OFF - AYAAN
cls

REM Check Admin
net session >nul 2>&1
if %errorlevel% neq 0 (
    color 0C
    cls
    echo.
    echo ERROR - ADMIN RIGHTS REQUIRED
    echo.
    echo Right-click aur "Run as administrator" select karo
    echo.
    pause
    exit /b 1
)

:MENU
cls
color 0B

echo.
echo ========================================
echo    DEFENDER INSTANT ON OFF
echo    Developed by AYAAN
echo ========================================
echo.
echo    1) ON
echo    2) OFF
echo    3) EXIT
echo.
echo ========================================
echo.

set /p choice="Apni choice enter karo (1-3): "

if "%choice%"=="1" goto TURNON_INSTANT
if "%choice%"=="2" goto TURNOFF_INSTANT
if "%choice%"=="3" goto EXIT_APP

color 0C
echo.
echo GALAT CHOICE! 1 SE 4 TAK ENTER KARO
echo.
timeout /t 2 >nul
goto MENU

REM ============================================================================
REM INSTANT TURN ON - NO CONFIRMATION
REM ============================================================================
:TURNON_INSTANT
cls
color 0A
echo.
echo Defender ON HO RHA HAI...
echo.

sc config "WinDefend" start=auto >nul 2>&1
net start "WinDefend" >nul 2>&1
powershell.exe -Command "Set-MpPreference -DisableRealtimeMonitoring $false" >nul 2>&1
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender" /v DisableAntiSpyware /f >nul 2>&1
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender" /v DisableAntiVirus /f >nul 2>&1

echo.
echo ========================================
echo    SUCCESS! DEFENDER ON HO GAYA
echo ========================================
echo.

pause
goto MENU

REM ============================================================================
REM INSTANT TURN OFF - NO CONFIRMATION
REM ============================================================================
:TURNOFF_INSTANT
cls
color 0C
echo.
echo Defender OFF HO RHA HAI...
echo.

net stop "WinDefend" /y >nul 2>&1
sc config "WinDefend" start=disabled >nul 2>&1
powershell.exe -Command "Set-MpPreference -DisableRealtimeMonitoring $true" >nul 2>&1
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender" /v DisableAntiSpyware /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows Defender" /v DisableAntiVirus /t REG_DWORD /d 1 /f >nul 2>&1

echo.
echo ========================================
echo    SUCCESS! DEFENDER OFF HO GAYA
echo ========================================
echo.

pause
goto MENU

REM ============================================================================
REM EXIT
REM ============================================================================
:EXIT_APP
cls
color 0B
echo.
echo ========================================
echo    Thank You! Developed by AYAAN
echo ========================================
echo.
timeout /t 1 >nul
exit /b 0
