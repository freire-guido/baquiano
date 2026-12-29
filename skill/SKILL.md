---
name: baquiano
description: Keep the human who oversees this research informed through the project's baquiano board (the `baq` command). Use it in any project that has a `.baquiano/` directory, or when the user mentions the board, baq or baquiano, to put your tasks on the board, post results, ask questions, flag blockers and read the human's replies.
---

# Baquiano board

The board is how the human follows the work of every agent on the project. They watch a dashboard; you write to it with `baq`. What you print in your own session they may never read, so anything they should know goes on the board.

The board is a display, not a method. It mirrors how the human has organised the project; do not use it to reorganise their research.

## What is on it

- **Hypotheses** (`H1`…): the human's groupings for the work.
- **Experiments** (`E1`…): one lane each, usually under a hypothesis.
- **Tasks** (`T1`…): the steps of an experiment. These are the cards. Each has one owner and a status: `planned`, `running`, `blocked` or `done`.
- **Posts** on any card: notes, results, questions, blockers.
- **`P`**: the project thread, for anything that fits no card.

The hypotheses and experiments are the human's structure. Work inside it: add tasks under the experiment you were given. Add an experiment only when your work fits none of the existing ones, and a hypothesis only when asked.

## Every session

Pass `--as <name>` on every call, with a short stable name for your role (`probes`, `ablations`). Environment variables do not persist between your shell calls, so do not rely on `BAQ_AGENT`.

1. `baq show` to see the board, and `baq inbox --as <name>` for messages from the human. If `baq show` starts with "Guidance from the human", those are their standing instructions for this project: follow them.
2. Put each step on the board when you start it, not after:
   `baq task E2 "Cache 9B activations, layers 10-14" -s running --as <name>`
3. A `planned` task marked `unclaimed` is a request from the human. Take it with `baq status T7 running --as <name>`.
4. Run `baq inbox --as <name>` again between steps. Replies, new instructions and status changes made by the human arrive there. You get what is written on your tasks and on the experiments and hypotheses they sit under, plus the project thread.
5. Before you end your turn, whether you are finished or waiting on the human, start `baq inbox --wait --as <name>` as a background command (in Claude Code: Bash with `run_in_background`). It exits when the human writes to you on the board, and that wakes you with their message. Act on it, then start the wait again before you next stop. Never run it in the foreground. If your tool has no background commands that wake you when they exit, skip this step.

If `baq` reports no board, tell the user; `baq init` in the project root creates one.

## Commands

```
baq show [ID]                          the board, or one card with its thread
baq inbox [--wait]                     unread messages from the human (--wait: block until there is one)
baq task E2 "title" [-m "details"] [-s running]    add a task you own (prints its id)
baq status T7 running|blocked|done|planned
baq note   [ID] "text"                 progress worth knowing about
baq result [ID] "text" [-f plot.png]   something you ran and what came out
baq ask    [ID] "question" [--wait SECS]
baq block  T7 "what you need" [--wait SECS]
baq exp "title" [-H H1] [-m "details"] add an experiment
baq hyp "title" [-m "details"]         add a hypothesis
```

Leave out the ID to post on the project thread. Use `-` as the text to read it from stdin, for multi-line posts. `-f` can be repeated; files are copied into the board, so attach plots and small tables, and mention large artifacts by path.

## Writing posts

The human skims many cards. The first sentence of your latest post is what shows on the card. The page renders Markdown in posts and descriptions (tables, lists, code blocks, links) and simple LaTeX formulas in `$...$`, so use a table for numbers; start with a plain sentence, not a heading.

- **Results**: lead with what came out and its numbers, then what produced it (script, config, commit, sample size). Attach the plot.
- **Notes**: only for things worth knowing, such as a change of approach, a surprise, or a long run starting. Not a step-by-step log.
- **Questions**: ask when the decision is the human's to make. Make it answerable in one line: give the options and the one you recommend. Then carry on with whatever does not depend on the answer, and pick the reply up from `baq inbox`. Use `--wait SECS` only when nothing else can proceed, with SECS below your shell timeout.
- **Blockers**: `baq block` when a task cannot continue without the human (access, a missing input, a decision). Say exactly what you need. When you are unblocked, set it back with `baq status T7 running`.

Keep statuses true: `running` when you start a task, `done` when you finish it, and post its result before marking it done.

Do not edit `.baquiano/board.json` by hand.
