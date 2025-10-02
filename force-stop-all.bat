@echo off
chcp 65001 >nul

REM Force stop all Java processes
echo Force stopping all Java processes...
taskkill /IM java.exe /F >nul 2>nul
taskkill /IM javaw.exe /F >nul 2>nul
echo All Java processes have been terminated.
pause