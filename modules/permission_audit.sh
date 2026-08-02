#!/data/data/com.termux/files/usr/bin/bash

source "$(dirname "$0")/../lib/banner.sh"

banner "PERMISSION AUDIT"

print_item() {
    printf "%-24s : %s\n" "$1" "${2:-Unknown}"
}

echo "[ Accessibility ]"
ACCESSIBILITY=$(settings get secure enabled_accessibility_services)
print_item "Services" "$ACCESSIBILITY"

echo
echo "[ Device Administrators ]"
DEVICE_ADMIN=$(dumpsys device_policy | grep "Admin" | head -10)
print_item "Status" "${DEVICE_ADMIN:-None Found}"

echo
echo "[ Notification Listeners ]"
NOTIFICATION=$(settings get secure enabled_notification_listeners)
print_item "Listeners" "${NOTIFICATION:-None}"

echo
echo "[ Developer Settings ]"

ADB=$(settings get global adb_enabled)
DEV=$(settings get global development_settings_enabled)

[ "$ADB" = "1" ] && ADB="Enabled" || ADB="Disabled"
[ "$DEV" = "1" ] && DEV="Enabled" || DEV="Disabled"

print_item "ADB" "$ADB"
print_item "Developer Mode" "$DEV"

echo
echo "[ VPN ]"

VPN=$(settings get global always_on_vpn_app)
print_item "Always-On VPN" "${VPN:-None}"

echo
echo "========================================"
echo "Permission Audit Complete"
echo "========================================"

echo
read -p "Press Enter to return..."
