#!/data/data/com.termux/files/usr/bin/bash

clear

while true
do
    clear

    echo "========================================"
    echo "     Android Detective Toolkit"
    echo "            Version 0.2"
    echo "========================================"
    echo
    echo "1. Device Information"
    echo "2. Installed Applications"
    echo "3. Exit"
    echo

    read -p "Select an option: " option

    case $option in

        1)
            echo
            echo "Device Information Module"
            read -p "Press Enter to continue..."
            ;;

        2)
            echo
            echo "Installed Applications Module"
            read -p "Press Enter to continue..."
            ;;

        3)
            echo
            echo "Goodbye Detective!"
            exit
            ;;

        *)
            echo
            echo "Invalid option."
            sleep 1
            ;;

    esac

done
