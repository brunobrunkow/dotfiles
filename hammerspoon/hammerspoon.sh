#!/bin/sh

set -e  # Exit on error
set -u  # Exit on undefined variable

DOTFILES_DIR="$(cd "$(dirname "$0")/.." && pwd)"
. "$DOTFILES_DIR/lib/backup.sh"

echo "✨ Setting up Hammerspoon..."

# Back up an existing real directory, remove an existing symlink
backup_file ~/.hammerspoon
if [ -L ~/.hammerspoon ]; then
    rm ~/.hammerspoon
fi

# Create symlink
if ln -sf "$DOTFILES_DIR/hammerspoon" ~/.hammerspoon; then
    echo "  ✅ Created symlink for Hammerspoon config"
else
    echo "  ❌ Failed to create symlink for Hammerspoon config" >&2
    exit 1
fi

echo "🎉 Hammerspoon setup complete!"
