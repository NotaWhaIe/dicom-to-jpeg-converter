@echo off
setlocal

if "%~1"=="" (
    set /p INPUT_DIR=Enter folder with DICOM files: 
) else (
    set "INPUT_DIR=%~1"
)

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0convert-dcm-to-jpg.ps1" "%INPUT_DIR%"

echo.
pause
