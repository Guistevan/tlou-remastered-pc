@echo off
setlocal

if "%~1"=="" (
  echo Drag the game root folder onto this file.
  pause
  exit /b 1
)

if not exist "%~1\gow3_pc\out\gow3-probe.exe" (
  echo Could not find gow3_pc\out\gow3-probe.exe in the dropped folder.
  pause
  exit /b 1
)

powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0Install-Volumetric-Crash-Compatibility.ps1" -GamePath "%~1"
pause
exit /b %ERRORLEVEL%
