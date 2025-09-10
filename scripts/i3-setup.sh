#!/bin/bash
# Wait a few seconds to ensure that the X session has fully started and devices are available.
sleep 2

# Define your device names (as they appear in xinput list)
TOUCHPAD="MSFT0001:00 06CB:CE78 Touchpad"
MOUSE="YICHIP Hama AKMW-100 Mouse"

# --- Touchpad Settings ---

# Increase touchpad speed (libinput Accel Speed ranges from -1 to 1)
xinput --set-prop "$TOUCHPAD" "libinput Accel Speed" 0.6

# Enable natural scrolling on the touchpad (1 to enable, 0 to disable)
xinput --set-prop "$TOUCHPAD" "libinput Natural Scrolling Enabled" 1

# Enable tap-to-click on the touchpad
xinput --set-prop "$TOUCHPAD" "libinput Tapping Enabled" 1

# --- Mouse Settings (Optional) ---
# Uncomment and adjust the following if you wish to modify your mouse sensitivity.
# Note: Depending on your device and driver, the property name might differ.
# xinput --set-prop "$MOUSE" "libinput Accel Speed" 0.6