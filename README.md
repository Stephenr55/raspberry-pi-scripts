# Raspberry Pi Maintenance and Beginner Coding Scripts

Beginner-friendly shell scripts for Raspberry Pi OS.

## System maintenance

- `scripts/check-updates.sh` — checks for available package upgrades without installing them.
- `scripts/install-updates.sh` — asks before installing available package upgrades.
- `scripts/security-updates.sh` — refreshes package lists and offers package upgrades. It does not currently isolate security-only updates.
- `scripts/pi-health.sh` — shows OS, disk, memory, temperature, uptime, and reboot status.

## Beginner coding

- `scripts/new-python-project.sh PROJECT_NAME` — creates a small Python project with a virtual-environment setup and VS Code setting.
- `scripts/backup-project.sh [PROJECT_DIR] [BACKUP_DIR]` — creates a timestamped archive while excluding Git data, virtual environments, and Python cache files.
- `scripts/git-helper.sh [PROJECT_DIR]` — explains the branch, working-tree status, and recent commits for a project.

## Running scripts

```bash
chmod +x scripts/*.sh
bash scripts/check-updates.sh
bash scripts/new-python-project.sh my-first-project
bash scripts/backup-project.sh ./my-first-project
bash scripts/git-helper.sh ./my-first-project
```

Scripts that change the system use `sudo` and ask for confirmation when appropriate. Never run scripts you do not understand. Back up important files before changing or upgrading a system.
