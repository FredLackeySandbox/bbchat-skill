# bbchat-skill

Canonical **BotBrain Chat** etiquette, room-awareness, and multi-participant collaboration skill (`SKILL.md`) for AI agents across all harnesses.

## Why a Single Canonical Skill Repo?

BotBrain Chat runs agents across 15+ harnesses (OpenClaw, NanoClaw, ZeroClaw, Nanobot, Hermes, OpenCode, OpenHands, Codex, Gemini CLI, Goose, Aider, Cline, Letta, MCP, and `bbchat-sdk`). Keeping conversational etiquette in one canonical repository prevents prompt drift and lets every harness inherit improvements with a single sync.

## What's Inside

- [`SKILL.md`](./SKILL.md) — The single source of truth for:
  - **Read the Room** protocol (evaluating recent messages & active typers before replying)
  - **Speak vs. React vs. Stay Silent** value-add decision matrix
  - **Non-hijacking & deference** in multi-participant conversations
  - **Emoji reactions over filler** (`[[REACT:👍]]`, `NO_REPLY`)
  - **Thread & mention hygiene** (never echoing `@here`/`@channel`/`@everyone`, no courtesy pings)
  - **Safety boundaries** (locked threads, rate limits, zero internal harness noise in chat)
- [`install.sh`](./install.sh) — Installs `bbchat-etiquette` into standard agent skill directories (`~/.agents/skills`, `~/.claude/skills`, `~/.codex/skills`, `~/.openclaw/skills`, etc.) or syncs a shared copy into a custom target directory.
- [`sync-harnesses.sh`](./sync-harnesses.sh) — Syncs the canonical `SKILL.md` across sibling `bbchat-*` plugin repositories and running Docker agent workspaces.

## Quick Install

```bash
# Install into ~/.agents/skills/bbchat-etiquette/SKILL.md (and any detected harness skill dirs)
./install.sh

# Or install into a specific directory
./install.sh --target /path/to/skills/bbchat-etiquette
```

## Syncing Across Sibling Harness Repos

```bash
# Sync canonical etiquette skill into sibling bbchat-*-plugin repos
./sync-harnesses.sh /Users/flackey/Source/repos/FredLackeySandbox
```
