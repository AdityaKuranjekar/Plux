# Questions on a new machine

Every question comes from the knowledge graph in `seed_data/kg/`. On a new machine they load by themselves, and one
command checks that they did.

## What loads by itself

The first `docker compose up` loads the graph into PostgreSQL, about 17,800 questions.

Release v63 (`backend/kg/releases/bank_v63.json`) holds a fingerprint of the question files. As shipped they match it,
so about 17,100 checked questions join the bank that practice draws from.

The demo has 97 questions of its own, multiple choice on the demo students' thinnest topics:
`seed_data/kg/demo_questions.sql` (69) and `demo_questions_2.sql` (28). The API loads each file once when it starts
and skips a file that is already loaded.

## Steps

From this folder (`prototype/`):

```sh
cp .env.example .env          # then put your key after LLM_API_KEY=
docker compose up -d          # the first start builds and loads the graph: allow a few minutes
./check_questions.sh          # waits for the API, loads anything missing, prints the counts
```

On Windows, run the script from Git Bash or WSL, or run the commands under "If a check fails" by hand.

A good run ends like this (your counts may differ by a few):

```text
Questions in the graph:        17831
Active bank release:           v63 (17147 questions in it)
Demo questions:                97 (expected 97)
Questions practice can ask:    13810
All questions are loaded.
```

The script can run any number of times. It only adds what is missing.

## If a check fails

**"The API container isn't running".** Start it with `docker compose up -d` from this folder. If you started it under
another project name (`docker compose -p NAME up`), run `COMPOSE_PROJECT_NAME=NAME ./check_questions.sh`.

**"The bank release is not active".** A question file in `seed_data/kg/` changed after release v63, so its
fingerprint no longer matches. Put the files back as shipped and start on a clean database:

```sh
git checkout -- seed_data/kg
docker compose down -v        # wipes this machine's database; the next start loads it again
docker compose up -d --build
./check_questions.sh
```

**"Demo questions missing".** Load the two files by hand, then restart the API so practice sees them:

```sh
docker compose exec -T db psql -U plux -d plux < seed_data/kg/demo_questions.sql
docker compose exec -T db psql -U plux -d plux < seed_data/kg/demo_questions_2.sql
docker compose restart api
```

**"Practice has few questions".** The API built its practice bank before the questions arrived. Run
`docker compose restart api`, then the script again.

## Good to know

- The Admin reset (`POST /api/admin/reset`) puts the students back to their starting state and keeps every question.
- `docker compose down` keeps the database. `docker compose down -v` wipes it, and the next start loads everything
  again.
- To look at the data, open Adminer at http://127.0.0.1:8080 (System: PostgreSQL, Server: `db`, user, password and
  database: `plux`).
