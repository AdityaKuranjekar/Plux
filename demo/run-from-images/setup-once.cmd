@echo off
rem First time only, inside the 5709 login with Docker Desktop running: load the saved images and the demo data.
cd /d C:\5709\stack
echo Loading the images (a few minutes)...
docker load -i images.tar || goto :fail
docker compose -f docker-compose.yml --env-file plux.env up --no-start || goto :fail
echo Restoring the demo data...
docker run --rm --entrypoint tar -v plux-demo_pgdata:/v -v C:/5709/stack:/b pgvector/pgvector:pg16 xzf /b/pgdata.tgz -C /v || goto :fail
docker run --rm --entrypoint tar -v plux-demo_engine:/v -v C:/5709/stack:/b pgvector/pgvector:pg16 xzf /b/engine.tgz -C /v || goto :fail
echo Set up. Starting the demo...
call C:\5709\stack\start-demo.cmd
exit /b 0
:fail
echo Something failed. Keep this window open and send a photo of it.
pause
exit /b 1
