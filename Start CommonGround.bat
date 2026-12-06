@echo off
cd /d "%~dp0"
where node >nul 2>&1
if errorlevel 1 (
  echo Node.js is required to run CommonGround.
  echo Install it from https://nodejs.org/ and then reopen this file.
  pause
  exit /b 1
)
start "CommonGround server" /min cmd /c "node server.js"
timeout /t 2 /nobreak >nul
start "" http://localhost:8010
echo CommonGround is running at http://localhost:8010
echo Leave the minimized CommonGround server window open while you use the app.
pause
