#!/data/data/com.termux/files/usr/bin/bash

source "$(dirname "$0")/lib/banner.sh"

while true
do
    banner "MAIN MENU"

    echo "[1]  System Profile"
    echo "[2]  Security Audit"
    echo "[3]  Application Manager"
    echo "[4]  Network Tools"
    echo "[5]  WhatsApp Tools"
    echo "[6]  Reports"
    echo "[7]  Utilities"
    echo "[8]  Settings"
    echo "[9]  Help"
    echo "[0]  Exit"
    echo

    read -p "Select an option: " option

    case "$option" in

        1)
            bash modules/system_profile.sh
            ;;

        2)
            bash modules/security_audit.sh
            ;;

        3)
            bash modules/application_manager.sh
            ;;

        4)
            bash modules/network_tools.sh
            ;;

        5)
            bash modules/whatsapp_tools.sh
            ;;

        6)
            bash modules/reports.sh
            ;;

        7)
            bash modules/utilities.sh
            ;;

        8)
            bash modules/settings.sh
            ;;

        9)
            bash modules/help.sh
            ;;

        0)
            clear
            echo "Thank you for using Android Detective Toolkit."
            exit 0
            ;;

        *)
            echo
            echo "Invalid option."
            sleep 1
            ;;
    esac

done
