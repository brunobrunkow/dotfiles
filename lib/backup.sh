#!/bin/sh
# Shared backup helpers for the dotfiles install scripts.
#
# Source this file from an install script:
#     . "$DOTFILES_DIR/lib/backup.sh"
#
# Both helpers ignore symlinks — only real files/directories are backed up.

# Move an existing real file or directory aside with a timestamp suffix,
# so a symlink can be created in its place. Used by the install scripts
# before they create symlinks.
backup_file() {
    _bf_target="$1"
    if [ -e "$_bf_target" ] && [ ! -L "$_bf_target" ]; then
        _bf_copy="$_bf_target.backup.$(date +%Y%m%d_%H%M%S)"
        mv "$_bf_target" "$_bf_copy"
        echo "  💾 Backed up $_bf_target → $_bf_copy"
    fi
}

# Copy an existing file to a timestamped backup, leaving the original
# in place. Used by `make backup`.
backup_copy() {
    _bc_target="$1"
    if [ -f "$_bc_target" ] && [ ! -L "$_bc_target" ]; then
        _bc_copy="$_bc_target.backup.$(date +%Y%m%d_%H%M%S)"
        cp "$_bc_target" "$_bc_copy"
        echo "  💾 Backed up $_bc_target → $_bc_copy"
    fi
}
