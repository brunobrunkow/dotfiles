#!/bin/sh

set -e  # Exit on error
set -u  # Exit on undefined variable

# Run everything relative to the repo root, no matter where this script
# is invoked from.
cd "$(dirname "$0")"

echo "╔══════════════════════════════════════╗"
echo "║  🚀 Dotfiles Installation Starting   ║"
echo "╚══════════════════════════════════════╝"

# Xcode command line tools
echo "\n🛠️  [1/9] Installing Xcode command line tools..."
if xcode-select -p >/dev/null 2>&1; then
    echo "  ⚠️  Xcode command line tools already installed, skipping..."
else
    if xcode-select --install 2>/dev/null; then
        echo "  ⏳ Waiting for installation to complete..."
        until xcode-select -p >/dev/null 2>&1; do
            sleep 5
        done
        echo "  ✅ Xcode command line tools installed"
    else
        echo "  ❌ Failed to install Xcode command line tools" >&2
    fi
fi
echo "✅ Xcode setup complete\n"

# OSX preferences
echo "🍎 [2/9] Setting up macOS preferences..."
if sh osx/osx.sh; then
    echo "✅ macOS preferences configured\n"
else
    echo "❌ Failed to configure macOS preferences" >&2
    exit 1
fi

# Homebrew 🍺
echo "🍺 [3/9] Setting up Homebrew..."
if sh brew/brew.sh; then
    echo "✅ Homebrew setup complete\n"
else
    echo "❌ Failed to setup Homebrew" >&2
    exit 1
fi

# ZSH
echo "💻 [4/9] Setting up Zsh..."
if sh zsh/zsh.sh; then
    echo "✅ Zsh setup complete\n"
else
    echo "❌ Failed to setup Zsh" >&2
    exit 1
fi

# GIT
echo "📦 [5/9] Setting up Git..."
if sh git/git.sh; then
    echo "✅ Git setup complete\n"
else
    echo "❌ Failed to setup Git" >&2
    exit 1
fi

# SSH
echo "🔐 [6/9] Setting up SSH..."
if bash ssh/ssh.sh; then
    echo "✅ SSH setup complete\n"
else
    echo "❌ Failed to setup SSH" >&2
    exit 1
fi

# Ghostty
echo "👻 [7/9] Setting up Ghostty..."
if sh ghostty/ghostty.sh; then
    echo "✅ Ghostty setup complete\n"
else
    echo "❌ Failed to setup Ghostty" >&2
    exit 1
fi

# Agent configuration (AGENTS.md + Claude Code settings)
echo "🤖 [8/9] Setting up agent configuration..."
if sh agent/agent.sh; then
    echo "✅ Agent setup complete\n"
else
    echo "❌ Failed to setup agent configuration" >&2
    exit 1
fi

# Hammerspoon
echo "🔨 [9/9] Setting up Hammerspoon..."
if sh hammerspoon/hammerspoon.sh; then
    echo "✅ Hammerspoon setup complete\n"
else
    echo "❌ Failed to setup Hammerspoon" >&2
    exit 1
fi

echo "╔══════════════════════════════════════╗"
echo "║  🎉 Installation Complete! 🎉        ║"
echo "╚══════════════════════════════════════╝"
echo "\n📝 Please complete the manual steps listed in README.md"
echo "✨ Happy coding! ✨\n"
