
#!/usr/bin/env bash

# FairyHider - Uninstaller

set -Eeuo pipefail

INSTALL_PATH="/usr/local/bin/fairyhider"

PURPLE='\033[38;5;141m'
GREEN='\033[38;5;120m'
RED='\033[38;5;203m'
RESET='\033[0m'

if [[ "$EUID" -ne 0 ]]; then
    echo -e "${RED}[!] Run with sudo: sudo ./uninstall.sh${RESET}"
    exit 1
fi

echo -e "${PURPLE}✧ FairyHider Uninstaller ✧${RESET}"
echo

if [[ ! -f "$INSTALL_PATH" ]]; then
    echo -e "${RED}[!] FairyHider is not installed.${RESET}"
    exit 1
fi

read -rp "Are you sure you want to uninstall FairyHider? (y/N): " confirm

case "$confirm" in
    y|Y)
        rm -f -- "$INSTALL_PATH"
        echo -e "${GREEN}[+] FairyHider successfully uninstalled.${RESET}"
        ;;
    *)
        echo "Uninstallation cancelled."
        ;;
esac
