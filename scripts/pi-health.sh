#!/usr/bin/env bash
set -Eeuo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/lib/common.sh"
require_raspberry_pi_os

printf 'Raspberry Pi OS health summary\n'
printf '================================\n'
printf 'OS:          '; . /etc/os-release; printf '%s %s\n' "${PRETTY_NAME:-Unknown}" "${VERSION_CODENAME:-}"
printf 'Model:       '; cat /proc/device-tree/model 2>/dev/null | tr -d '\0' || printf 'Unknown\n'
printf 'Architecture:'; dpkg --print-architecture
printf 'Uptime:      '; uptime -p

printf '\nDisk usage:\n'
df -hT / /boot 2>/dev/null | sed '1d'

printf '\nMemory:\n'
free -h

printf '\nTemperature:\n'
if command -v vcgencmd >/dev/null 2>&1; then
    vcgencmd measure_temp
else
    printf 'Temperature data unavailable (vcgencmd not found).\n'
fi

printf '\nReboot status:\n'
if [[ -f /var/run/reboot-required ]]; then
    printf 'A reboot is required.\n'
else
    printf 'No reboot is currently marked as required.\n'
fi
