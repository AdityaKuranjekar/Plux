# Running the Plux demo on your computer

Install Docker Desktop and give it at least 8 GB of memory. Copy `prototype/.env.example` to a file outside the repo (say `../plux.env`) and put your own OpenRouter key in `LLM_API_KEY`. Never commit this file. Then, from the `prototype` folder, run:

```
docker compose -p plux-demo -f docker-compose.yml -f docker-compose.demo-ports.yml --env-file ../../plux.env up -d --build
```

The first start takes a while. Wait until http://127.0.0.1:8201/api/admin/status answers, then reset the data once with `curl -X POST http://127.0.0.1:8201/api/admin/reset` (it takes 4 to 6 minutes). Open **http://127.0.0.1:3200/demo**. That pins student N01 and lands on the onboarding name screen. Press **Enter** (or **Shift+Enter** anywhere) to run each stop. The app moves the cursor itself and stops at each checkpoint. **Q** takes the mouse back mid-run, **Shift+N** opens speaker notes, **Shift+H** shows the progress pill, and **Shift+R** records your own hand movement. Run the reset again before every full rehearsal, because the demo uses up N01's one-time moments (the Prove-it and the new card). If your machine is short on memory, stop the API before rebuilding the web (`docker stop plux-demo-api-1`, rebuild `web`, then `docker start plux-demo-api-1`). Building both at once can crash Docker. The spoken lines are in `demo/demo-script-short.md` and `demo/demo-script-full.md`. `/demo?off` turns presenter mode off.
