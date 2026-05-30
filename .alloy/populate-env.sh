#!/usr/bin/env bash
# Idempotent helper to seed local-dev config for the Alloy sandbox.
# Safe to re-run; never overwrites non-placeholder values supplied by the user.
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CONFIG_FILE="$REPO_ROOT/config.toml"
EXAMPLE_FILE="$REPO_ROOT/config.example.toml"

# Make sure the app has a config.toml. The app would auto-copy this on startup,
# but creating it up front lets the file appear in the mounted volume immediately.
if [ ! -f "$CONFIG_FILE" ] && [ -f "$EXAMPLE_FILE" ]; then
  cp "$EXAMPLE_FILE" "$CONFIG_FILE"
fi

# Ensure runtime storage dirs exist so volume mounts don't create them as root.
mkdir -p "$REPO_ROOT/storage" "$REPO_ROOT/storage/tasks" "$REPO_ROOT/storage/cache_videos"

exit 0
