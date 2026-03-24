#!/bin/bash
# Neural Archive — One-line installer
# Usage: bash install.sh

set -e

SKILL_DIR="$HOME/.claude/skills/brain-quest"

echo ""
echo "  N E U R A L   A R C H I V E"
echo "  =========== = =========== ="
echo ""
echo "  Installing to $SKILL_DIR ..."
echo ""

mkdir -p "$SKILL_DIR"

# Determine source — local or remote
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

if [ -f "$SCRIPT_DIR/skill/SKILL.md" ]; then
  cp "$SCRIPT_DIR/skill/SKILL.md" "$SKILL_DIR/SKILL.md"
else
  echo "  ERROR: skill/SKILL.md not found."
  echo "  Run this script from the neural-archive directory."
  exit 1
fi

echo "  +------------------------------------+"
echo "  |  * INSTALLATION COMPLETE *         |"
echo "  |                                    |"
echo "  |  Start Claude Code and type:       |"
echo "  |  /brain-quest start                |"
echo "  |                                    |"
echo "  |  Jack in, operative.               |"
echo "  +------------------------------------+"
echo ""
