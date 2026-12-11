@echo off
rem Puts every demo student back to the start (about 4 minutes). Run it before each full rehearsal.
echo Resetting the demo data (about 4 minutes)...
curl.exe -s -m 600 -X POST http://127.0.0.1:8201/api/admin/reset >nul && echo Done. || echo Reset failed: is the demo running?
pause
