
#!/usr/bin/env bash

# ==========================================================
#                 FAIRYHIDER v1.2
#              ENCHANTED EDITION
#       MAC Address Privacy Tool for Kali Linux
# ==========================================================

VERSION="1.2"
APP_NAME="FairyHider"

# Terminal color palette
PURPLE='\033[38;5;141m'
PINK='\033[38;5;213m'
CYAN='\033[38;5;117m'
GREEN='\033[38;5;120m'
YELLOW='\033[38;5;228m'
RED='\033[38;5;203m'
WHITE='\033[97m'
DIM='\033[2m'
RESET='\033[0m'

# ----------------------------------------------------------
# Utility functions
# ----------------------------------------------------------

success() {
    echo -e "${GREEN}[+] $1${RESET}"
}

error() {
    echo -e "${RED}[!] $1${RESET}"
}

info() {
    echo -e "${CYAN}[*] $1${RESET}"
}

pause() {
    echo
    read -rp "Press Enter to continue..."
}

cleanup() {
    echo
    echo -e "${PINK}✧ Thanks for using FairyHider! ✧${RESET}"
}

# ----------------------------------------------------------
# Banner
# ----------------------------------------------------------

banner() {
    clear

    echo -e "${PURPLE}"
    cat << 'EOF'

             /\_/\
            ( o.o )
             > ^ <

       .  *  FAIRYHIDER  *  .

    EOF

    echo -e "${PINK}"
    echo "  ╔══════════════════════════════════════╗"
    echo "  ║          ✧ ENCHANTED EDITION ✧       ║"
    echo "  ║          MAC ADDRESS PRIVACY         ║"
    echo "  ╚══════════════════════════════════════╝"
    echo -e "${RESET}"

    echo -e "${CYAN}          Version ${VERSION} | Kali Linux${RESET}"
    echo
}

# ----------------------------------------------------------
# Requirement checks
# ----------------------------------------------------------

check_requirements() {

    if [[ "$EUID" -ne 0 ]]; then
        error "Please run FairyHider with sudo."
        echo "Usage: sudo fairyhider"
        exit 1
    fi

    local missing=0

    for cmd in ip macchanger awk; do
        if ! command -v "$cmd" >/dev/null 2>&1; then
            error "Missing dependency: $cmd"
            missing=1
        fi
    done

    if [[ "$missing" -eq 1 ]]; then
        echo
        info "Install dependencies:"
        echo "apt install iproute2 macchanger gawk"
        exit 1
    fi
}

# ----------------------------------------------------------
# Interface detection
# ----------------------------------------------------------

show_interfaces() {

    echo -e "${PINK}✧ Available Network Interfaces ✧${RESET}"
    echo

    ip -o link show | awk -F': ' '
    $2 != "lo" {
        sub(/@.*/, "", $2)
        print "  ✧ " $2
    }'

    echo
}

# ----------------------------------------------------------
# Interface selection
# ----------------------------------------------------------

select_interface() {

    show_interfaces

    read -rp "Enter interface name: " INTERFACE

    if [[ ! "$INTERFACE" =~ ^[a-zA-Z0-9_.:-]+$ ]]; then
        error "Invalid interface name."
        return 1
    fi

    if [[ "$INTERFACE" == "lo" ]] ||
       ! ip link show dev "$INTERFACE" >/dev/null 2>&1; then

        error "Interface not found or unsupported."
        return 1
    fi

    return 0
}

# ----------------------------------------------------------
# Show MAC address
# ----------------------------------------------------------

show_mac() {

    select_interface || {
        pause
        return
    }

    echo
    info "Reading MAC information..."

    macchanger -s "$INTERFACE"

    pause
}

# ----------------------------------------------------------
# Randomize MAC address
# ----------------------------------------------------------

randomize_mac() {

    select_interface || {
        pause
        return
    }

    echo
    info "Selected interface: $INTERFACE"

    macchanger -s "$INTERFACE"

    echo
    read -rp "Randomize MAC address? (y/N): " confirm

    case "$confirm" in
        y|Y)
            ;;
        *)
            info "Operation cancelled."
            pause
            return
            ;;
    esac

    echo

    info "Bringing interface down..."

    if ! ip link set dev "$INTERFACE" down; then
        error "Unable to bring interface down."
        pause
        return
    fi

    if macchanger -r "$INTERFACE"; then
        success "Random MAC address applied!"
    else
        error "MAC randomization failed."
    fi

    if ip link set dev "$INTERFACE" up; then
        success "Interface brought back up."
    else
        error "Unable to bring interface back up."
    fi

    echo
    info "Updated MAC information:"
    macchanger -s "$INTERFACE"

    pause
}

# ----------------------------------------------------------
# Restore permanent MAC address
# ----------------------------------------------------------

restore_mac() {

    select_interface || {
        pause
        return
    }

    echo
    info "Selected interface: $INTERFACE"

    macchanger -s "$INTERFACE"

    echo
    read -rp "Restore factory MAC address? (y/N): " confirm

    case "$confirm" in
        y|Y)
            ;;
        *)
            info "Operation cancelled."
            pause
            return
            ;;
    esac

    echo

    if ! ip link set dev "$INTERFACE" down; then
        error "Unable to bring interface down."
        pause
        return
    fi

    if macchanger -p "$INTERFACE"; then
        success "Permanent MAC restored!"
    else
        error "Restoration failed."
    fi

    if ip link set dev "$INTERFACE" up; then
        success "Interface brought back up."
    else
        error "Unable to bring interface back up."
    fi

    echo
    info "Current MAC information:"
    macchanger -s "$INTERFACE"

    pause
}

# ----------------------------------------------------------
# About FairyHider
# ----------------------------------------------------------

about() {

    echo -e "${PINK}"
    echo "          ✧ ABOUT FAIRYHIDER ✧"
    echo -e "${RESET}"

    echo "Application : FairyHider"
    echo "Version     : $VERSION"
    echo "Language    : Bash"
    echo "Platform    : Kali Linux"
    echo "Backend     : macchanger"
    echo
    echo -e "${CYAN}A little privacy magic for Linux.${RESET}"
    echo
    echo "Designed for authorized network"
    echo "administration and privacy testing."

    pause
}

# ----------------------------------------------------------
# Main menu
# ----------------------------------------------------------

main_menu() {

    while true; do

        banner

        echo -e "${PINK}             ✧ MAIN MENU ✧${RESET}"
        echo

        echo -e "${CYAN}[1]${RESET} ✧ Show MAC Address"
        echo -e "${CYAN}[2]${RESET} ✧ Randomize MAC Address"
        echo -e "${CYAN}[3]${RESET} ✧ Restore Permanent MAC"
        echo -e "${CYAN}[4]${RESET} ✧ Network Interfaces"
        echo -e "${CYAN}[5]${RESET} ✧ About FairyHider"
        echo -e "${RED}[0]${RESET} ✧ Exit"

        echo
        echo -e "${PURPLE}════════════════════════════════════════${RESET}"
        echo

        read -rp "fairyhider@kali:~$ " choice

        case "$choice" in

            1)
                show_mac
                ;;

            2)
                randomize_mac
                ;;

            3)
                restore_mac
                ;;

            4)
                show_interfaces
                pause
                ;;

            5)
                about
                ;;

            0)
                cleanup
                exit 0
                ;;

            *)
                error "Invalid selection. Try again."
                sleep 1
                ;;

        esac

    done
}

# ----------------------------------------------------------
# Program entry point
# ----------------------------------------------------------

check_requirements
main_menu
