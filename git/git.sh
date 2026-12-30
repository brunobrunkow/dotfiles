#!/bin/sh

set -e  # Exit on error
set -u  # Exit on undefined variable

DOTFILES_DIR="$(cd "$(dirname "$0")/.." && pwd)"
. "$DOTFILES_DIR/lib/backup.sh"

echo "📦 Setting up Git configuration..."

# create links
backup_file ~/.gitignore_global
if ln -sf "$DOTFILES_DIR/git/.gitignore_global" ~/.gitignore_global; then
    echo "  ✅ Created symlink for .gitignore_global"
else
    echo "  ❌ Failed to create symlink for .gitignore_global" >&2
    exit 1
fi

backup_file ~/.gitconfig
if ln -sf "$DOTFILES_DIR/git/.gitconfig" ~/.gitconfig; then
    echo "  ✅ Created symlink for .gitconfig"
else
    echo "  ❌ Failed to create symlink for .gitconfig" >&2
    exit 1
fi

echo "🎉 Git configuration complete!"
