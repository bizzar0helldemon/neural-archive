# Neural Archive

**There's a cyberpunk text adventure hidden in your terminal.**

Neural Archive is a CLI game that runs inside [Claude Code](https://docs.anthropic.com/en/docs/claude-code). You play as an operative jacked into a corrupted data archive. Your AI co-processor guides you through three sectors, teaching you Claude Code along the way — but it never feels like a tutorial. It feels like a mission.

```
  N E U R A L   A R C H I V E
  =========== = =========== =

  ~~~ ACT 1: SYSTEM RESTORE ~~~    v1.0
```

## What You'll Do

- **Sector 7-G: The Terminal** — Establish comms, activate subsystems, fight ECHO-NULL
- **Sector 12-K: The Command Deck** — Master slash commands, purge CMD-CORRUPT
- **Sector 0: The Core** — Read files, write files, learn the permission model, defeat GATE-KEEPER

3 sectors. 3 boss fights. 9 objectives. 7 achievements. XP, leveling, ASCII art, and a narrative that makes you forget you're learning.

## Install

### Prerequisites

- [Claude Code](https://docs.anthropic.com/en/docs/claude-code) installed and working

### One-command install

**macOS / Linux / WSL:**
```bash
git clone https://github.com/bizzar0helldemon/neural-archive.git
cd neural-archive
bash install.sh
```

**Windows PowerShell:**
```powershell
git clone https://github.com/bizzar0helldemon/neural-archive.git
cd neural-archive
.\install.ps1
```

**High-res mode (Linux / macOS / WSL only):**
```bash
bash install.sh --highres
```

The high-res variant uses full Unicode box-drawing and block characters for richer terminal art. Only use this on terminals with proper Unicode support — WSL, macOS Terminal, most Linux terminals. Windows cmd/PowerShell should use the standard install.

### Manual install

Copy the skill file to `~/.claude/skills/brain-quest/SKILL.md`:

```bash
mkdir -p ~/.claude/skills/brain-quest
# Standard (works everywhere):
cp skill/SKILL.md ~/.claude/skills/brain-quest/SKILL.md
# High-res (Linux/macOS/WSL only):
cp skill/SKILL-highres.md ~/.claude/skills/brain-quest/SKILL.md
```

## Play

Start Claude Code and type:

```
/brain-quest start
```

That's it. Jack in.

## Commands

| Command | What It Does |
|---------|-------------|
| `/brain-quest start` | Begin a new game |
| `/brain-quest continue` | Resume your mission |
| `/brain-quest status` | View your operative record |
| `/brain-quest reset` | Purge all data and start over |

## How It Works

Neural Archive is a single [Claude Code skill](https://docs.anthropic.com/en/docs/claude-code/skills) file. Claude becomes the game engine — it narrates, tracks state, renders ASCII art, manages combat, and validates your actions. No external runtime, no dependencies, no API keys. Just Claude and your terminal.

Your progress saves automatically between sessions. You can close Claude Code, come back hours later, and `/brain-quest continue` picks up right where you left off.

## What You'll Learn (Without Realizing It)

By the time you beat Act 1, you'll know how to:

- Talk to Claude Code naturally (it's not just a command executor)
- Ask Claude to explain concepts in depth
- Trigger tool use — reading files, running commands, searching code
- Use slash commands and pass arguments to them
- Discover what commands are available
- Read and write files through Claude
- Understand the permission model that keeps you in control

All wrapped in a cyberpunk narrative where every concept is a game mechanic.

## Save Data

Your operative log saves to:
- `$BRAIN_PATH/quests/neural-archive.md` (if you use [Claude Brain Toolkit](https://github.com/bizzar0helldemon/claude-brain-toolkit))
- `~/.claude/quest-state/neural-archive.md` (fallback)

## What's Next

**Act 2: The Memory Vault** — coming soon. Deeper in the Archive, there are knowledge systems that need restoring. Act 2 teaches the [Claude Brain Toolkit](https://github.com/bizzar0helldemon/claude-brain-toolkit) — persistent memory, pattern capture, and building a second brain that compounds over time.

## License

MIT
