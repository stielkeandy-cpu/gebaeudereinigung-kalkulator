@echo off
chcp 65001 >nul
cd /d "%~dp0"
title ReinigungsKalk Setup.exe bauen

echo ============================================
echo  ReinigungsKalk Setup.exe (Inno Setup 6/7)
echo ============================================
echo.

set "ISCC="
if exist "%ProgramFiles(x86)%\Inno Setup 7\ISCC.exe" set "ISCC=%ProgramFiles(x86)%\Inno Setup 7\ISCC.exe"
if exist "%ProgramFiles%\Inno Setup 7\ISCC.exe" set "ISCC=%ProgramFiles%\Inno Setup 7\ISCC.exe"
if exist "%ProgramFiles(x86)%\Inno Setup 6\ISCC.exe" set "ISCC=%ProgramFiles(x86)%\Inno Setup 6\ISCC.exe"
if exist "%ProgramFiles%\Inno Setup 6\ISCC.exe" set "ISCC=%ProgramFiles%\Inno Setup 6\ISCC.exe"
if exist "%LocalAppData%\Programs\Inno Setup 7\ISCC.exe" set "ISCC=%LocalAppData%\Programs\Inno Setup 7\ISCC.exe"

if not defined ISCC (
  echo [!] ISCC.exe nicht gefunden.
  echo Inno Setup 6 oder 7 installieren: https://jrsoftware.org/isdl.php
  pause
  exit /b 1
)

echo Compiler: %ISCC%
echo.
"%ISCC%" "%~dp0ReinigungsKalk.iss"
if errorlevel 1 (
  echo.
  echo Kompilierung fehlgeschlagen.
  pause
  exit /b 1
)

echo.
echo FERTIG: dist\ReinigungsKalk-Setup-1.9.0.exe
if exist "dist\ReinigungsKalk-Setup-1.9.0.exe" (
  dir "dist\ReinigungsKalk-Setup-1.9.0.exe"
  explorer dist
)
pause
