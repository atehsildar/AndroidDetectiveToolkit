#!/data/data/com.termux/files/usr/bin/bash

source "$(dirname "$0")/../lib/banner.sh"

print_item() {
    printf "%-25s : %s\n" "$1" "${2:-Unknown}"
}

pause() {
    echo
    read -p "Press Enter to continue..."
}

show_user_apps() {
    banner "USER APPLICATIONS"

    APPS=$(pm list packages -3 | sed 's/package://')

    if [ -z "$APPS" ]; then
        echo "No user applications found."
    else
        echo "$APPS"
    fi

    pause
}

show_system_apps() {
    banner "SYSTEM APPLICATIONS"

    APPS=$(pm list packages -s | sed 's/package://')

    if [ -z "$APPS" ]; then
        echo "No system applications found."
    else
        echo "$APPS"
    fi

    pause
}

show_disabled_apps() {
    banner "DISABLED APPLICATIONS"

    APPS=$(pm list packages -d | sed 's/package://')

    if [ -z "$APPS" ]; then
        echo "No disabled applications found."
    else
        echo "$APPS"
    fi

    pause
}

search_package() {

    banner "SEARCH PACKAGE"

    read -p "Enter package name (or part of it): " QUERY

    if [ -z "$QUERY" ]; then
        echo
        echo "No package entered."
        pause
        return
    fi

    RESULT=$(pm list packages | grep -i "$QUERY")

    if [ -z "$RESULT" ]; then
        echo
        echo "No matching package found."
    else
        echo
        echo "$RESULT"
    fi

    pause
}

package_information() {

    banner "PACKAGE INFORMATION"

    read -p "Enter exact package name: " PKG

    if ! pm list packages | grep -q "^package:$PKG$"; then
        echo
        echo "Package not found."
        pause
        return
    fi

    echo

    APP_NAME=$(cmd package resolve-activity --brief "$PKG" 2>/dev/null | tail -1)

    VERSION=$(dumpsys package "$PKG" 2>/dev/null | grep versionName | head -1 | cut -d= -f2)

    VERSION_CODE=$(dumpsys package "$PKG" 2>/dev/null | grep versionCode | head -1 | awk '{print $1}' | cut -d= -f2)

    INSTALLER=$(cmd package get-install-source "$PKG" 2>/dev/null | head -1 | cut -d: -f2-)

    APK=$(pm path "$PKG" | sed 's/package://')

    ENABLED=$(pm list packages -e | grep -q "^package:$PKG$" && echo "Yes" || echo "No")

    SYSTEM=$(pm list packages -s | grep -q "^package:$PKG$" && echo "Yes" || echo "No")

    print_item "Application" "$APP_NAME"
    print_item "Package" "$PKG"
    print_item "Version" "$VERSION"
    print_item "Version Code" "$VERSION_CODE"
    print_item "Installer" "$INSTALLER"
    print_item "Enabled" "$ENABLED"
    print_item "System App" "$SYSTEM"
    print_item "APK Path" "$APK"

    echo
    echo "Permissions"

    dumpsys package "$PKG" 2>/dev/null |
        sed -n '/runtime permissions:/,/install permissions:/p' |
        grep ': granted='

    pause
}

risk_indicator() {

    banner "RISK INDICATOR"

    read -p "Enter exact package name: " PKG

    if ! pm list packages | grep -q "^package:$PKG$"; then
        echo
        echo "Package not found."
        pause
        return
    fi

    echo

    SYSTEM=$(pm list packages -s | grep -q "^package:$PKG$" && echo "Yes" || echo "No")

    INSTALLER=$(cmd package get-install-source "$PKG" 2>/dev/null | head -1 | cut -d: -f2-)

    print_item "Package" "$PKG"
    print_item "System App" "$SYSTEM"
    print_item "Installer" "$INSTALLER"

    if [ "$SYSTEM" = "No" ]; then
        print_item "Risk" "Review Recommended"
    else
        print_item "Risk" "Low"
    fi

    pause
}

while true
do
    banner "APPLICATION MANAGER"

    echo "[1] User Applications"
    echo "[2] System Applications"
    echo "[3] Disabled Applications"
    echo "[4] Search Package"
    echo "[5] Package Information"
    echo "[6] Risk Indicator"
    echo "[0] Back"
    echo

    read -p "Select an option: " CHOICE

    case "$CHOICE" in

        1)
            show_user_apps
            ;;

        2)
            show_system_apps
            ;;

        3)
            show_disabled_apps
            ;;

        4)
            search_package
            ;;

        5)
            package_information
            ;;

        6)
            risk_indicator
            ;;

        0)
            break
            ;;

        *)
            echo
            echo "Invalid option."
            sleep 1
            ;;

    esac

done
