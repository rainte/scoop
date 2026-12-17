@echo off
setlocal
set "default=60"
set "t="
set /p "t=Minutes to shutdown (default %default%): "
if not defined t set "t=%default%"
set /a sec = t * 60
echo Shutdown after %t% minutes, run shutdown /a to cancel
shutdown /s /f /t %sec%
