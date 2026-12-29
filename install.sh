#!/bin/sh
# Put `baq` on PATH and link the skill into Claude Code (and Codex, if present). Safe to run again.
set -e
here=$(cd "$(dirname "$0")" && pwd)
mkdir -p "$HOME/.local/bin" "$HOME/.claude/skills"
ln -sf "$here/baq" "$HOME/.local/bin/baq"
ln -sfn "$here/skill" "$HOME/.claude/skills/baquiano"
echo "baq   -> $HOME/.local/bin/baq"
echo "skill -> $HOME/.claude/skills/baquiano"
if [ -d "$HOME/.codex" ]; then
  mkdir -p "$HOME/.codex/skills"
  ln -sfn "$here/skill" "$HOME/.codex/skills/baquiano"
  echo "skill -> $HOME/.codex/skills/baquiano"
fi
