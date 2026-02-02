#!/usr/bin/env bash
set -euo pipefail

root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
cd "$root"

if [ ! -f .gitmodules ]; then
  echo "No submodules found."
  exit 1
fi

dirty=$(git submodule foreach --quiet 'if ! git diff --quiet || ! git diff --cached --quiet; then echo "$name"; fi')
if [ -n "$dirty" ]; then
  echo "Dirty submodules detected:"
  echo "$dirty"
  echo "Stash or commit inside submodules before updating."
  exit 1
fi

echo "Updating submodules..."
git submodule update --init --remote

echo "\nCurrent submodule commits:"
git submodule foreach --quiet 'echo "$name -> $(git rev-parse --short HEAD) ($(git log -1 --pretty=%cs))"'
