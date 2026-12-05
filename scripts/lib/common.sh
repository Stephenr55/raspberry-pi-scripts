#!/usr/bin/env bash
set -Eeuo pipefail

require_raspberry_pi_os() {
    if [[ ! -f /etc/os-release ]]; then
        printf 'Error: /etc/os-release was not found.\n' >&2
        exit 1
    fi

    # shellcheck disable=SC1091
    source /etc/os-release
    local combined="${ID:-} ${ID_LIKE:-} ${NAME:-}"

    if [[ ! "$combined" =~ (raspbian|raspberry) ]]; then
        printf 'Error: This script supports Raspberry Pi OS only.\n' >&2
        exit 1
    fi
}

require_sudo() {
    if (( EUID == 0 )) && [[ -z "${SUDO_USER:-}" ]]; then
        printf 'Warning: running as root. This is usually unnecessary.\n'
    elif ! command -v sudo >/dev/null 2>&1; then
        printf 'Error: sudo is not installed.\n' >&2
        exit 1
    elif [[ ! -x /usr/bin/sudo ]]; then
        printf 'Error: sudo is not available.\n' >&2
        exit 1
    fi
}

reboot_hint() {
    if [[ -f /var/run/reboot-required ]]; then
        printf 'A reboot is required. To reboot: sudo reboot\n'
    fi
}
