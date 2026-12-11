@echo off
cd /d C:\5709\stack
docker compose -f docker-compose.yml --env-file plux.env stop
