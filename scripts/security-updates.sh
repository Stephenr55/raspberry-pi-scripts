#!/usr/bin/env bash
set -Eeuo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/lib/common.sh"
require_raspberry_pi_os
require_sudo

security_sources=(raspbian-security raspberry-pi-os-security security.debian.org deb.debian.org)

printf 'Refreshing package lists...\n'
sudo apt-get update

mapfile -t security_upgrades < <(apt list --upgradable 2>/dev/null | sed '1d' | grep -Ei 'security|raspbian-security|debian-security' || true)

if (( ${#security_upgrades[@]} == 0)); then
    printf 'No packages identifiable as security updates are currently available.\n'
    exit 0
fi

printf 'Possible security-related package upgrades:\n'
printf '  %s\n' "${security_upgrades[@]}"
printf '\nInstall these upgrades now? [y/N] '
read -r reply
case "$reply" in
    y|Y|yes|YES)
        sudo apt-get upgrade -y
        printf '\nSecurity-style updates complete.\n'
        reboot_hint
        ;;
    *)
        printf 'Cancelled; nothing was installed.\n'
        ;;
esac
