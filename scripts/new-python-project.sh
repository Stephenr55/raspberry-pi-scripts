#!/usr/bin/env bash
set -Eeuo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/lib/common.sh"
require_raspberry_pi_os

if (( $# < 1)); then
    printf 'Usage: bash scripts/new-python-project.sh PROJECT_NAME\n' >&2
    exit 1
fi

project_name="$1"
if [[ "$project_name" =~ [^A-Za-z0-9_-] ]]; then
    printf 'Error: use only letters, numbers, hyphens, and underscores.\n' >&2
    exit 1
fi

if [[ -e "$project_name" ]]; then
    printf 'Error: %s already exists.\n' "$project_name" >&2
    exit 1
fi

mkdir -p "$project_name/.vscode"
cat > "$project_name/main.py" <<'PY'
print("Hello, Raspberry Pi!")
PY

cat > "$project_name/.gitignore" <<'EOF'
.venv/
__pycache__/
*.py[cod]
.env
EOF

cat > "$project_name/README.md" <<EOF
# $project_name

A beginner Python project for Raspberry Pi OS.

## Setup

\`\`\`bash
python3 -m venv .venv
source .venv/bin/activate
python3 main.py
\`\`\`

The virtual environment keeps this project's Python packages separate from the rest of the system.
EOF

cat > "$project_name/.vscode/settings.json" <<'EOF'
{
  "python.defaultInterpreterPath": "${workspaceFolder}/.venv/bin/python"
}
EOF

printf 'Created %s.\n' "$project_name"
printf 'Next steps:\n'
printf '  cd %s\n' "$project_name"
printf '  python3 -m venv .venv\n'
printf '  source .venv/bin/activate\n'
printf '  python3 main.py\n'
