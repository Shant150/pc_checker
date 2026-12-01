@echo off
rem Launches PC Checker on Windows. Double-click this file, or run it from a terminal.
rem   run.bat           debug mode (hot reload available in this window)
rem   run.bat release   builds a fast release .exe and opens it

setlocal
cd /d "%~dp0"

where flutter >nul 2>nul
if errorlevel 1 (
    echo Flutter was not found on your PATH.
    echo Install Flutter from https://docs.flutter.dev/get-started/install/windows
    echo and make sure its "bin" folder is on your PATH, then try again.
    pause
    exit /b 1
)

echo Getting packages...
call flutter pub get
if errorlevel 1 goto failed

if /i "%~1"=="release" (
    echo Building release version...
    call flutter build windows --release
    if errorlevel 1 goto failed
    start "" "build\windows\x64\runner\Release\pc_checker.exe"
    exit /b 0
)

echo Starting PC Checker in debug mode...
echo   Press r for hot reload, R for hot restart, q to quit.
call flutter run -d windows
if errorlevel 1 goto failed
exit /b 0

:failed
echo.
echo Something went wrong. See the messages above.
pause
exit /b 1
