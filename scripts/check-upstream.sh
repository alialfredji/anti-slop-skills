#!/usr/bin/env bash
# Show whether each source repo has new commits since we copied it.
# Usage: ./scripts/check-upstream.sh
# Copied commits come from CREDITS.md. Needs git and network access.
set -euo pipefail

here="$(cd "$(dirname "$0")/.." && pwd)"

# repo | copied commit (keep in sync with CREDITS.md)
sources=(
  "humanlayer/skills|4d69d20f6e9b57b4fcf0d501ccfb1be961f0f329"
  "dmmulroy/anti-slop|63dbb09f73438e550a6991dc6d778f979ffbf183"
  "mattpocock/skills|fe3b143d813e0d9f0b22531e4e4c5f239745d643"
  "cursor/plugins|398a4386fc824cb5e5aa538b156fccc93c73857a"
)

for entry in "${sources[@]}"; do
  repo="${entry%%|*}"
  copied="${entry##*|}"
  latest="$(git ls-remote "https://github.com/$repo" HEAD | cut -f1)"

  if [ "$latest" = "$copied" ]; then
    echo "up to date   $repo"
  else
    echo "NEW COMMITS  $repo  copied ${copied:0:7}, latest ${latest:0:7}"
    echo "             compare: https://github.com/$repo/compare/${copied:0:7}...${latest:0:7}"
  fi
done

echo
echo "To update: re-copy the skill folders listed in $here/CREDITS.md, then update the commits there and in this script."
