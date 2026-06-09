@echo off
setlocal enabledelayedexpansion
title Screenshot Organizer
color 0A

set "ErrorCount=0"
set "MovedCount=0"
set "SkippedCount=0"
set "LogFile=organizer_log.txt"

Rem Clear previous log and add header
echo [%date% %time%] ===== Screenshot Organizer Started ===== > "%LogFile%"
echo Current Directory: %cd% >> "%LogFile%"
echo. >> "%LogFile%"

echo =========================================
echo     SCREENSHOT ORGANIZER BY DATE
echo =========================================
echo.

:: Create Screenshots folder
if not exist "Screenshots" (
    mkdir "Screenshots"
    if !errorlevel! neq 0 (
        echo [ERROR] Failed to create Screenshots folder
        call :LOGMSG "[ERROR] Failed to create Screenshots folder"
        set /a ErrorCount+=1
    ) else (
        call :LOGMSG "[INFO] Screenshots folder created successfully"
    )
) else (
    call :LOGMSG "[INFO] Screenshots folder already exists"
)

:: Process image files
set "FileCount=0"
for %%F in (*.png *.jpg *.jpeg *.webp) do (
    set /a FileCount+=1
    call :LOGMSG "[INFO] Processing file %%F"
    call :MOVEFILE "%%F"
)

if !FileCount! equ 0 (
    echo.
    echo [INFO] No image files found to process
    call :LOGMSG "[INFO] No image files found to process"
)

echo.
echo =========================================
echo          SUMMARY
echo =========================================
echo Total Files Processed: !FileCount!
echo Moved: !MovedCount!
echo Skipped: !SkippedCount!
echo Errors: !ErrorCount!
echo =========================================
echo.
call :LOGMSG "[SUMMARY] Processed: !FileCount! Moved: !MovedCount! Skipped: !SkippedCount! Errors: !ErrorCount!"
echo Log file saved to: %LogFile%
echo.

REM Cleanup temp file
if exist "%TEMP%\dateresult.txt" (
    del /f /q "%TEMP%\dateresult.txt" 2>nul
)

pause
exit /b !ErrorCount!

:: =========================================
:: MOVE FILE FUNCTION
:: =========================================
:MOVEFILE
setlocal enabledelayedexpansion

set "FILE=%~1"
set "DATE="
set "DateError=0"

if not exist "!FILE!" (
    echo [ERROR] File not found: !FILE!
    call :LOGMSG "[ERROR] File not found: !FILE!"
    set /a ErrorCount+=1
    set "DateError=1"
    goto MOVEFILE_END
)

:: Get file creation date with error handling
call :LOGMSG "[DEBUG] Starting date extraction for: !FILE!"
set "DATE="

REM Try using PowerShell with timeout
powershell -NoProfile -ExecutionPolicy Bypass -Command "try { $file = Get-Item '!FILE!' -ErrorAction Stop; write-host $file.CreationTime.ToString('yyyy-MM-dd') } catch { exit 1 }" 2>nul >"%TEMP%\dateresult.txt"

if !errorlevel! equ 0 (
    for /f %%a in (%TEMP%\dateresult.txt) do (
        set "DATE=%%a"
    )
    if "!DATE!"=="" (
        call :LOGMSG "[WARNING] PowerShell returned empty date"
    ) else (
        call :LOGMSG "[DEBUG] Creation date extracted: !DATE!"
    )
) else (
    call :LOGMSG "[WARNING] PowerShell failed, trying alternative method"
)

:: Check if DATE was successfully retrieved
if "!DATE!"=="" (
    call :LOGMSG "[WARNING] Failed to get creation date, trying modified date fallback..."
    
    powershell -NoProfile -ExecutionPolicy Bypass -Command "try { $file = Get-Item '!FILE!' -ErrorAction Stop; write-host $file.LastWriteTime.ToString('yyyy-MM-dd') } catch { exit 1 }" 2>nul >"%TEMP%\dateresult.txt"
    
    if !errorlevel! equ 0 (
        for /f %%a in (%TEMP%\dateresult.txt) do (
            set "DATE=%%a"
        )
        if "!DATE!"=="" (
            call :LOGMSG "[ERROR] PowerShell returned empty modified date"
        ) else (
            echo [INFO] Using modified date: !DATE!
            call :LOGMSG "[INFO] Used modified date: !DATE!"
        )
    ) else (
        call :LOGMSG "[ERROR] PowerShell also failed for modified date"
    )
    
    if "!DATE!"=="" (
        echo [ERROR] Failed to get any date for: !FILE!
        call :LOGMSG "[ERROR] Failed to get creation/modified date for: !FILE!"
        set /a ErrorCount+=1
        set "DateError=1"
        goto MOVEFILE_END
    )
)

:: Create date folder
if not exist "Screenshots\!DATE!" (
    mkdir "Screenshots\!DATE!"
    if !errorlevel! neq 0 (
        echo [ERROR] Failed to create folder: Screenshots\!DATE!
        call :LOGMSG "[ERROR] Failed to create folder: Screenshots\!DATE!"
        set /a ErrorCount+=1
        set "DateError=1"
        goto MOVEFILE_END
    )
)

:: Prevent overwrite and move file
if not exist "Screenshots\!DATE!\!FILE!" (
    move "!FILE!" "Screenshots\!DATE!\" >nul 2>&1
    if !errorlevel! neq 0 (
        echo [ERROR] Failed to move: !FILE! to Screenshots\!DATE!\
        call :LOGMSG "[ERROR] Failed to move: !FILE! to Screenshots\!DATE!\"
        set /a ErrorCount+=1
    ) else (
        echo [MOVED] !FILE! ^> Screenshots\!DATE!
        call :LOGMSG "[MOVED] !FILE! to Screenshots\!DATE!\"
        set /a MovedCount+=1
    )
) else (
    echo [SKIPPED] !FILE! already exists in Screenshots\!DATE!
    call :LOGMSG "[SKIPPED] !FILE! already exists in Screenshots\!DATE!\"
    set /a SkippedCount+=1
)

:MOVEFILE_END
endlocal & set "MovedCount=!MovedCount!" & set "SkippedCount=!SkippedCount!" & set "ErrorCount=!ErrorCount!"

REM Cleanup temp file
if exist "%TEMP%\dateresult.txt" (
    del /f /q "%TEMP%\dateresult.txt" 2>nul
)

exit /b

:: =========================================
:: LOG MESSAGE FUNCTION
:: =========================================
:LOGMSG
echo [%date% %time%] %~1 >> "%LogFile%"
exit /b