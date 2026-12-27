#!/usr/bin/env bash
# Symlink every skill, flattened, into the tool skill folders.
set -euo pipefail
repo="$(cd "$(dirname "$0")/.." && pwd)"

for dest in "$HOME/.claude/skills" "$HOME/.agents/skills"; do
  mkdir -p "$dest"
  # Drop links into this repo whose target moved or was removed.
  for link in "$dest"/*; do
    if [[ -L $link && ! -e $link && $(readlink "$link") == "$repo"/* ]]; then rm "$link"; fi
  done
  for file in "$repo"/skills/*/*/SKILL.md; do
    src="$(dirname "$file")"
    target="$dest/$(basename "$src")"
    if [[ -e $target || -L $target ]] && ! [[ -L $target && $(readlink "$target") == "$repo"/* ]]; then
      echo "skip (already exists): $target" >&2
      continue
    fi
    ln -sfn "$src" "$target"
  done
done
