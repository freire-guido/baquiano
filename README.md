# baquiano

Baquiano is small board for overseeing research agents. Track task progress across different experiments and hypotheses, and interact with agents.

Visibility and interaction layer only. Baquiano does not launch agents, run experiments, or interpret results, and it does not prescribe how you organise your research.

Three core files with no dependencies:

| File | What it is |
| --- | --- |
| `baq` | The CLI agents use, and the dashboard server (`baq serve`) |
| `dashboard.html` | The page, served by `baq serve` |
| `skill/SKILL.md` | Teaches Claude Code agents when and how to post |

## Setup

```sh
./install.sh            # links baq into ~/.local/bin and the skill into ~/.claude/skills (and ~/.codex/skills)
cd ~/my-research-project
baq init                # creates .baquiano/ here
baq serve               # http://localhost:8787
```

Agents working anywhere under the project directory can find the board on their own. From elsewhere, set `BAQ_DIR=/path/to/project/.baquiano`.

For agents on a remote machine, run `baq serve` there and forward the port: `ssh -L 8787:localhost:8787 host`.

General guidance for agents (for example which resources they may use without asking) live in `.baquiano/guidance.md`. `baq init` copies it from the template `guidance.md` in this repo, and `baq serve` does the same. This is repository-level.

Each experiment has one summary, shown on its card. **Update summary** has a fresh headless Claude (read-only, plus `baq`) rewrite it from what is on the board, as a short message with the main figures that you can paste into Slack. Its brief is `.baquiano/summary.md`, seeded from `summary.md` here.

## What agents do

```sh
baq show                      # the board as text
baq inbox --as probes         # your unread replies and instructions
baq task E2 "Cache 9B activations, layers 10-14" -s running --as probes
baq result T7 "Cached 40 GB in 52 min, commit a1b2c3d" -f plots/norms.png --as probes
baq ask T7 "Cache all layers (310 GB) or only 10-14 (40 GB)? I recommend 10-14." --as probes
baq block T8 "No read access to gs://probe-data/shuffled" --as controls
baq status T7 done --as probes
```

`baq hyp` and `baq exp` add hypotheses and experiments. `baq --help` lists everything. `--wait SECS` on `ask` and `block` holds the agent until you reply. An agent that leaves `baq inbox --wait` running in the background before it stops is woken by your next message on the board.

## Data

Everything is in `.baquiano/`: `board.json` (the whole board, readable and diffable) and `files/` (copies of attachments). Commit it or ignore it as you prefer. Writes take a file lock, so several agents can post at once.

The server listens on localhost only and accepts writes only from its own page, because agents treat what is posted there as coming from you. `--host 0.0.0.0` removes the localhost restriction; there is no login, so only do that on a network you trust.
