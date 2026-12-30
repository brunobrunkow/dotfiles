#!/bin/sh

set -e  # Exit on error
set -u  # Exit on undefined variable

DOTFILES_DIR="$(cd "$(dirname "$0")/.." && pwd)"
. "$DOTFILES_DIR/lib/backup.sh"

AGENT_DIR="$DOTFILES_DIR/agent"
CLAUDE_DIR="$HOME/.claude"

echo "🤖 Setting up agent configuration..."

# Create .claude directory if it doesn't exist
mkdir -p "$CLAUDE_DIR"

# Generic agent instructions (AGENTS.md). This is the single source of truth;
# it is symlinked to the location each tool reads. Claude Code reads
# ~/.claude/CLAUDE.md — other tools (e.g. Codex) can symlink the same
# AGENTS.md to their own location (e.g. ~/.codex/AGENTS.md).
backup_file "$CLAUDE_DIR/CLAUDE.md"
if ln -sf "$AGENT_DIR/AGENTS.md" "$CLAUDE_DIR/CLAUDE.md"; then
    echo "  ✅ Symlinked AGENTS.md → ~/.claude/CLAUDE.md"
else
    echo "  ❌ Failed to symlink AGENTS.md" >&2
    exit 1
fi

# Claude Code specific settings (agent/claude/)
backup_file "$CLAUDE_DIR/settings.json"
if ln -sf "$AGENT_DIR/claude/settings.json" "$CLAUDE_DIR/settings.json"; then
    echo "  ✅ Symlinked Claude Code settings.json"
else
    echo "  ❌ Failed to symlink settings.json" >&2
    exit 1
fi

backup_file "$CLAUDE_DIR/statusline.sh"
if ln -sf "$AGENT_DIR/claude/statusline.sh" "$CLAUDE_DIR/statusline.sh"; then
    echo "  ✅ Symlinked Claude Code statusline.sh"
else
    echo "  ❌ Failed to symlink statusline.sh" >&2
    exit 1
fi

echo "🎉 Agent setup complete!"
