#!/data/data/com.termux/files/usr/bin/bash

source "$(dirname "$0")/../lib/banner.sh"

banner "SECURITY AUDIT"

print_item() {
    printf "%-26s : %s\n" "$1" "${2:-Unknown}"
}

RISK=0

echo "[ Accessibility ]"

ACCESSIBILITY=$(settings get secure enabled_accessibility_services 2>/dev/null)

if [ -z "$ACCESSIBILITY" ] || [ "$ACCESSIBILITY" = "null" ]; then
    print_item "Status" "Disabled"
else
    print_item "Status" "Enabled"
    print_item "Services" "$ACCESSIBILITY"
    RISK=$((RISK+1))
fi

echo
echo "[ Notification Listeners ]"

NOTIFICATION=$(settings get secure enabled_notification_listeners 2>/dev/null)

if [ -z "$NOTIFICATION" ] || [ "$NOTIFICATION" = "null" ]; then
    print_item "Status" "None"
else
    print_item "Status" "Configured"
    print_item "Listeners" "$NOTIFICATION"
fi

echo
echo "[ Developer Options ]"

DEV=$(settings get global development_settings_enabled 2>/dev/null)

if [ "$DEV" = "1" ]; then
    print_item "Developer Options" "Enabled"
    RISK=$((RISK+1))
else
    print_item "Developer Options" "Disabled"
fi

echo
echo "[ USB Debugging ]"

ADB=$(settings get global adb_enabled 2>/dev/null)

if [ "$ADB" = "1" ]; then
    print_item "USB Debugging" "Enabled"
    RISK=$((RISK+1))
else
    print_item "USB Debugging" "Disabled"
fi

echo
echo "[ Install Unknown Apps ]"

UNKNOWN=$(settings get secure install_non_market_apps 2>/dev/null)

case "$UNKNOWN" in
    1)
        print_item "Unknown Sources" "Enabled"
        RISK=$((RISK+1))
        ;;
    0)
        print_item "Unknown Sources" "Disabled"
        ;;
    *)
        print_item "Unknown Sources" "Unavailable"
        ;;
esac

echo
echo "[ VPN ]"

VPN=$(settings get global always_on_vpn_app 2>/dev/null)

if [ -z "$VPN" ] || [ "$VPN" = "null" ]; then
    print_item "Always-On VPN" "None"
else
    print_item "Always-On VPN" "$VPN"
fi

echo
echo "========================================"

if [ "$RISK" -eq 0 ]; then
    LEVEL="LOW"
elif [ "$RISK" -le 2 ]; then
    LEVEL="MEDIUM"
else
    LEVEL="HIGH"
fi

print_item "Risk Score" "$RISK"
print_item "Risk Level" "$LEVEL"

echo "========================================"
echo

read -p "Press Enter to return..."
