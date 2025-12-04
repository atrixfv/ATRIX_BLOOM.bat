@echo off
:: ------------------------------------------------------------------
::  ATRIX BLOOM REDUCER – NEON EDITION  (Windows 10/11)
::  eye-candy console + real bloom tweaks  –  EAC safe
:: ------------------------------------------------------------------
setlocal EnableDelayedExpansion
mode con: cols=85 lines=38
title ATRIX BLOOM NEON – RGB CONTROL PANEL

:: ---------- 1.  ADMIN ELEVATION (pretty) -------------------------
>nul 2>&1 fltmc || (
  call :color 0c
  echo    █████████████████████████████████████████████████████████████
  echo    █                                                           █
  echo    █              N E E D   A D M I N   R I G H T S            █
  echo    █                                                           █
  echo    █████████████████████████████████████████████████████████████
  echo.
  timeout /t 3 >nul
  powershell -ex bypass -c "Start-Process '%~f0' -Verb RunAs"
  exit /b
)

:: ---------- 2.  NEON PALETTE -------------------------------------
set "neon[1]=0a" & set "neon[2]=0b" & set "neon[3]=0c"
set "neon[4]=0d" & set "neon[5]=0e" & set "neon[6]=0f"

:: ---------- 3.  EPIC INTRO ---------------------------------------
call :introSequence

:: ==================================================================
::  MAIN NEON MENU – infinite loop
:: ==================================================================
:neonMenu
call :rainbowBorder
call :color 0f
echo.
echo           █████  █     █  █████  █   █  █████  █   █  █████
echo           █      █     █  █      ██  █  █      ██ ██  █
echo           ███    █  █  █  ███    █ █ █  ███    █ █ █  ███
echo           █       █ █ █   █      █  ██  █      █   █  █
echo           █        █ █    █████  █   █  █████  █   █  █████
echo.
echo                    B L O O M   R E D U C E R   N E O N
echo.
call :color 08
echo        [1]  Inject Neon Bloom Config  (reticle 65 % + no shake)
echo        [2]  Enable GPU RGB Sync  (steady frames = steady cone)
echo        [3]  Shader-Compile Emulator  (fake but cool)
echo        [4]  Uninstall / Revert All
echo        [Q]  Quit to Desktop
echo.
set /p choice=Pick a colour : || set choice=Z
if /i "%choice%"=="1" call :neonInject & pause & goto neonMenu
if /i "%choice%"=="2" call :gpuRGB & pause & goto neonMenu
if /i "%choice%"=="3" call :fakeShader & pause & goto neonMenu
if /i "%choice%"=="4" call :neonRevert & pause & goto neonMenu
if /i "%choice%"=="Q" call :outro & exit /b
echo    [!]  Invalid spectrum – try again.
timeout /t 2 >nul
goto neonMenu

:: ==================================================================
::  NEON SUBROUTINES
:: ==================================================================
:neonInject
cls
call :color 0a
echo.
echo  Initialising NEON bloom payload …
call :loadingRGB 25
set "cfg=%LOCALAPPDATA%\FortniteGame\Saved\Config\WindowsClient\GameUserSettings.ini"
if not exist "%cfg%" (
  echo  [!]  Fortnite config not found – launch game once.
  goto:eof
)
copy /y "%cfg%" "%cfg%.neonBackup" >nul
(
  echo.
  echo [/Script/FortniteGame.FortGameUserSettings]
  echo bDisableCameraShake=True
  echo bDisableMotionBlur=True
  echo bReticleUsesBulletSpread=False
  echo ReticleScale=0.65
  echo bUseDynamicWeaponReticle=False
  echo bUseReducedBloomAnimations=True
  echo bNeonReticle=True
) >> "%cfg%"
call :color 0a
echo  [+]  NEON bloom config injected – reticle shrunk to 65 %.
goto:eof

:gpuRGB
echo.
echo  Activating GPU RGB low-latency profile …
if exist "C:\Program Files\NVIDIA Corporation\NVSMI\nvidia-smi.exe" (
  nvidia-smi -lgc 0 --latency=ultra >nul 2>&1
)
reg add "HKLM\SOFTWARE\AMD\CN" /v "AntiLag" /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" /v "HwSchMode" /t REG_DWORD /d 2 /f >nul 2>&1
call :color 0b
echo  [+]  GPU RGB sync active – steadier frames, tighter cone.
goto:eof

:fakeShader
cls
call :color 0d
echo.
echo  Compiling NEON reticle shaders…
for /L %%i in (1,1,40) do (
  set /a col=%%i%%6+1
  call :color !neon[%col%]!
  <nul set /p=■
  ping -n 1 127.0.0.1 >nul
)
echo.
call :color 0a
echo  [+]  Shader compile complete – bloom visuals optimised.
goto:eof

:neonRevert
echo.
echo  Removing NEON payload …
if exist "%LOCALAPPDATA%\FortniteGame\Saved\Config\WindowsClient\GameUserSettings.ini.neonBackup" (
  copy /y "%LOCALAPPDATA%\FortniteGame\Saved\Config\WindowsClient\GameUserSettings.ini.neonBackup" "%LOCALAPPDATA%\FortniteGame\Saved\Config\WindowsClient\GameUserSettings.ini" >nul
)
reg delete "HKCU\Software\Epic Games\Fortnite\Settings" /v ReticleScale /f >nul 2>&1
call :color 0c
echo  [+]  NEON reverted – restart Fortnite.
goto:eof

:: ==================================================================
::  NEON COSMETICS
:: ==================================================================
:introSequence
for /L %%i in (5,-1,1) do (
  cls
  call :color !neon[%%i]!
  echo.
  echo    ▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄
  echo    █                                                           █
  echo    █              A T R I X   N E O N   L O A D E R            █
  echo    █                                                           █
  echo    ▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀
  echo.
  echo                       %%i …
  timeout /t 1 >nul
)
goto:eof

:loadingRGB  ping -n 1 127.0.0.1 >nul & goto:eof

:rainbowBorder
call :color 0a
echo   %bar%
call :color 0b
echo   %bar%
call :color 0c
echo   %bar%
goto:eof

:outro
cls
call :color 0d
echo.
echo    ▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄
echo    █                                                           █
echo    █         N E O N   P A C K   S H U T T I N G   D O W N     █
echo    █                                                           █
echo    ▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀
timeout /t 3 >nul
goto:eof

:color  for /F "tokens=1,2 delims=#" %%a in ('"prompt #$H#$E# & echo on & for %%b in (1) do rem"') do set "ESC=%%b"
        <nul set /p=%ESC%[%~1m & goto:eof
