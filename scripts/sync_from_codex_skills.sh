#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
codex_home="${CODEX_HOME:-$HOME/.codex}"
skills_dir="$codex_home/skills"

mkdir -p "$repo_root/skills"

for skill in _shared icra-figure icra-polishing icra-reader icra-reproducibility icra-response icra-reviewer icra-writing; do
  src="$skills_dir/$skill"
  dest="$repo_root/skills/$skill"

  if [ ! -d "$src" ]; then
    echo "missing installed skill: $src" >&2
    exit 1
  fi

  mkdir -p "$dest"
  rsync -a --delete "$src/" "$dest/"
  echo "synced $src -> $dest"
done

ruby "$repo_root/scripts/validate_skills.rb"
