#!/usr/bin/env bash
# Reproduces the Iris 4.3.8 (Minecraft 26.3) Bukkit build from the official hotfix tag.
# VolmLib is pinned to the commit that matches the 4.3.8 API, because the published
# master-SNAPSHOT on JitPack has since changed.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VOLMLIB_COMMIT="c870eef53d15c032edfe15e8506c2f8bf7e9a8e8"
VOLMLIB_DIR="${VOLMLIB_DIR:-$ROOT/../VolmLib-4.3.8}"

if [ ! -e "$VOLMLIB_DIR/.git" ]; then
  git clone --filter=blob:none https://github.com/VolmitSoftware/VolmLib.git "$VOLMLIB_DIR"
fi
git -C "$VOLMLIB_DIR" fetch --all --tags
git -C "$VOLMLIB_DIR" checkout --detach "$VOLMLIB_COMMIT"

cd "$ROOT"
exec ./gradlew buildBukkit --console=plain -PlocalVolmLibDirectory="$VOLMLIB_DIR" "$@"
