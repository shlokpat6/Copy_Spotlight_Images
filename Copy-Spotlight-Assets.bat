@echo off
setlocal EnableExtensions

rem Windows Spotlight cache folder (the File Explorer method).
set "ASSETS=%LOCALAPPDATA%\Packages\Microsoft.Windows.ContentDeliveryManager_cw5n1h2txyewy\LocalState\Assets"

rem Copy the cached files into a dedicated folder in Downloads.
set "DEST=%~dp0Spotlight_Assets"
if not exist "%DEST%" mkdir "%DEST%"
set /a count=0

echo.
echo Looking for Windows Spotlight files...
echo Source: "%ASSETS%"
echo.

if not exist "%ASSETS%\" (
    echo ERROR: The Spotlight Assets folder was not found.
    echo Check that Windows Spotlight is enabled and has downloaded images.
    echo.
    pause
    exit /b 1
)

if not exist "%USERPROFILE%\Downloads\" (
    echo ERROR: Your Downloads folder was not found:
    echo "%USERPROFILE%\Downloads"
    echo.
    pause
    exit /b 1
)

if not exist "%DEST%\" mkdir "%DEST%"

for %%F in ("%ASSETS%\*") do call :CopyOne "%%~fF" "%%~nxF"

echo.
if %count% EQU 0 (
    echo No files were copied. The Spotlight cache may be empty.
) else (
    echo Finished. Copied %count% file(s).
    echo Files are in:
    echo "%DEST%"
    echo.
    echo The copied files have .jpg added to their names.
)
echo.
start "" "%DEST%"
pause
exit /b 0

:CopyOne
if exist "%~1" if not exist "%~1\" (
    copy /Y "%~1" "%DEST%\%~2.jpg" >nul
    if not errorlevel 1 set /a count+=1
)
exit /b
