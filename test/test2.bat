@echo off
rem test2.bat - versatile batch helper script
rem Usage:  
rem   test2.bat help
rem   test2.bat backup "C:\path\to\file.ext" "D:\backup\folder"
rem   test2.bat run "command to run"    (quotes recommended for commands with spaces)
rem   test2.bat admincheck
rem   test2.bat info

setlocal enabledelayedexpansion

rem -------------------------
rem Configuration
rem -------------------------
set LOGFILE=%~dp0test2.log
set TIMESTAMP=%date% %time%

rem -------------------------
rem Logging helper
rem -------------------------
:log
rem %1 = message
>>"%LOGFILE%" echo [%DATE% %TIME%] %~1
goto :eof

rem -------------------------
rem Print help
rem -------------------------
:help
echo.
echo test2.bat - small utility script
echo.
echo Commands:
echo   help               - show this help
echo   info               - show environment info
echo   admincheck         - check whether running elevated
echo   backup src dest    - copy src file to dest folder (creates dest)
echo   run "command"      - run a command and log result
echo.
goto :eof

rem -------------------------
rem Show info
rem -------------------------
:info
echo Script path: %~f0
echo Current dir: %CD%
echo Log file: %LOGFILE%
call :log "INFO: Displayed environment info"
goto :eof

rem -------------------------
rem Admin check
rem -------------------------
:admincheck
>nul 2>&1 "%SYSTEMROOT%\system32\cacls.exe" "%SYSTEMROOT%\system32\config\system"
if errorlevel 1 (
    echo Not running as administrator.
    call :log "WARN: Not running as administrator"
    exit /b 1
) else (
    echo Running as administrator.
    call :log "INFO: Running as administrator"
)
goto :eof

rem -------------------------
rem Backup file
rem -------------------------
:backup
rem %1 = source file, %2 = destination folder
if "%~1"=="" (
    echo Error: missing source file.
    call :log "ERROR: backup called with missing source"
    exit /b 2
)
if "%~2"=="" (
    echo Error: missing destination folder.
    call :log "ERROR: backup called with missing destination"
    exit /b 2
)
if not exist "%~1" (
    echo Source file does not exist: %~1
    call :log "ERROR: source not found: %~1"
    exit /b 3
)
if not exist "%~2" (
    echo Creating destination folder: %~2
    mkdir "%~2" 2>nul
    if errorlevel 1 (
        echo Failed to create folder: %~2
        call :log "ERROR: failed to create folder %~2"
        exit /b 4
    )
)
set "basename=%~nx1"
set "destpath=%~2\%basename%-backup-%DATE:~10,4%%DATE:~4,2%%DATE:~7,2%-%TIME:~0,2%%TIME:~3,2%%TIME:~6,2%"
rem remove spaces from time parts
set "destpath=%destpath: =0%"
copy "%~1" "%destpath%" >nul
if errorlevel 1 (
    echo Backup failed.
    call :log "ERROR: failed to copy %~1 to %destpath%"
    exit /b 5
)
echo Backed up "%~1" to "%destpath%"
call :log "INFO: backed up %~1 to %destpath%"
goto :eof

rem -------------------------
rem Run arbitrary command and log
rem -------------------------
:run
rem %* is the entire command string
if "%~1"=="" (
    echo Error: no command provided to run.
    call :log "ERROR: run called with no command"
    exit /b 6
)
set "CMD=%*"
echo Running: %CMD%
call :log "INFO: Running command: %CMD%"
cmd /c "%CMD%"
set "RC=%ERRORLEVEL%"
call :log "INFO: command exited with %RC%"
if not "%RC%"=="0" (
    echo Command failed with exit code %RC%
    exit /b %RC%
)
goto :eof

rem -------------------------
rem Main dispatcher
rem -------------------------
if "%~1"=="" (
    echo No command specified. Use "help" for usage.
    exit /b 1
)
set "CMD=%~1"
shift
if /i "%CMD%"=="help" goto help
if /i "%CMD%"=="info" goto info
if /i "%CMD%"=="admincheck" goto admincheck
if /i "%CMD%"=="backup" goto backup
if /i "%CMD%"=="run" goto run

echo Unknown command: %CMD%
call :log "ERROR: Unknown command %CMD%"
exit /b 7