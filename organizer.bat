@echo off
title Screenshot Organizer
color 0A

echo =========================================
echo         SCREENSHOT ORGANIZER
echo =========================================
echo.

:: Create Screenshots folder if not exists
if not exist "Screenshots" mkdir "Screenshots"

:: Organize PNG screenshots
for %%F in (*.png) do (

    :: Get file date
    set "FILE=%%F"

    call :MOVEFILE "%%F"
)

echo.
echo =========================================
echo           ORGANIZING DONE
echo =========================================
pause
exit

:MOVEFILE
setlocal enabledelayedexpansion

set "FILENAME=%~1"

:: Get current date folder
for /f %%a in ('powershell -NoProfile -Command "(Get-Date).ToString(\"yyyy-MM-dd\")"') do (
    set "TODAY=%%a"
)

if not exist "Screenshots\!TODAY!" (
    mkdir "Screenshots\!TODAY!"
)

move "!FILENAME!" "Screenshots\!TODAY!\" >nul

echo [MOVED] !FILENAME! ^> Screenshots\!TODAY!

endlocal
exit /b