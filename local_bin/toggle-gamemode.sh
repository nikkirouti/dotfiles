#!/bin/sh

STATE_FILE="/tmp/gamemode_active"

if [ -f "$STATE_FILE" ]; then
    rm -f "$STATE_FILE"
    xautolock -enable
    xset +dpms
    notify-send -u low -t 2500 "Game mode" "OFF (autolock is active)"
else
    touch "$STATE_FILE"
    xautolock -disable
    xset -dpms
    notify-send -u low -t 2500 "Game mode" "ON (autolock is unactive)"
fi
