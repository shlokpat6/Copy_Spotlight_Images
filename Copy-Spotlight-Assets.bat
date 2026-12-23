@echo off
setlocal

set "SRC=%LOCALAPPDATA%\Packages\Microsoft.Windows.ContentDeliveryManager_cw5n1h2txyewy\LocalState\Assets"
set "DEST=%~dp0Spotlight_Assets"

if not exist "%SRC%" (
    echo Spotlight cache not found:
    echo %SRC%
    pause
    exit /b 1
)

if not exist "%DEST%" mkdir "%DEST%"

echo Copying full-size landscape Spotlight wallpapers...
echo Promo tiles and banners under 1920x1080 are left out.
echo.

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0Copy-Spotlight-Assets.ps1" -Source "%SRC%" -Destination "%DEST%"
if errorlevel 1 (
    echo.
    echo Copy failed.
    pause
    exit /b 1
)

echo.
echo Done! Images saved to:
echo %DEST%

start "" "%DEST%"
pause
