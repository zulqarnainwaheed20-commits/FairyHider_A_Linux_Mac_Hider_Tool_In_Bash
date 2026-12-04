
#!/usr/bin/env bash

# FairyHider - Kali Linux Installer
# Version 1.2

set -Eeuo pipefail

APP_NAME="FairyHider"
COMMAND_NAME="fairyhider"
INSTALL_PATH="/usr/local/bin/${COMMAND_NAME}"
SOURCE_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_FILE="${SOURCE_DIR}/fairyhider.sh"

PURPLE='\033[38;5;141m'
PINK='\033[38;5;213m'
GREEN='\033[38;5;120m'
RED='\033[38;5;203m'
CYAN='\033[38;5;117m'
RESET='\033[0m'

info() {
    echo -e "${CYAN}[*] $1${RESET}"
}

success() {
    echo -e "${GREEN}[+] $1${RESET}"
}

error() {
    echo -e "${RED}[!] $1${RESET}" >&2
}

banner() {
    echo -e "${PURPLE}"
    echo "  ✧･ﾟ: *✧ FAIRYHIDER INSTALLER ✧* :･ﾟ✧"
    echo -e "${PINK}       Kali Linux Native Setup${RESET}"
    echo
}

if [[ "$EUID" -ne 0 ]]; then
    error "Please run: sudo ./install.sh"
    exit 1
fi

banner

# Check operating system
if [[ ! -r /etc/os-release ]]; then
    error "Cannot identify the operating system."
    exit 1
fi

. /etc/os-release

if [[ "${ID:-}" != "kali" && "${ID_LIKE:-}" != *"debian"* ]]; then
    error "This installer supports Kali Linux and Debian-based systems."
    exit 1
fi

# Check source
if [[ ! -f "$SOURCE_FILE" ]]; then
    error "fairyhider.sh was not found in the project directory."
    exit 1
fi

# Install dependencies
info "Checking dependencies..."

if ! command -v apt-get >/dev/null 2>&1; then
    error "APT package manager not found."
    exit 1
fi

apt-get update

apt-get install -y \
    bash \
    iproute2 \
    macchanger \
    gawk

# Install FairyHider
info "Installing FairyHider..."

TEMP_FILE="$(mktemp /usr/local/bin/.fairyhider.XXXXXX)"

cleanup() {
    rm -f -- "${TEMP_FILE:-}"
}

trap cleanup EXIT

install -m 0755 "$SOURCE_FILE" "$TEMP_FILE"
mv -f -- "$TEMP_FILE" "$INSTALL_PATH"

success "FairyHider installed successfully!"

echo
echo -e "${PINK}Installation details:${RESET}"
echo "  Application: ${APP_NAME}"
echo "  Command:     ${INSTALL_PATH}"
echo "  Version:     1.2"
echo
echo -e "${GREEN}You can now launch FairyHider with:${RESET}"
echo
echo -e "${CYAN}  sudo fairyhider${RESET}"
echo
