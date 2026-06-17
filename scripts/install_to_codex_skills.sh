#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
codex_home="${CODEX_HOME:-$HOME/.codex}"
skills_dir="$codex_home/skills"

mkdir -p "$skills_dir"

for skill in _shared icra-figure icra-polishing icra-reader icra-reproducibility icra-response icra-reviewer icra-writing; do
  src="$repo_root/skills/$skill"
  dest="$skills_dir/$skill"

  if [ ! -d "$src" ]; then
    echo "missing source skill: $src" >&2
    exit 1
  fi

  mkdir -p "$dest"
  rsync -a --delete "$src/" "$dest/"
  echo "installed $skill -> $dest"
done

echo "Restart Codex to pick up updated skills."
