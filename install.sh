#!/usr/bin/env bash
set -euo pipefail

# /spec -- Specification Discovery Skill Installer
# Copies the spec skill to your Claude Code setup.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_HOME="${CLAUDE_HOME:-$HOME/.claude}"

echo ""
echo "  /spec -- Specification Discovery"
echo "  Installing to: $CLAUDE_HOME/skills/spec/"
echo ""

# Create skills directory if needed
mkdir -p "$CLAUDE_HOME/skills/spec"

# Copy the skill
cp "$SCRIPT_DIR/.claude/skills/spec/SKILL.md" "$CLAUDE_HOME/skills/spec/SKILL.md"

echo "  Installed."
echo ""
echo "  Usage: Start a Claude Code session and type /spec"
echo ""
