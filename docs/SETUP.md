# Teammate setup (about 5 minutes)

You need Claude Code 2.1.78 or later and Git 2.36 or later. The product lead has to give your Entire account access to the `funda` project first (repo `funda-interiit`).

1. Install Entire and log in with GitHub:

   ```bash
   brew install --cask entireio/tap/entire
   ```

   ```bash
   entire login
   ```

2. Clone the repo:

   ```bash
   entire repo clone /et/funda/funda-interiit && cd funda-interiit
   ```

   Then commit as the shared identity, in this repo only, so no name or email of yours ever enters history:

   ```bash
   git config user.name IIT_5709 && git config user.email iit5709.interiittech15.0@gmail.com
   ```

   Don't add `Co-authored-by` lines to commits (`docs/anonymity.md`).

   Install the `/humanizer` skill. Every judge-facing text gets a pass with it:

   ```bash
   test -d ~/.claude/skills/humanizer || git clone https://github.com/blader/humanizer ~/.claude/skills/humanizer
   ```

3. Install the plugins (Brain needs Graph):

   ```bash
   entire plugin install brain --yes
   ```

4. Build your local Brain without spending tokens, then sync with the team's shared memories:

   ```bash
   entire brain setup --no-backfill --no-daemon
   ```

   ```bash
   entire brain connect
   ```


5. Open Claude Code in the repo and say "hi, I'm <name>, <role>". The agent onboards you in 8 short messages the first time, then never again. The `team-ops` skill runs a standup: your tasks, what teammates changed, and anything waiting in the inbox. Optional: add `ops/people/<you>.md` so the agent knows how you like to work.

## Check it works

```bash
entire status
```

```bash
entire brain status
```

After your first commit from a Claude Code session, `entire checkpoint list` should show it.

## Daily commands

| When | Command |
| --- | --- |
| Starting a task | `entire brain brief "what I'm about to do"` |
| "Why does this line exist?" | `entire why path/to/file.py:42` |
| "What did the team do about X?" | `entire search "X"` |
| A rule every session must follow | `entire brain remember "..."` |
| What the team shipped while I was away | `entire dispatch --since 3d` |
| Who knows this code | `entire experts path/or/question` |
| Open workstreams | `entire trail list --project et/funda` |
| Multi-agent review before merge (uses tokens) | `entire review` |
| Team activity this week | `entire recap --week --view team` |
| Every command, by situation | `.claude/skills/team-ops/references/entire-playbook.md` |

## Privacy

Every teammate can read every session transcript. Don't paste keys, student names, roll numbers, grades or interview pressure answers into Claude Code.

## How the repo is organised

`CLAUDE.md` is the map: where each kind of truth lives and which skill to load. Adobe's brief is `docs/PS.md`, live state is `ops/`, and how we work is in `.claude/skills/`. Dump raw notes into a session and say "inbox this".
