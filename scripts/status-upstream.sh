#!/usr/bin/env bash
set -euo pipefail

root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
cd "$root"

if [ ! -f .gitmodules ]; then
  echo "No submodules found."
  exit 1
fi

git submodule foreach --quiet '
  git fetch --quiet
  default_branch=$(git symbolic-ref --short refs/remotes/origin/HEAD 2>/dev/null | sed "s|^origin/||")
  if [ -z "$default_branch" ]; then default_branch=master; fi
  local_sha=$(git rev-parse --short HEAD)
  local_date=$(git log -1 --pretty=%cs)
  remote_sha=$(git rev-parse --short "origin/$default_branch")
  remote_date=$(git log -1 --pretty=%cs "origin/$default_branch")
  echo "$name"
  echo "  local   : $local_sha $local_date"
  echo "  upstream: $remote_sha $remote_date (origin/$default_branch)"
'
