@echo off
setlocal
cd /d "%~dp0"
set "HOST=127.0.0.1"
set "PORT=4174"
where node >nul 2>&1
if errorlevel 1 (
  echo Node.js 22.13 or newer is required. Install Node.js, then try again.
  pause
  exit /b 1
)
echo Starting the local Dahab website...
start "Dahab Travel Server" /min node backend\server.js
powershell -NoProfile -Command "Start-Sleep -Seconds 2"
node -e "fetch('http://127.0.0.1:4174/').then(async r=>{const t=await r.text();process.exit(r.status===200&&t.includes('Abo ElSaeed Travel')?0:1)}).catch(()=>process.exit(1))"
if errorlevel 1 (
  echo The site did not start. Check that Node.js is installed and port 4174 is available.
  pause
  exit /b 1
)
start "" "microsoft-edge:http://127.0.0.1:4174/"
echo Dahab is open in Microsoft Edge. Leave this window open while viewing.
echo Press Ctrl+C here to stop the local server.
pause
