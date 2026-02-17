#!/bin/bash

# OnePlus 8T OxygenOS 11 Debloater
# Use with caution. Ensure ADB is enabled in Developer Options.

echo "Checking for connected devices..."
adb wait-for-device

echo "Starting debloat process..."

# Define packages to disable
PACKAGES=(
    "com.heytap.cloud"
    "com.oneplus.appupgrader"
    "com.oneplus.opbackup"
    "com.google.android.apps.wellbeing"
    "com.oneplus.config"
    "com.oneplus.gamespace"
)

for pkg in "${PACKAGES[@]}"
do
    echo "Processing: $pkg"
    adb shell pm clear "$pkg" 2>/dev/null
    adb shell am force-stop "$pkg" 2>/dev/null
    
    # Special case for HeyTap Cloud (Uninstall vs Disable)
    if [ "$pkg" == "com.heytap.cloud" ]; then
        adb shell pm uninstall -k --user 0 "$pkg"
    else
        adb shell pm disable-user --user 0 "$pkg"
    fi
done

# Maintenance tasks
echo "Clearing Settings cache and trimming system caches..."
adb shell pm clear com.android.settings
adb shell pm trim-caches 999999999

echo "Debloat complete. It is recommended to restart your phone."