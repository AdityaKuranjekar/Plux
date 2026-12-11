@echo off
rem Starts the Plux demo in order: database and voice, then the API (waits until it answers), then the web app.
cd /d C:\5709\stack
set C=docker compose -f docker-compose.yml --env-file plux.env
%C% up -d db tts adminer || goto :fail
echo Waiting for the API (up to 5 minutes)...
%C% up -d api || goto :fail
for /l %%i in (1,1,100) do (
  curl.exe -s -o nul -m 5 -w "%%{http_code}" http://127.0.0.1:8201/api/admin/status | findstr "200" >nul && goto :api
  timeout /t 3 /nobreak >nul
)
goto :fail
:api
%C% up -d web || goto :fail
timeout /t 5 /nobreak >nul
echo Demo is up: http://127.0.0.1:3200/demo
start "" "C:\Users\Public\Desktop\Plux demo.lnk"
exit /b 0
:fail
echo The demo did not start. Keep this window open and send a photo of it.
pause
exit /b 1
