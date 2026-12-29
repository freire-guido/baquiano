#!/bin/sh
# Put `baq` on PATH and link the skill into Claude Code. Safe to run again.
set -e
here=$(cd "$(dirname "$0")" && pwd)
mkdir -p "$HOME/.local/bin" "$HOME/.claude/skills"
ln -sf "$here/baq" "$HOME/.local/bin/baq"
ln -sfn "$here/skill" "$HOME/.claude/skills/baquiano"
echo "baq   -> $HOME/.local/bin/baq"
echo "skill -> $HOME/.claude/skills/baquiano"
