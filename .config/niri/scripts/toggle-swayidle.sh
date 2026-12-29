#!/usr/bin/env bash

if pgrep -x swayidle >/dev/null; then
    pkill -x swayidle
    notify-send "swayidle" "disabled"
else
    swayidle -w &
    notify-send "swayidle" "enabled"
fi
