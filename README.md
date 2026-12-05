# Raspberry Pi Maintenance Scripts

Beginner-friendly shell scripts for Raspberry Pi OS.

These scripts:

- verify that they are running on Raspberry Pi OS
- refresh package indexes
- distinguish regular upgrades from security-style updates
- require confirmation before changing the system
- summarize the result

## Scripts

- `scripts/check-updates.sh` — checks for available package upgrades without installing them.
- `scripts/install-updates.sh` — confirms and installs available upgrades.
- `scripts/security-updates.sh` — checks and optionally installs Debian/Raspbian security updates.
- `scripts/pi-health.sh` — shows OS, disk, memory, temperature, uptime, and reboot status.

Run scripts with:

```bash
bash scripts/check-updates.sh
bash scripts/install-updates.sh
bash scripts/security-updates.sh
bash scripts/pi-health.sh
```

Make them executable after downloading:

```bash
chmod +x scripts/*.sh
```

## Safety

Read each script before running it. The update scripts use `sudo`, so Linux may ask for your password. Some upgrades require a reboot. The scripts never force a reboot or delete packages.

## Requirements

- Raspberry Pi OS
- Internet access
- A sudo-capable user account
