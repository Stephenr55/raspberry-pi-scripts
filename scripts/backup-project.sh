#!/usr/bin/env bash
set -Eeuo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/lib/common.sh"
require_raspberry_pi_os

project_dir="${1:-.}"
backup_dir="${2:-$HOME/pi-project-backups}"

if [[ ! -d "$project_dir" ]]; then
    printf 'Error: project directory not found: %s\n' "$project_dir" >&2
    exit 1
fi

command -v tar >/dev/null 2>&1 || { printf 'Error: tar is not installed.\n' >&2; exit 1; }

mkdir -p "$backup_dir"
project_dir=$(cd -- "$project_dir" && pwd)
project_name=$(basename "$project_dir")
backup_name="${project_name}-$(date +%Y-%m-%d_%H-%M-%S).tar.gz"
backup_path="$backup_dir/$backup_name"

printf 'Backing up %s...\n' "$project_dir"
tar -czf "$backup_path" \
    --exclude='.git' \
    --exclude='.venv' \
    --exclude='venv' \
    --exclude='__pycache__' \
    --exclude='*.pyc' \
    -C "$(dirname -- "$project_dir")" \
    "$project_name"

printf 'Backup created: %s\n' "$backup_path"
printf 'This backup excludes .git, virtual environments, and Python cache files.\n'
