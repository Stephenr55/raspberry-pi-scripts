#!/usr/bin/env bash
set -Eeuo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/lib/common.sh"
require_raspberry_pi_os
require_sudo

printf 'Refreshing package lists...\n'
sudo apt-get update

upgrade_count=$(apt list --upgradable 2>/dev/null | tail -n +2 | wc -l)
printf 'Found %s available upgrade(s).\n' "$upgrade_count"

if (( upgrade_count == 0)); then
    printf 'Nothing to install.\n'
    exit 0
fi

apt list --upgradable 2>/dev/null | sed '1d'
printf '\nThis will install package upgrades. Continue? [y/N] '
read -r reply
case "$reply" in
    y|Y|yes|YES)
        sudo apt-get upgrade -y
        ;;
    *)
        printf 'Cancelled; nothing was installed.\n'
        exit 0
        ;;
esac

printf '\nUpgrade complete.\n'
reboot_hint
