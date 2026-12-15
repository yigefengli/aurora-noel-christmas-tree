@echo off
rem gesture christmas tree launcher: local server + Edge app window (no Chrome needed)
cd /d "%~dp0"

rem start server in background (exits by itself if already running)
start "christmas-tree-server" /min powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0server.ps1"
timeout /t 2 /nobreak >nul

rem open with Edge app window; fallback to default browser
set "EDGE=C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe"
if exist "%EDGE%" (
  start "" "%EDGE%" --autoplay-policy=no-user-gesture-required --app=http://127.0.0.1:8983/index.html
) else (
  start "" "http://127.0.0.1:8983/index.html"
)
exit
