#!/usr/bin/env bash
# Copy every skill in ./skills into a Claude Code skills folder.
#   ./install.sh            -> ~/.claude/skills
#   ./install.sh --project  -> ./.claude/skills (run from the target repo)
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"

if [ "${1:-}" = "--project" ]; then
  dest="$PWD/.claude/skills"
else
  dest="$HOME/.claude/skills"
fi

mkdir -p "$dest"

for dir in "$here"/skills/*/; do
  name="$(basename "$dir")"
  if [ -e "$dest/$name" ]; then
    echo "skip   $name (already exists in $dest)"
    continue
  fi
  cp -R "$dir" "$dest/$name"
  echo "added  $name"
done

echo "Done. Restart Claude Code and type / to see the skills."
