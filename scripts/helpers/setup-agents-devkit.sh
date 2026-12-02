#!/usr/bin/env bash
# setup-agents-devkit.sh — Clone agents-devkit (SSH) and run its installer.
# Requires a working GitHub SSH key; skips with a warning otherwise.
set -euo pipefail

DRY_RUN=false
[[ "${1:-}" == "--dry-run" ]] && DRY_RUN=true

REPO="git@github.com:sujeet-pro/agents-devkit.git"
DEST="${HOME}/workspace/agents-devkit"

if [[ -d "$DEST/.git" ]]; then
    echo "  ✓ agents-devkit already cloned: $DEST"
else
    if [[ "$DRY_RUN" = true ]]; then
        echo "  [Dry-Run] git clone $REPO $DEST"
    else
        if ! ssh -o BatchMode=yes -o StrictHostKeyChecking=accept-new -T git@github.com 2>&1 | grep -q "successfully authenticated"; then
            echo "  ⚠ GitHub SSH not authenticated yet; skipping agents-devkit."
            echo "    Finish MANUAL-SETUP.md §6 (SSH key + gh auth), then run: ./setup.sh --agents"
            exit 0
        fi
        mkdir -p "$(dirname "$DEST")"
        git clone "$REPO" "$DEST"
    fi
fi

if [[ "$DRY_RUN" = true ]]; then
    echo "  [Dry-Run] $DEST/install/install.sh --profile personal"
else
    "$DEST/install/install.sh" --profile personal
fi
