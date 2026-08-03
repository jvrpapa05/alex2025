@echo off
REM Double-click this after adding photos to the folder.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0update-photos.ps1"
echo.
pause
