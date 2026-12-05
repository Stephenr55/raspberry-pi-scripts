#!/usr/bin/env bash
set -Eeuo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/lib/common.sh"
require_raspberry_pi_os

project_dir="${1:-.}"
if [[ ! -d "$project_dir" ]]; then
    printf 'Error: project directory not found: %s\n' "$project_dir" >&2
    exit 1
fi

project_dir=$(cd -- "$project_dir" && pwd)
printf 'Git status for: %s\n' "$project_dir"
printf '========================\n'

if ! git -C "$project_dir" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    printf 'This folder is not a Git repository.\n'
    printf 'To start one: cd %s && git init\n' "$project_dir"
    exit 0
fi

printf 'Branch: '; git -C "$project_dir" branch --show-current
printf '\nStatus:\n'
git -C "$project_dir" status --short --branch

printf '\nRecent commits:\n'
if git -C "$project_dir" rev-parse HEAD >/dev/null 2>&1; then
    git -C "$project_dir" log -5 --oneline --decorate
else
    printf 'No commits yet.\n'
fi
