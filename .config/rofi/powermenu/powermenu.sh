#!/usr/bin/env bash

THEME="$HOME/.config/rofi/powermenu/powermenu.rasi"

# Menu entries
options=(
    "󰌾   lock"
    # "󰤄   suspend"
    "󰜉   reboot"
    "󰐥   shutdown"
    # "󰍃   logout"
)

chosen=$(printf '%s\n' "${options[@]}" |
    rofi -dmenu \
        -i \
        -no-custom \
        -p "power" \
        -theme "$THEME")

confirm() {
    answer=$(printf "no\nyes" |
        rofi -dmenu \
            -i \
            -no-custom \
            -p "are you sure?" \
            -mesg "$1" \
            -theme "$THEME")

    [[ "$answer" == "yes" ]]
}

case "$chosen" in
    "󰌾   lock")
        hyprlock
        ;;

    "󰤄   suspend")
        systemctl suspend
        ;;

    "󰜉   reboot")
        if confirm "your computer will restart."; then
            systemctl reboot
        fi
        ;;

    "󰐥   shutdown")
        if confirm "your computer will power off."; then
            systemctl poweroff
        fi
        ;;

    "󰍃   logout")
        if confirm "you will be logged out."; then
            if [[ -n "${XDG_SESSION_ID:-}" ]]; then
                loginctl terminate-session "$XDG_SESSION_ID"
            else
                notify-send "power menu" "Could not identify the current session."
            fi
        fi
        ;;
esac

