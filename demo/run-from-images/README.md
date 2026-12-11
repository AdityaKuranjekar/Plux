# Run the demo from saved images

For a presenting laptop: no source build. Everything lives in `C:\5709\stack` (Windows paths are fixed in the scripts).

Put these files there, plus `images.tar` (from `docker save` of plux-demo-web, plux-demo-api, plux-demo-tts, pgvector/pgvector:pg16, adminer:4), `pgdata.tgz` and `engine.tgz` (tar of the two volumes), and your own `plux.env` (the OpenRouter key; never commit it).

- `setup-once.cmd`: first time only, with Docker Desktop running. Loads the images and data, then starts the demo.
- `start-demo.cmd`: starts db, voice, API (waits until it answers), then the web app; opens http://127.0.0.1:3200/demo.
- `reset-demo.cmd`: puts every demo student back to the start (about 4 minutes). Run it before each full rehearsal.
- `stop-demo.cmd`: stops it.

Every container restarts by itself if it dies (`restart: unless-stopped`). On demo day: no builds, laptop plugged in and awake, at least 3 GB RAM free.
