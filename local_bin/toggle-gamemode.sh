#!/bin/sh

STATE_FILE="/tmp/gamemode_active"

if [ -f "$STATE_FILE" ]; then
    rm -f "$STATE_FILE"
    killall -q xidlehook
    xidlehook \
	--detect-sleep \
	--timer 120 "/home/nikki/.local/bin/lock.sh" "" \
	--timer 180 "xset dpms force off" "xset dpms force on" \
	--timer 300 "systemctl suspend" "" &
    notify-send -u low -t 2500 "Game mode" "OFF (autolock is active)"
else
    touch "$STATE_FILE"
    killall -q xidlehook
    xset dpms force on
    notify-send -u low -t 2500 "Game mode" "ON (autolock is unactive)"
fi
