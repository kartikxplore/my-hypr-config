#!/bin/bash

# Fuzzel-based powermenu
# Re-using icons and logic from your rofi/powermenu/type-5/powermenu.sh

# Icons
shutdown='󰐥 Shutdown'
reboot='󰜬 Reboot'
lock='󰌾 Lock'
suspend='󰽥 Suspend'
logout='󰍃 Logout'

# Get desktop session for logout
DESKTOP_SESSION="hyprland"

chosen=$(printf "%s\n%s\n%s\n%s\n%s" "$lock" "$suspend" "$logout" "$reboot" "$shutdown" | fuzzel -d --prompt="⏻ Power › ")

case "$chosen" in
    "$shutdown")
        systemctl poweroff
        ;;
    "$reboot")
        systemctl reboot
        ;;
    "$lock")
        hyprlock # Using your lock command from hypridle.conf
        ;;
    "$suspend")
        systemctl suspend
        ;;
    "$logout")
        # Use hyprctl dispatch exit 0 for Hyprland
        if [[ "$DESKTOP_SESSION" == 'hyprland' ]]; then
            hyprctl dispatch exit 0
        else
            # Fallback for other sessions
            loginctl terminate-session ${XDG_SESSION_ID-}
        fi
        ;;
esac
