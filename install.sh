#!/bin/bash
# Neural Archive — Installer
# Usage: bash install.sh [--highres]

set -e

SKILL_DIR="$HOME/.claude/skills/brain-quest"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo ""
echo "  N E U R A L   A R C H I V E"
echo "  =========== = =========== ="
echo ""

# Check for --highres flag
if [ "$1" = "--highres" ]; then
  SOURCE="$SCRIPT_DIR/skill/SKILL-highres.md"
  VARIANT="high-res (Unicode)"
  if [ ! -f "$SOURCE" ]; then
    echo "  ERROR: skill/SKILL-highres.md not found."
    exit 1
  fi
else
  SOURCE="$SCRIPT_DIR/skill/SKILL.md"
  VARIANT="standard (ASCII)"
  if [ ! -f "$SOURCE" ]; then
    echo "  ERROR: skill/SKILL.md not found."
    echo "  Run this script from the neural-archive directory."
    exit 1
  fi
fi

echo "  Variant: $VARIANT"
echo "  Installing to $SKILL_DIR ..."
echo ""

mkdir -p "$SKILL_DIR"
cp "$SOURCE" "$SKILL_DIR/SKILL.md"

echo "  +------------------------------------+"
echo "  |  * INSTALLATION COMPLETE *         |"
echo "  |                                    |"
echo "  |  Start Claude Code and type:       |"
echo "  |  /brain-quest start                |"
echo "  |                                    |"
echo "  |  Jack in, operative.               |"
echo "  +------------------------------------+"
echo ""
echo "  Tip: Run with --highres for full Unicode"
echo "  art (Linux/macOS/WSL only)."
echo ""
