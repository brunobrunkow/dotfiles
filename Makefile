.PHONY: install update backup clean help ssh

# All paths this repo symlinks into the home directory.
SYMLINKED_PATHS = $(HOME)/.zshrc $(HOME)/.p10k.zsh $(HOME)/.gitconfig $(HOME)/.gitignore_global $(HOME)/.config/ghostty/config $(HOME)/.claude/CLAUDE.md $(HOME)/.claude/settings.json $(HOME)/.claude/statusline.sh $(HOME)/.hammerspoon

help:
	@echo "╔═══════════════════════════════════╗"
	@echo "║  📚 Dotfiles Management Help      ║"
	@echo "╚═══════════════════════════════════╝"
	@echo ""
	@echo "🚀 make install  - Run full installation"
	@echo "🔄 make update   - Update symlinks only"
	@echo "💾 make backup   - Backup existing configs"
	@echo "🔐 make ssh      - Setup SSH keys and config"
	@echo "🧹 make clean    - Remove symlinks"
	@echo "❓ make help     - Show this help"
	@echo ""

install:
	@echo "🚀 Starting full installation...\n"
	@sh bootstrap.sh

update:
	@echo "🔄 Updating symlinks..."
	@sh git/git.sh
	@sh zsh/zsh.sh
	@sh ghostty/ghostty.sh
	@sh hammerspoon/hammerspoon.sh
	@sh agent/agent.sh
	@echo "✅ Symlinks updated!\n"

backup:
	@echo "💾 Backing up existing configs..."
	@. lib/backup.sh; for f in $(SYMLINKED_PATHS); do backup_copy "$$f"; done
	@echo "✅ Backups created with timestamp!\n"

ssh:
	@echo "🔐 Setting up SSH..."
	@bash ssh/ssh.sh

clean:
	@echo "🧹 Removing symlinks..."
	@for f in $(SYMLINKED_PATHS); do \
		if [ -L "$$f" ] && readlink "$$f" | grep -qF "$(CURDIR)"; then \
			rm "$$f" && echo "  ✅ Removed $$f"; \
		elif [ -L "$$f" ]; then \
			echo "  ⚠️  Skipped $$f (symlink points outside this repo)"; \
		elif [ -e "$$f" ]; then \
			echo "  ⚠️  Skipped $$f (not a symlink, leaving it in place)"; \
		fi; \
	done
	@echo "✅ All symlinks removed!\n"
