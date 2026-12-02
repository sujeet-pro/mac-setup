#!/usr/bin/env bash
# clone-repos.sh — Clone repos listed in repos.txt into ~/workspace (SSH only).
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LIST="$SCRIPT_DIR/../../repos.txt"
WORKSPACE="${HOME}/workspace"

DRY_RUN=false
[[ "${1:-}" == "--dry-run" ]] && DRY_RUN=true

if [[ "$DRY_RUN" != true ]] && ! ssh -o BatchMode=yes -o StrictHostKeyChecking=accept-new -T git@github.com 2>&1 | grep -q "successfully authenticated"; then
    echo "  ⚠ GitHub SSH not authenticated yet; skipping repo clones."
    echo "    Finish MANUAL-SETUP.md §6, then run: ./setup.sh --repos"
    exit 0
fi

while read -r repo; do
    [[ -z "$repo" || "$repo" == \#* ]] && continue
    if [[ "$repo" != git@github.com:*.git ]]; then
        echo "  ✗ Skipping '$repo' (must be git@github.com:<owner>/<repo>.git)" >&2
        continue
    fi
    name="$(basename "$repo" .git)"
    dest="$WORKSPACE/$name"
    if [[ -d "$dest/.git" ]]; then
        echo "  ✓ $name already cloned"
    elif [[ "$DRY_RUN" = true ]]; then
        echo "  [Dry-Run] git clone $repo $dest"
    else
        mkdir -p "$WORKSPACE"
        git clone "$repo" "$dest"
    fi
done < "$LIST"
