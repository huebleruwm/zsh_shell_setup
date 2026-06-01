#!/bin/bash
set -euo pipefail

if [ "$#" -lt 1 ] || [ "$#" -gt 2 ]; then
  echo "Usage: $(basename "$0") owner/repo [destination]" >&2
  exit 1
fi

repo="$1"
dest="${2:-}"

if [ -n "$dest" ]; then
  git clone "https://github.com/${repo}.git" "$dest"
else
  git clone "https://github.com/${repo}.git"
fi
