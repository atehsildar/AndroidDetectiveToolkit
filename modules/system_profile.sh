#!/data/data/com.termux/files/usr/bin/bash

source "$(dirname "$0")/../lib/banner.sh"

banner "SYSTEM PROFILE"

print_item() {
    printf "%-24s : %s\n" "$1" "${2:-Unknown}"
}

echo "[ Device ]"
print_item "Manufacturer" "$(getprop ro.product.manufacturer)"
print_item "Brand" "$(getprop ro.product.brand)"
print_item "Model" "$(getprop ro.product.model)"
print_item "Device" "$(getprop ro.product.device)"
print_item "Android Version" "$(getprop ro.build.version.release)"
print_item "SDK Version" "$(getprop ro.build.version.sdk)"
print_item "Architecture" "$(getprop ro.product.cpu.abi)"
print_item "Kernel Version" "$(uname -r)"
print_item "Security Patch" "$(getprop ro.build.version.security_patch)"

echo
echo "[ Bootloader ]"

OEM_SUPPORTED="$(getprop ro.oem_unlock_supported)"
FLASH_LOCKED="$(getprop ro.boot.flash.locked)"
VBMETA_STATE="$(getprop ro.boot.vbmeta.device_state)"
VERIFIED_BOOT="$(getprop ro.boot.verifiedbootstate)"

case "$OEM_SUPPORTED" in
    1) OEM_SUPPORTED="Yes" ;;
    0) OEM_SUPPORTED="No" ;;
    *) OEM_SUPPORTED="Unknown" ;;
esac

case "$FLASH_LOCKED" in
    1) FLASH_LOCKED="Locked" ;;
    0) FLASH_LOCKED="Unlocked" ;;
    *) FLASH_LOCKED="Unknown" ;;
esac

print_item "OEM Unlock Support" "$OEM_SUPPORTED"
print_item "Bootloader" "$FLASH_LOCKED"
print_item "Verified Boot" "$VERIFIED_BOOT"
print_item "VBMeta State" "$VBMETA_STATE"

echo
echo "[ Security ]"

if [ -d "/data/adb/modules" ]; then
    ROOT_STATUS="Detected (Magisk)"
elif command -v su >/dev/null 2>&1; then
    ROOT_STATUS="Detected (su)"
else
    ROOT_STATUS="Not Detected"
fi

ADB_STATUS="$(settings get global adb_enabled 2>/dev/null)"
DEV_STATUS="$(settings get global development_settings_enabled 2>/dev/null)"

[ "$ADB_STATUS" = "1" ] && ADB_STATUS="Enabled" || ADB_STATUS="Disabled"
[ "$DEV_STATUS" = "1" ] && DEV_STATUS="Enabled" || DEV_STATUS="Disabled"

print_item "Root Status" "$ROOT_STATUS"
print_item "SELinux" "$(getenforce 2>/dev/null)"
print_item "Encryption" "$(getprop ro.crypto.state)"
print_item "ADB" "$ADB_STATUS"
print_item "Developer Options" "$DEV_STATUS"

echo
echo "[ Network ]"

HOSTNAME="$(getprop net.hostname)"
IP_ADDRESS="$(ip route get 1.1.1.1 2>/dev/null | awk '{print $7; exit}')"
MAC_ADDRESS="$(cat /sys/class/net/wlan0/address 2>/dev/null)"
INTERFACE="$(ip route | awk '/default/ {print $5; exit}')"

print_item "Hostname" "$HOSTNAME"
print_item "IP Address" "$IP_ADDRESS"
print_item "MAC Address" "$MAC_ADDRESS"
print_item "Interface" "$INTERFACE"

echo
echo "[ Storage ]"

TOTAL_STORAGE="$(df -h /data | awk 'NR==2 {print $2}')"
FREE_STORAGE="$(df -h /data | awk 'NR==2 {print $4}')"

print_item "Internal Storage" "$TOTAL_STORAGE"
print_item "Free Space" "$FREE_STORAGE"

echo
echo "[ Hardware ]"

RAM="$(free -h | awk '/Mem:/ {print $2}')"
BATTERY="$(dumpsys battery | awk '/level:/ {print $2}')"

print_item "RAM" "$RAM"
print_item "Battery Level" "${BATTERY}%"

echo
echo "========================================"
echo "System Profile Scan Complete"
echo "========================================"
echo

read -p "Press Enter to return..."
