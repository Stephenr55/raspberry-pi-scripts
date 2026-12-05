#!/usr/bin/env bash
set -Eeuo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/lib/common.sh"
require_raspberry_pi_os
require_sudo

printf 'Refreshing package lists...\n'
sudo apt-get update

printf '\nAvailable package upgrades:\n'
apt list --upgradable 2>/dev/null | sed '1d'

printf '\nSummary:\n'
apt-get -s upgrade 2>/dev/null | awk '/^The following packages will be upgraded:/ { print "Upgrade simulation found."; found=1 } END { if (!found) print "No package upgrades found." }'
