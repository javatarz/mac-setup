#!/bin/sh
set -e

# Get absolute path to this script's directory
pos="$(cd "$(dirname "$0")" && pwd)"

echo
echo "> Setting up Claude Code"

echo ">> Installing Claude Code"
curl -fsSL https://claude.ai/install.sh | bash

# The installer puts claude in ~/.local/bin, which may not be on PATH yet in this shell
export PATH="$HOME/.local/bin:$PATH"

# Create ~/.claude directory if it doesn't exist
mkdir -p ~/.claude

# Symlink statusline script
echo ">> Linking statusline script"
ln -sf "$pos/statusline.sh" ~/.claude/statusline.sh

# Remove legacy commands symlink (commands migrated to skills)
echo ">> Removing legacy commands symlink"
rm -rf ~/.claude/commands

# Symlink skills directory
echo ">> Linking skills directory"
rm -rf ~/.claude/skills
ln -sf "$pos/skills" ~/.claude/skills

# Skills that also run in Claude Desktop come from the javatarz/claude-skills marketplace.
# Failures stop the script (set -e) instead of silently skipping the plugins.
echo ">> Installing plugins from javatarz/claude-skills"
claude plugin marketplace add javatarz/claude-skills
claude plugin install sound-like-a-human@javatarz-skills
claude plugin install herdr@javatarz-skills

echo ">> Claude Code setup complete"
echo "   Note: Claude Desktop chat/Cowork: add the marketplace once in Customize > Plugins (javatarz/claude-skills)"
echo "   Note: settings.json is not symlinked (contains machine-specific plugin configs)"
