#!/bin/sh

set -e  # Exit on error
set -u  # Exit on undefined variable

DOTFILES_DIR="$(cd "$(dirname "$0")/.." && pwd)"
. "$DOTFILES_DIR/lib/backup.sh"

echo "💻 Setting up Zsh..."

# oh-my-zsh
if [ -d ~/.oh-my-zsh ]; then
    echo "  ⚠️  oh-my-zsh already installed, skipping..."
else
    echo "  📥 Installing oh-my-zsh..."
    # --unattended: without it the installer execs into an interactive zsh and halts this script
    if sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended; then
        echo "  ✅ oh-my-zsh installed"
    else
        echo "  ❌ Failed to install oh-my-zsh" >&2
        exit 1
    fi
fi

# download fonts
echo "  🔤 Downloading Powerline fonts..."
cd ~/Library/Fonts || exit 1
for font in "Regular" "Bold" "Italic" "Bold%20Italic"; do
    font_file="MesloLGS NF ${font}.ttf"
    font_file_clean=$(echo "$font_file" | sed 's/%20/ /g')
    if [ -f "$font_file_clean" ]; then
        echo "    ⚠️  Font $font_file_clean already exists, skipping..."
    else
        curl -fsSL -O "https://github.com/romkatv/powerlevel10k-media/raw/master/MesloLGS%20NF%20${font}.ttf"
    fi
done
echo "  ✅ Fonts downloaded"

# themes and plugins
POWERLEVEL10K_DIR="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k"
if [ -d "$POWERLEVEL10K_DIR" ]; then
    echo "  ⚠️  Powerlevel10k already installed, skipping..."
else
    echo "  🎨 Installing Powerlevel10k theme..."
    if git clone https://github.com/romkatv/powerlevel10k.git "$POWERLEVEL10K_DIR"; then
        echo "  ✅ Powerlevel10k installed"
    else
        echo "  ❌ Failed to install Powerlevel10k" >&2
        exit 1
    fi
fi

ZSH_AUTOSUGGESTIONS_DIR="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-autosuggestions"
if [ -d "$ZSH_AUTOSUGGESTIONS_DIR" ]; then
    echo "  ⚠️  zsh-autosuggestions already installed, skipping..."
else
    echo "  🔌 Installing zsh-autosuggestions plugin..."
    if git clone https://github.com/zsh-users/zsh-autosuggestions.git "$ZSH_AUTOSUGGESTIONS_DIR"; then
        echo "  ✅ zsh-autosuggestions installed"
    else
        echo "  ❌ Failed to install zsh-autosuggestions" >&2
        exit 1
    fi
fi

FAST_SYNTAX_HIGHLIGHTING_DIR="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/fast-syntax-highlighting"
if [ -d "$FAST_SYNTAX_HIGHLIGHTING_DIR" ]; then
    echo "  ⚠️  fast-syntax-highlighting already installed, skipping..."
else
    echo "  🔌 Installing fast-syntax-highlighting plugin..."
    if git clone https://github.com/zdharma-continuum/fast-syntax-highlighting.git "$FAST_SYNTAX_HIGHLIGHTING_DIR"; then
        echo "  ✅ fast-syntax-highlighting installed"
    else
        echo "  ❌ Failed to install fast-syntax-highlighting" >&2
        exit 1
    fi
fi

ZSH_AUTOCOMPLETE_DIR="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-autocomplete"
if [ -d "$ZSH_AUTOCOMPLETE_DIR" ]; then
    echo "  ⚠️  zsh-autocomplete already installed, skipping..."
else
    echo "  🔌 Installing zsh-autocomplete plugin..."
    if git clone https://github.com/marlonrichert/zsh-autocomplete.git "$ZSH_AUTOCOMPLETE_DIR"; then
        echo "  ✅ zsh-autocomplete installed"
    else
        echo "  ❌ Failed to install zsh-autocomplete" >&2
        exit 1
    fi
fi

# create symbolic links
backup_file ~/.zshrc
if ln -sf "$DOTFILES_DIR/zsh/.zshrc" ~/.zshrc; then
    echo "  ✅ Created symlink for .zshrc"
else
    echo "  ❌ Failed to create symlink for .zshrc" >&2
    exit 1
fi

if chmod +x "$DOTFILES_DIR/bin/gameon"; then
    echo "  ✅ Ensured gameon is executable"
else
    echo "  ❌ Failed to set executable bit on gameon" >&2
    exit 1
fi

backup_file ~/.p10k.zsh
if ln -sf "$DOTFILES_DIR/zsh/p10k/.p10k.zsh" ~/.p10k.zsh; then
    echo "  ✅ Created symlink for .p10k.zsh"
else
    echo "  ❌ Failed to create symlink for .p10k.zsh" >&2
    exit 1
fi

echo "🎉 Zsh setup complete!"
