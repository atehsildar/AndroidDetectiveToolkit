source "$(dirname "$0")/constants.sh"
source "$(dirname "$0")/colors.sh"

banner() {
    clear

    echo -e "${CYAN}"
    echo "=================================================="
    printf " %-48s \n" "$APP_NAME"
    printf " %-48s \n" "Version $VERSION"
    echo "=================================================="
    echo -e "${WHITE}$1${RESET}"
    echo
}
