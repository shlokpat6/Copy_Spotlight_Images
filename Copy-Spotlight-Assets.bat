
@echo off
setlocal

set "SRC=%LOCALAPPDATA%\Packages\Microsoft.Windows.ContentDeliveryManager_cw5n1h2txyewy\LocalState\Assets"
set "DEST=%~dp0Spotlight_Assets"

if not exist "%DEST%" mkdir "%DEST%"

echo Copying landscape Spotlight wallpapers only...
echo.

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
 "$src=$env:SRC; $dest=$env:DEST; Add-Type -AssemblyName System.Drawing; Get-ChildItem -LiteralPath $src -File | ForEach-Object { $img=$null; try { $img=[System.Drawing.Image]::FromFile($_.FullName); if ($img.Width -gt $img.Height) { Copy-Item -LiteralPath $_.FullName -Destination (Join-Path $dest ($_.Name + '.jpg')) -Force } } catch {} finally { if ($img) { $img.Dispose() } } }"

echo.
echo Done! Landscape images copied to:
echo %DEST%

start "" "%DEST%"
pause
